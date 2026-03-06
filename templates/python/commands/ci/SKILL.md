---
description: Run the full Python CI pipeline — ruff, mypy, pytest, deptry. Use when the user wants to verify everything passes before pushing, opening a PR, or releasing.
---

Run the full CI pipeline locally. Execute each step in order and stop on first failure.

1. **Format check**:
   ```
   uv run ruff format --check .
   ```

2. **Lint**:
   ```
   uv run ruff check .
   ```

3. **Type check**:
   ```
   uv run mypy .
   ```

4. **Test**:
   ```
   uv run pytest -x -q
   ```

5. **Dependency hygiene**:
   ```
   uv run deptry .
   ```

Report a summary at the end: which steps passed, which failed with the relevant error output.
