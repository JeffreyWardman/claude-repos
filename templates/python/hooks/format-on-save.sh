#!/usr/bin/env bash
# PostToolUse hook: run ruff format on Python files after Write or Edit.
input=$(cat)
file=$(echo "$input" | jq -r '.tool_input.file_path // ""' 2>/dev/null)

if echo "$file" | grep -qE '\.py$'; then
  uv run ruff format "$file" 2>/dev/null || true
fi
