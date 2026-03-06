---
description: Run Clippy static analysis with warnings as errors. Use when the user asks to lint, or after writing new Rust code to catch idiom and correctness issues.
---

Run Clippy static analysis.

```
cargo clippy -- -D warnings
```

This treats all warnings as errors. Report any lint failures with file, line, and the suggested fix.
If there are auto-fixable issues, offer to run `cargo clippy --fix`.
