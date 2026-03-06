---
description: Audit Cargo dependencies for outdated, unused, or insecure crates. Use when the user asks to check, update, or clean up Cargo.toml dependencies.
---

Check Rust dependencies for issues.

1. List outdated dependencies:
   ```
   cargo outdated
   ```
   If `cargo-outdated` is not installed: `cargo install cargo-outdated`.

2. Run security audit:
   ```
   cargo audit
   ```
   If `cargo-audit` is not installed: `cargo install cargo-audit`.

3. Check for unused dependencies:
   ```
   cargo machete
   ```
   If `cargo-machete` is not installed: `cargo install cargo-machete`.

4. Report findings grouped by severity. Do not upgrade without explicit confirmation.
