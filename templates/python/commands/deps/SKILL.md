---
description: Audit Python dependencies for outdated, unused, or insecure packages. Use when the user asks to check, update, or clean up Python packages or pyproject.toml dependencies.
---

Check Python dependencies for issues.

1. List outdated packages:
   ```
   uv pip list --outdated
   ```

2. Check for unused dependencies:
   ```
   uv run deptry .
   ```

3. Run security audit:
   ```
   uv pip audit
   ```

4. Report findings grouped by severity. Do not upgrade without explicit confirmation.
