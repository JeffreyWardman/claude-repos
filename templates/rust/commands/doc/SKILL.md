---
description: Generate and check Rust documentation with cargo doc. Use when the user asks to generate docs, check doc coverage, or when rustdoc warnings need fixing.
---

Generate and check Rust documentation.

Check for documentation warnings:
```
RUSTDOCFLAGS="-D warnings" cargo doc --no-deps
```

Generate docs and open:
```
cargo doc --no-deps --open
```

Ensure all public items have documentation. Fix any broken intra-doc links.
