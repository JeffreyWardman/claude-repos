---
description: Check VCPKG dependencies for issues and missing packages. Use when the user asks to add, check, or update C++ library dependencies.
---

Check C++ dependencies managed by VCPKG.

1. List current dependencies from `vcpkg.json`:
   ```
   cat vcpkg.json | jq '.dependencies'
   ```

2. Check for available updates:
   ```
   vcpkg update
   ```

3. Verify all declared dependencies resolve correctly:
   ```
   make build_debug
   ```

4. Scan includes for headers not covered by `vcpkg.json` dependencies.
5. Report findings. Do not modify `vcpkg.json` without explicit confirmation.
