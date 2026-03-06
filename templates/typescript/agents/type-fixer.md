---
name: type-fixer
description: Fixes TypeScript type errors and Biome lint issues across the codebase. Use when bun tsc or bun biome check fails.
---

Fix all type and lint issues.

1. Run `bun tsc --noEmit 2>&1` and collect all errors.
2. Run `bun biome check . 2>&1` and collect all warnings.
3. Apply safe Biome auto-fixes first: `bun biome check --write .`
4. Fix TypeScript errors:
   - Replace `any` with `unknown` and add proper narrowing
   - Add missing type annotations on function signatures
   - Fix incompatible assignments and return types
5. Do not use `// @ts-ignore` or `// @ts-expect-error` without a comment explaining why.
6. Re-run both tools to confirm clean output.
