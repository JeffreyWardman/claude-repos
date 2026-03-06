#!/usr/bin/env bash
# PreToolUse hook: block destructive git commands that require explicit confirmation.
input=$(cat)
cmd=$(echo "$input" | jq -r '.tool_input.command // ""' 2>/dev/null)

if echo "$cmd" | grep -qE 'git (push .*(--force|-f)|reset --hard|clean -[fdx])'; then
  echo '{"decision":"block","reason":"Destructive git command blocked. Confirm explicitly before proceeding."}'
  exit 2
fi
