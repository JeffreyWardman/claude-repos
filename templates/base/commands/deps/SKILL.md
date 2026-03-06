---
description: Check project dependencies for outdated, unused, or insecure packages. Use when the user asks to audit, update, or clean up dependencies.
---

Check project dependencies for issues.

1. List all direct dependencies and their versions.
2. Check for outdated packages — report major version bumps separately from minor/patch.
3. Check for unused dependencies that can be removed.
4. Check for missing dependencies (imports without a corresponding package).
5. Report security advisories if the package manager supports audit.
6. Do not upgrade anything without explicit confirmation — report findings only.
