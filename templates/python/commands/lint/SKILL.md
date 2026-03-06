---
description: Run ruff linting, formatting, and mypy type checks. Use when the user asks to lint, format, or check code quality, or after writing new Python code.
---

Run Python linting, formatting, and type checks.

```
make check
```

Or individually:

1. Pre-commit (ruff + mypy):
   ```
   uv run pre-commit run --all-files
   ```

2. Dependency hygiene:
   ```
   uv run deptry .
   ```

To auto-fix ruff issues:
```
uv run ruff check --fix . && uv run ruff format .
```

Report all issues ordered by file and severity.
