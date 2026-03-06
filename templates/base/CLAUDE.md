# Project

## Code Style
- Minimum viable solution. No over-engineering, no speculative abstractions.
- No comments unless logic is genuinely non-obvious.
- No docstrings on code not explicitly requested.
- Delete dead code; don't comment it out.
- Prefer editing existing files over creating new ones.
- Don't add error handling for scenarios that can't happen in practice.

## Decisions
- Ask before any destructive operation (delete files, force-push, hard reset, drop tables).
- Never commit or push without explicit instruction.
- When multiple valid approaches exist, propose the best one with brief rationale.
- If blocked, surface the blocker — don't retry the same failing approach.

## Communication
- Short and direct. No filler.
- Reference code as `file_path:line_number`.
- No emojis.
- No time estimates.

