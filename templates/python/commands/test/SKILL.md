---
description: Run the Python test suite with pytest. Use when the user asks to run tests, check if tests pass, or after making code changes that could affect behavior.
---

Run the Python test suite.

```
make test
```

Or directly:
```
uv run pytest -x -q
```

- `-x` stops on first failure.
- For verbose output or a specific test file, ask the user.
- Report failures with the relevant test name and traceback.
