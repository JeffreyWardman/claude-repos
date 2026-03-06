#!/usr/bin/env bash
# Usage: script.sh <project-path> [--plan]
#   --plan   Show what would change without applying anything
#   (omit)   Apply updates after planning
set -euo pipefail

TEMPLATE_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/../../.." && pwd)"
DEST="${1:?Usage: update-project.sh <project-path> [--plan]}"
MODE="${2:-apply}"
LOCK="$DEST/.claude/template.lock"

if [[ -f "$LOCK" ]]; then
  LANG=$(grep '^lang=' "$LOCK" | cut -d= -f2)
  OLD_VERSION=$(grep '^version=' "$LOCK" | cut -d= -f2)
else
  # Auto-detect language from project files
  if [[ -f "$DEST/vcpkg.json" ]]; then
    LANG="cpp"
  elif [[ -f "$DEST/pyproject.toml" ]]; then
    LANG="python"
  elif [[ -f "$DEST/package.json" ]]; then
    LANG="typescript"
  elif [[ -f "$DEST/Cargo.toml" ]]; then
    LANG="rust"
  else
    echo "Error: no .claude/template.lock and could not detect language (no vcpkg.json, pyproject.toml, package.json, or Cargo.toml found)" >&2
    exit 1
  fi
  OLD_VERSION="none"
fi
NEW_HASH=$(cd "$TEMPLATE_ROOT" && git rev-parse --short HEAD 2>/dev/null || echo "unknown")
LATEST_TAG=$(cd "$TEMPLATE_ROOT" && git describe --tags --abbrev=0 2>/dev/null || true)
if [[ -n "$LATEST_TAG" ]]; then
  TAG_HASH=$(cd "$TEMPLATE_ROOT" && git rev-parse --short "$LATEST_TAG")
  NEW_VERSION="$LATEST_TAG"
  [[ "$TAG_HASH" != "$NEW_HASH" ]] && NEW_VERSION="${LATEST_TAG}-dirty"
else
  NEW_VERSION="untagged-$NEW_HASH"
fi

LANG_DIR="$TEMPLATE_ROOT/templates/$LANG"
BASE_DIR="$TEMPLATE_ROOT/templates/base"

# ── Generate expected state into a temp dir ──────────────────────────────────
EXPECTED=$(mktemp -d)
trap 'rm -rf "$EXPECTED"' EXIT

mkdir -p "$EXPECTED/.claude/"{commands,agents,rules,skills,hooks,tools}

# CLAUDE.md (base + lang concatenated)
cp "$BASE_DIR/CLAUDE.md" "$EXPECTED/CLAUDE.md"
if [[ -f "$LANG_DIR/CLAUDE.md" ]]; then
  echo "" >> "$EXPECTED/CLAUDE.md"
  cat "$LANG_DIR/CLAUDE.md" >> "$EXPECTED/CLAUDE.md"
fi

# settings.json (merged with jq)
if [[ -f "$LANG_DIR/settings.json" ]]; then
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
  ' "$BASE_DIR/settings.json" "$LANG_DIR/settings.json" > "$EXPECTED/.claude/settings.json"
else
  cp "$BASE_DIR/settings.json" "$EXPECTED/.claude/settings.json"
fi

# flat file copier (agents, rules, hooks, tools)
copy_flat() {
  local src="$1" dst="$2" pattern="${3:-*}"
  [[ -d "$src" ]] && find "$src" -maxdepth 1 -name "$pattern" -type f -exec cp {} "$dst/" \;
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

copy_subdirs "$BASE_DIR/commands"   "$EXPECTED/.claude/commands"
[[ -d "$LANG_DIR/commands" ]] && copy_subdirs "$LANG_DIR/commands" "$EXPECTED/.claude/commands"

copy_flat "$BASE_DIR/agents"        "$EXPECTED/.claude/agents" "*.md"
[[ -d "$LANG_DIR/agents" ]] && copy_flat "$LANG_DIR/agents" "$EXPECTED/.claude/agents" "*.md"

copy_flat "$BASE_DIR/rules"         "$EXPECTED/.claude/rules" "*.md"
[[ -d "$LANG_DIR/rules" ]] && copy_flat "$LANG_DIR/rules" "$EXPECTED/.claude/rules" "*.md"

copy_subdirs "$BASE_DIR/skills"     "$EXPECTED/.claude/skills"
[[ -d "$LANG_DIR/skills" ]] && copy_subdirs "$LANG_DIR/skills" "$EXPECTED/.claude/skills"

copy_flat "$BASE_DIR/hooks"         "$EXPECTED/.claude/hooks"
[[ -d "$LANG_DIR/hooks" ]] && copy_flat "$LANG_DIR/hooks" "$EXPECTED/.claude/hooks"

copy_flat "$BASE_DIR/tools"         "$EXPECTED/.claude/tools"
[[ -d "$LANG_DIR/tools" ]] && copy_flat "$LANG_DIR/tools" "$EXPECTED/.claude/tools"

# ── Load ignore patterns from .claude/template.ignore ────────────────────────
IGNORE_PATTERNS=()
IGNORE_FILE="$DEST/.claude/template.ignore"
if [[ -f "$IGNORE_FILE" ]]; then
  while IFS= read -r line; do
    [[ "$line" =~ ^[[:space:]]*$  ]] && continue  # blank
    [[ "$line" =~ ^[[:space:]]*# ]] && continue  # comment
    IGNORE_PATTERNS+=("$line")
  done < "$IGNORE_FILE"
fi

is_ignored() {
  local rel="$1"
  for pattern in "${IGNORE_PATTERNS[@]+"${IGNORE_PATTERNS[@]}"}"; do
    # shellcheck disable=SC2254
    case "$rel" in $pattern) return 0 ;; esac
  done
  return 1
}

# ── Compare expected vs actual ────────────────────────────────────────────────
MODIFIED=()
ADDED=()
IGNORED=()
BESPOKE=()

while IFS= read -r exp_file; do
  rel="${exp_file#"$EXPECTED"/}"
  if is_ignored "$rel"; then
    IGNORED+=("$rel")
    continue
  fi
  act_file="$DEST/$rel"
  if [[ ! -f "$act_file" ]]; then
    ADDED+=("$rel")
  elif ! diff -q "$exp_file" "$act_file" > /dev/null 2>&1; then
    MODIFIED+=("$rel")
  fi
done < <(find "$EXPECTED" -type f | sort)

# Bespoke: in project's .claude/ but not in template (and not template.ignore itself)
while IFS= read -r act_file; do
  rel="${act_file#"$DEST"/}"
  [[ "$rel" == ".claude/template.lock"       ]] && continue
  [[ "$rel" == ".claude/template.ignore"     ]] && continue
  [[ "$rel" == ".claude/settings.local.json" ]] && continue
  [[ ! -f "$EXPECTED/$rel" ]] && BESPOKE+=("$rel")
done < <({ find "$DEST/.claude" -type f 2>/dev/null; } | sort)

# ── Print plan ────────────────────────────────────────────────────────────────
echo "Project:  $(basename "$DEST")"
echo "Language: $LANG"
echo "Version:  $OLD_VERSION → $NEW_VERSION"
echo ""

if [[ ${#MODIFIED[@]} -eq 0 && ${#ADDED[@]} -eq 0 ]]; then
  echo "No template changes to apply."
else
  if [[ ${#MODIFIED[@]} -gt 0 ]]; then
    echo "Modified (${#MODIFIED[@]}):"
    for f in "${MODIFIED[@]}"; do
      echo ""
      echo "  ~ $f"
      diff -u "$DEST/$f" "$EXPECTED/$f" \
        --label "current" --label "updated" \
        | tail -n +3 | sed 's/^/    /' | head -40 || true
    done
    echo ""
  fi

  if [[ ${#ADDED[@]} -gt 0 ]]; then
    echo "New files (${#ADDED[@]}):"
    for f in "${ADDED[@]}"; do
      echo "  + $f"
    done
    echo ""
  fi
fi

if [[ ${#IGNORED[@]} -gt 0 ]]; then
  echo "Ignored (${#IGNORED[@]}) — pinned in .claude/template.ignore:"
  for f in "${IGNORED[@]}"; do
    echo "  - $f"
  done
  echo ""
fi

if [[ ${#BESPOKE[@]} -gt 0 ]]; then
  echo "Bespoke files — in project but not in template (not touched):"
  for f in "${BESPOKE[@]}"; do
    echo "  * $f"
  done
  echo ""
fi

# ── Exit here if plan-only ────────────────────────────────────────────────────
[[ "$MODE" == "--plan" ]] && exit 0

# ── Apply ─────────────────────────────────────────────────────────────────────
if [[ ${#MODIFIED[@]} -eq 0 && ${#ADDED[@]} -eq 0 ]]; then
  # Still write lock if it didn't exist (project adopted without /new-project)
  if [[ ! -f "$LOCK" ]]; then
    mkdir -p "$(dirname "$LOCK")"
    DATE=$(date +%Y-%m-%dT%H:%M:%S)
    cat > "$LOCK" <<EOF
lang=$LANG
version=$NEW_VERSION
hash=$NEW_HASH
updated=$DATE
EOF
    echo "No template changes — lock file created ($LANG, $NEW_VERSION)"
  fi
  exit 0
fi

for f in "${MODIFIED[@]}" "${ADDED[@]}"; do
  dst="$DEST/$f"
  mkdir -p "$(dirname "$dst")"
  cp "$EXPECTED/$f" "$dst"
done

if compgen -G "$DEST/.claude/hooks/*" > /dev/null 2>&1; then
  chmod +x "$DEST/.claude/hooks/"*
fi

DATE=$(date +%Y-%m-%dT%H:%M:%S)
cat > "$LOCK" <<EOF
lang=$LANG
version=$NEW_VERSION
hash=$NEW_HASH
updated=$DATE
EOF

echo "Applied: ${#MODIFIED[@]} modified, ${#ADDED[@]} added — $OLD_VERSION → $NEW_VERSION"
