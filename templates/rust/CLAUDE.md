## Rust Conventions
- Use `cargo` for all build, test, and dependency management.
- Run `clippy` with `-D warnings` — treat all clippy lints as errors.
- Use `rustfmt` for formatting (no manual formatting).
- Avoid `unsafe` blocks unless strictly necessary; document every `unsafe` with a `// SAFETY:` comment.
- Prefer `?` for error propagation over `unwrap()`/`expect()` in library code.
- Use `expect()` with a descriptive message in binary/test code where panics are acceptable.
- Target the current stable Rust toolchain.
