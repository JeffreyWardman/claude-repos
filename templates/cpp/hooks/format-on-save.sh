#!/usr/bin/env bash
# PostToolUse hook: run clang-format on C++ source files after Write or Edit.
input=$(cat)
file=$(echo "$input" | jq -r '.tool_input.file_path // ""' 2>/dev/null)

if echo "$file" | grep -qE '\.(cpp|cc|cxx|h|hpp)$'; then
  clang-format -i "$file" 2>/dev/null || true
fi
