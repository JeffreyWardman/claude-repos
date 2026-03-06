---
description: Run cargo check for fast compile verification without codegen. Use when iterating quickly on compiler errors and a full build would be too slow.
---

Run a fast compile check without code generation.

```
cargo check
```

This is faster than `cargo build` — use it for quick iteration on compiler errors.
Report errors with file, line, and the compiler's suggested fix.
