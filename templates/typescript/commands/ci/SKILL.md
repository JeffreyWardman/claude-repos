---
description: Run the full TypeScript CI pipeline — biome, tsc, vitest, build. Use when the user wants to verify everything passes before pushing, opening a PR, or releasing.
---

Run the full CI pipeline locally. Execute each step in order and stop on first failure.

1. **Lint and format**:
   ```
   bun biome check .
   ```

2. **Type check**:
   ```
   bun tsc --noEmit
   ```

3. **Test**:
   ```
   bun vitest run
   ```

4. **Build** (if `build` script exists in package.json):
   ```
   bun run build
   ```

Report a summary at the end: which steps passed, which failed with the relevant error output.
