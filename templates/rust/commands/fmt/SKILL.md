---
description: Check and apply rustfmt formatting. Use when the user asks to format code, or before committing to ensure consistent Rust style.
---

Check and apply Rust formatting.

1. Check:
   ```
   cargo fmt -- --check
   ```

2. If there are formatting issues, apply them:
   ```
   cargo fmt
   ```

Always apply formatting — rustfmt is the authority on Rust style.
