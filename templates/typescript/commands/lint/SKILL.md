---
description: Run Biome linting, formatting, and TypeScript type checks. Use when the user asks to lint, format, or check code quality, or after writing new TypeScript code.
---

Run TypeScript linting, formatting, and type checks.

1. Biome (lint + format check):
   ```
   bun biome check .
   ```
   To auto-fix:
   ```
   bun biome check --write .
   ```

2. Type check:
   ```
   bun tsc --noEmit
   ```

Report all issues with file, line, and rule. Fix Biome issues before addressing type errors.
