---
description: Run mypy type checking in strict mode. Use when mypy errors appear, the user asks to check types, or after adding or changing type annotations.
---

Run mypy type checking.

```
uv run mypy .
```

If specific files are requested:
```
uv run mypy {files}
```

Report errors grouped by file. For each error show the file, line, error code, and message.
Fix errors in dependency order — upstream fixes often resolve downstream cascades.
