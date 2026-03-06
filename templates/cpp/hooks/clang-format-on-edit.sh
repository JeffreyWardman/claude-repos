#!/usr/bin/env bash
# PostToolUse hook: run clang-format after editing C++ source files.
# Receives tool event JSON on stdin.
set -euo pipefail

input=$(cat)
file=$(echo "$input" | python3 -c "
import sys, json
d = json.load(sys.stdin)
print(d.get('tool_input', {}).get('file_path', ''))
" 2>/dev/null || echo "")

if [[ "$file" =~ \.(cpp|cc|cxx|h|hpp)$ ]] && command -v clang-format &>/dev/null; then
  clang-format -i "$file"
fi
