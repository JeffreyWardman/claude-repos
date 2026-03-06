---
description: Run the full C++ CI pipeline — build, lint, test. Use when the user wants to verify everything passes before pushing, opening a PR, or releasing.
---

Run the full CI pipeline locally. Execute each step in order and stop on first failure.

1. **Build**:
   ```
   make build_debug
   ```

2. **Lint**:
   ```
   make lint
   ```

3. **Test**:
   ```
   make run_tests
   ```

Report a summary at the end: which steps passed, which failed with the relevant error output.
