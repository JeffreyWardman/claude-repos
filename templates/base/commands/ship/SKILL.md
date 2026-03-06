---
description: Run tests, lint, flag blockers, and draft a commit message. Use when the user says "ship", "ready to commit", "prepare to commit", or wants a pre-commit readiness check.
---

Prepare the current work to ship.

> `/test` and `/lint` are provided by language-specific templates. Skip any step that isn't available and note it.

1. **Run tests** — run `/test`. Report pass/fail; show failing test names and errors.

2. **Run linter/formatter** — run `/lint`. List any failures or formatting violations.

3. **List changed files** — run `git diff --stat HEAD` to show what has changed since the last commit. If nothing is staged, also show `git status --short`.

4. **Flag blockers** — scan the changed files for anything that should not be committed:
   - Debug logs (`console.log`, `print(`, `dbg!`, `fmt.Println`, `pp`, etc.)
   - Hardcoded secrets or credentials (tokens, passwords, API keys, connection strings)
   - TODOs or FIXMEs that explicitly block shipping (e.g. `# TODO: fix before release`)
   - Commented-out code blocks
   - Test-only values or mock data left in production paths

5. **Draft a commit message** — write a conventional commit message for the changes:
   - Format: `type(scope): subject`
   - Types: `feat`, `fix`, `refactor`, `chore`, `docs`, `test`, `perf`
   - Subject: imperative mood, under 72 characters
   - If the changes clearly span multiple concerns, suggest splitting the commit rather than cramming everything into one message

Do not commit or push. Prepare and report only.
