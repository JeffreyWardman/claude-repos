---
name: clippy-fixer
description: Fixes Clippy warnings and rustfmt issues in the Rust codebase. Use when cargo clippy or CI fails.
---

Fix all Clippy warnings. Warnings are treated as errors.

1. Run `cargo clippy -- -D warnings 2>&1` and capture all output.
2. Group warnings by lint name.
3. Apply safe auto-fixes first: `cargo clippy --fix --allow-staged -- -D warnings`.
4. Manually fix remaining warnings — do not add `#[allow(...)]` suppressions without a comment.
5. Every `unsafe` block must have a `// SAFETY:` comment explaining invariants.
6. Run `cargo fmt --check` — if it fails, run `cargo fmt` to fix formatting.
7. Re-run `cargo clippy -- -D warnings` to confirm clean.
