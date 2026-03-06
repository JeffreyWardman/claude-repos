#!/usr/bin/env bash
# PostToolUse hook: run biome format on TypeScript/JavaScript files after Write or Edit.
input=$(cat)
file=$(echo "$input" | jq -r '.tool_input.file_path // ""' 2>/dev/null)

if echo "$file" | grep -qE '\.(ts|tsx|js|jsx)$'; then
  bun biome format --write "$file" 2>/dev/null || true
fi
