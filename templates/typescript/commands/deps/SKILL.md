---
description: Audit npm/bun dependencies for outdated, unused, or insecure packages. Use when the user asks to check, update, or clean up package.json dependencies.
---

Check TypeScript/JavaScript dependencies for issues.

1. List outdated packages:
   ```
   bun outdated
   ```

2. Run security audit:
   ```
   bun audit
   ```

3. Check for unused dependencies by scanning imports:
   - Compare `package.json` dependencies against actual imports in `src/`.

4. Report findings grouped by severity. Do not upgrade without explicit confirmation.
