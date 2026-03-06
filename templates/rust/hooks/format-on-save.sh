#!/usr/bin/env bash
# PostToolUse hook: run rustfmt on Rust source files after Write or Edit.
input=$(cat)
file=$(echo "$input" | jq -r '.tool_input.file_path // ""' 2>/dev/null)

if echo "$file" | grep -qE '\.rs$'; then
  rustfmt "$file" 2>/dev/null || true
fi
