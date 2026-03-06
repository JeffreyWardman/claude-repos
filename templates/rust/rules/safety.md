---
description: Rust safety rules — unsafe documentation, no unwrap in libraries, stable toolchain only.
---

## Rust Safety Rules

- Every `unsafe` block must have a `// SAFETY:` comment explaining the invariants upheld.
- No `unsafe` in library code without prior approval. Prefer safe abstractions.
- Use `?` for error propagation in library code. No `unwrap()` in library code.
- In binary and test code, use `expect("descriptive message")` — never bare `unwrap()`.
- Target stable Rust. No nightly features without explicit justification.
- Prefer `Arc<Mutex<T>>` over raw synchronisation primitives.
