#!/usr/bin/env bash
set -euo pipefail

TEMPLATE_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/../../.." && pwd)"

NAME="${1:?Usage: new-project.sh <name> <lang> <path>}"
LANG="${2:?Usage: new-project.sh <name> <lang> <path>}"
DEST="${3:-$TEMPLATE_ROOT/projects/$NAME}"

case "$LANG" in
  cpp|python|typescript|rust) ;;
  *) echo "Unknown language: $LANG. Valid options: cpp, python, typescript, rust" >&2; exit 1 ;;
esac

PARENT="$(dirname "$DEST")"
SLUG=$(echo "$NAME" | tr '[:upper:]' '[:lower:]' | tr ' -' '_')

# For cookiecutter langs, the actual directory name is the slug
case "$LANG" in
  cpp|python) DEST="$PARENT/$SLUG" ;;
esac

if [[ -d "$DEST" ]]; then
  echo "Error: $DEST already exists" >&2
  exit 1
fi

echo "Creating project '$NAME' ($LANG) at $DEST"

# Run cookiecutter for languages that have a template; otherwise create dir
case "$LANG" in
  cpp)
    mkdir -p "$PARENT"
    cookiecutter https://github.com/JeffreyWardman/cookiecutter-cpp/ \
      --output-dir "$PARENT" --no-input \
      project_name="$NAME" project_slug="$SLUG"
    ;;
  python)
    mkdir -p "$PARENT"
    cookiecutter https://github.com/JeffreyWardman/cookiecutter-python \
      --output-dir "$PARENT" --no-input \
      project_name="$NAME" project_slug="$SLUG"
    ;;
  *)
    # rust / typescript: no cookiecutter template yet, create empty project dir
    mkdir -p "$DEST/.claude/"{commands,hooks,rules,skills,tools}
    ;;
esac

if [[ ! -d "$DEST" ]]; then
  echo "Error: expected project directory '$DEST' not found after scaffolding" >&2
  exit 1
fi

# Ensure .claude subdirs exist (cookiecutter output won't have them)
mkdir -p "$DEST/.claude/"{commands,hooks,rules,skills,tools,agents}

LANG_DIR="$TEMPLATE_ROOT/templates/$LANG"

# flat file copier (agents, rules, hooks, tools)
copy_flat() {
  local src="$1" dst="$2"
  [[ -d "$src" ]] && find "$src" -maxdepth 1 -type f -exec cp {} "$dst/" \;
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

BASE="$TEMPLATE_ROOT/templates/base"

# Overlay base Claude templates
cp "$BASE/CLAUDE.md" "$DEST/CLAUDE.md"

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
  ' "$BASE/settings.json" "$LANG_DIR/settings.json" > "$DEST/.claude/settings.json"
else
  cp "$BASE/settings.json" "$DEST/.claude/settings.json"
fi

copy_subdirs "$BASE/commands"  "$DEST/.claude/commands"
copy_flat    "$BASE/agents"    "$DEST/.claude/agents"
copy_flat    "$BASE/rules"     "$DEST/.claude/rules"
copy_subdirs "$BASE/skills"    "$DEST/.claude/skills"
copy_flat    "$BASE/hooks"     "$DEST/.claude/hooks"
copy_flat    "$BASE/tools"     "$DEST/.claude/tools"

# Merge language-specific Claude templates on top
if [[ -f "$LANG_DIR/CLAUDE.md" ]]; then
  echo "" >> "$DEST/CLAUDE.md"
  cat "$LANG_DIR/CLAUDE.md" >> "$DEST/CLAUDE.md"
fi

copy_subdirs "$LANG_DIR/commands"  "$DEST/.claude/commands"
copy_flat    "$LANG_DIR/agents"    "$DEST/.claude/agents"
copy_flat    "$LANG_DIR/rules"     "$DEST/.claude/rules"
copy_subdirs "$LANG_DIR/skills"    "$DEST/.claude/skills"
copy_flat    "$LANG_DIR/hooks"     "$DEST/.claude/hooks"
copy_flat    "$LANG_DIR/tools"     "$DEST/.claude/tools"

# Write template.lock
HASH=$(cd "$TEMPLATE_ROOT" && git rev-parse --short HEAD 2>/dev/null || echo "unknown")
VERSION="0.0.0"
DATE=$(date +%Y-%m-%dT%H:%M:%S)

cat > "$DEST/.claude/template.lock" <<EOF
lang=$LANG
version=$VERSION
hash=$HASH
updated=$DATE
EOF

echo ""
echo "Done. Template: $VERSION ($HASH)"
echo ""
echo "Files created:"
find "$DEST" -type f | sort | sed "s|$DEST/||"
