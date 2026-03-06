#!/usr/bin/env bash
# Validates that cookiecutter projects match the current templates.
# Usage: script.sh [project-path|all]
#   project-path  — validate a single project
#   all (or omit)  — validate every project in projects/
set -euo pipefail

TEMPLATE_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/../../.." && pwd)"
BASE_DIR="$TEMPLATE_ROOT/templates/base"

# ── Generate expected .claude/ state into a temp dir ──────────────────────
generate_expected() {
  local lang="$1" dest="$2"
  local lang_dir="$TEMPLATE_ROOT/templates/$lang"

  mkdir -p "$dest/.claude/"{commands,agents,rules,skills,hooks,tools}

  # CLAUDE.md
  cp "$BASE_DIR/CLAUDE.md" "$dest/CLAUDE.md"
  if [[ -f "$lang_dir/CLAUDE.md" ]]; then
    echo "" >> "$dest/CLAUDE.md"
    cat "$lang_dir/CLAUDE.md" >> "$dest/CLAUDE.md"
  fi

  # settings.json
  if [[ -f "$lang_dir/settings.json" ]]; then
    jq -s '
      .[0] as $base | .[1] as $lang |
      $base
      | .permissions.allow = (($base.permissions.allow // []) + ($lang.permissions.allow // []) | unique)
      | .permissions.deny  = (($base.permissions.deny  // []) + ($lang.permissions.deny  // []) | unique)
      | .enabledPlugins = (($base.enabledPlugins // {}) + ($lang.enabledPlugins // {}))
      | reduce (($lang.hooks // {}) | to_entries[]) as $e (
          .;
          .hooks[$e.key] = ((.hooks[$e.key] // []) + $e.value)
        )
    ' "$BASE_DIR/settings.json" "$lang_dir/settings.json" > "$dest/.claude/settings.json"
  else
    cp "$BASE_DIR/settings.json" "$dest/.claude/settings.json"
  fi

  # flat file copier (agents, rules, hooks, tools)
  copy_dir_files() {
    local src="$1" dst="$2" pattern="${3:-*}"
    if [[ -d "$src" ]]; then
      find "$src" -maxdepth 1 -name "$pattern" -type f -exec cp {} "$dst/" \;
    fi
  }

  # directory copier (commands, skills)
  copy_subdirs() {
    local src="$1" dst="$2"
    if [[ -d "$src" ]]; then
      for sub in "$src"/*/; do
        [[ -d "$sub" ]] || continue
        cp -r "${sub%/}" "$dst/"
      done
    fi
  }

  # commands (directory-based: commands/NAME/SKILL.md)
  copy_subdirs "$BASE_DIR/commands" "$dest/.claude/commands"
  [[ -d "$lang_dir/commands" ]] && copy_subdirs "$lang_dir/commands" "$dest/.claude/commands"

  # agents
  copy_dir_files "$BASE_DIR/agents" "$dest/.claude/agents" "*.md"
  [[ -d "$lang_dir/agents" ]] && copy_dir_files "$lang_dir/agents" "$dest/.claude/agents" "*.md"

  # rules
  copy_dir_files "$BASE_DIR/rules" "$dest/.claude/rules" "*.md"
  [[ -d "$lang_dir/rules" ]] && copy_dir_files "$lang_dir/rules" "$dest/.claude/rules" "*.md"

  # skills (directory-based: skills/NAME/SKILL.md)
  copy_subdirs "$BASE_DIR/skills" "$dest/.claude/skills"
  [[ -d "$lang_dir/skills" ]] && copy_subdirs "$lang_dir/skills" "$dest/.claude/skills"

  # hooks
  copy_dir_files "$BASE_DIR/hooks" "$dest/.claude/hooks"
  [[ -d "$lang_dir/hooks" ]] && copy_dir_files "$lang_dir/hooks" "$dest/.claude/hooks"

  # tools
  copy_dir_files "$BASE_DIR/tools" "$dest/.claude/tools"
  [[ -d "$lang_dir/tools" ]] && copy_dir_files "$lang_dir/tools" "$dest/.claude/tools"
}

# ── Validate a single project ────────────────────────────────────────────
validate_project() {
  local project="$1"
  local lock="$project/.claude/template.lock"
  local lang version name
  lang=$(grep '^lang=' "$lock" | cut -d= -f2)
  version=$(grep '^version=' "$lock" | cut -d= -f2)
  name=$(basename "$project")

  echo "=== $name ==="
  echo "  Path:     $project"
  echo "  Language:  $lang"
  echo "  Locked at: $version"
  echo ""

  # Generate expected state
  local expected
  expected=$(mktemp -d)
  generate_expected "$lang" "$expected"

  # Load ignore patterns from .claude/template.ignore
  local ignore_patterns=()
  local ignore_file="$project/.claude/template.ignore"
  if [[ -f "$ignore_file" ]]; then
    while IFS= read -r line; do
      [[ "$line" =~ ^[[:space:]]*$  ]] && continue
      [[ "$line" =~ ^[[:space:]]*# ]] && continue
      ignore_patterns+=("$line")
    done < "$ignore_file"
  fi

  is_ignored_local() {
    local rel="$1"
    for pattern in "${ignore_patterns[@]+"${ignore_patterns[@]}"}"; do
      # shellcheck disable=SC2254
      case "$rel" in $pattern) return 0 ;; esac
    done
    return 1
  }

  local issues=0

  # Compare each expected file against actual
  while IFS= read -r exp_file; do
    local rel="${exp_file#"$expected"/}"
    if is_ignored_local "$rel"; then
      echo "  IGNORED: $rel"
      continue
    fi
    local act_file="$project/$rel"

    if [[ ! -f "$act_file" ]]; then
      echo "  MISSING: $rel"
      ((issues++)) || true
    elif ! diff -q "$exp_file" "$act_file" > /dev/null 2>&1; then
      echo "  DIFFERS: $rel"
      diff -u "$exp_file" "$act_file" \
        --label "template/$rel" --label "project/$rel" \
        | tail -n +3 | head -30
      echo ""
      ((issues++)) || true
    fi
  done < <(find "$expected" -type f | sort)

  # Check for extra .claude/ files not in template
  # (skip template.lock, template.ignore, settings.local.json, and empty dirs)
  while IFS= read -r act_file; do
    local rel="${act_file#"$project"/}"
    [[ "$rel" == ".claude/template.lock"       ]] && continue
    [[ "$rel" == ".claude/template.ignore"     ]] && continue
    [[ "$rel" == ".claude/settings.local.json" ]] && continue
    if [[ ! -f "$expected/$rel" ]]; then
      echo "  EXTRA: $rel"
      ((issues++)) || true
    fi
  done < <(find "$project/.claude" -type f 2>/dev/null | sort)

  rm -rf "$expected"

  if [[ $issues -eq 0 ]]; then
    echo "  PASS — all files match current templates."
  else
    echo "  FAIL — $issues issue(s) found."
  fi
  echo ""
  return $issues
}

# ── Main ──────────────────────────────────────────────────────────────────
total=0
failed=0
arg="${1:-all}"

if [[ "$arg" != "all" ]]; then
  # Single project
  arg=$(realpath "$arg" 2>/dev/null || echo "$arg")
  if [[ ! -f "$arg/.claude/template.lock" ]]; then
    echo "Error: no .claude/template.lock found at $arg" >&2
    exit 1
  fi
  validate_project "$arg" || true
  exit 0
fi

# All projects — search projects/ directory
projects_dir="$TEMPLATE_ROOT/projects"
if [[ ! -d "$projects_dir" ]]; then
  echo "No projects/ directory found at $TEMPLATE_ROOT"
  echo "Create a project first with /new-project."
  exit 1
fi

for d in "$projects_dir"/*/; do
  [[ -d "$d" ]] || continue
  if [[ -f "${d}.claude/template.lock" ]]; then
    ((total++)) || true
    if ! validate_project "${d%/}"; then
      ((failed++)) || true
    fi
  fi
done

if [[ $total -eq 0 ]]; then
  echo "No cookiecutter projects found in projects/"
  echo "Create a project first with /new-project."
  exit 1
fi

echo "════════════════════════════════════"
echo "Validated $total project(s): $((total - failed)) passed, $failed failed."
