---
description: Run the full Rust CI pipeline — check, fmt, clippy, test. Use when the user wants to verify everything passes before pushing, opening a PR, or releasing.
---

Run the full CI pipeline locally. Execute each step in order and stop on first failure.

1. **Compile check**:
   ```
   cargo check
   ```

2. **Format check**:
   ```
   cargo fmt -- --check
   ```

3. **Clippy**:
   ```
   cargo clippy -- -D warnings
   ```

4. **Test**:
   ```
   cargo test
   ```

Report a summary at the end: which steps passed, which failed with the relevant error output.
