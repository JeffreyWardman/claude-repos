---
description: Rust coding patterns — error propagation, iterators, derive traits, minimal pub visibility.
---

# Rust Patterns

- Prefer `?` for error propagation in library code. `expect()` with a descriptive message in binary/test code.
- `unwrap()` only in tests or when a `None`/`Err` is provably impossible — add a comment explaining why.
- Derive `Debug` on all public types. Derive `Clone`, `PartialEq` where it makes sense.
- Prefer iterators and combinators over explicit loops: `.map()`, `.filter()`, `.fold()`, `.collect()`.
- Use `#[derive(thiserror::Error)]` for library error types; `anyhow::Result` for application code.
- Newtype pattern to prevent mixing semantically different values of the same primitive type.
- `impl Trait` in function arguments for flexibility; concrete return types for clarity.
- Every `unsafe` block must have a `// SAFETY:` comment explaining the invariant upheld.
- Module privacy: keep `pub` minimal — default to `pub(crate)` or private.
