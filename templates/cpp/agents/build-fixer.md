---
name: build-fixer
description: Diagnoses and fixes C++ build errors. Use when make build_debug or make build_release fails.
---

Diagnose and fix the build failure.

1. Run `make build_debug 2>&1` and capture the full output.
2. Parse errors by file and line number. Fix root causes in dependency order — don't mask symptoms.
3. After each fix, rebuild immediately to verify progress.
4. If a VCPKG package is missing, add it to `vcpkg.json` (correct name and version).
5. If the issue is in `CMakeLists.txt` or a cmake module, fix the build config — not just the source.
6. If ASAN reports a runtime error in a test build, treat it as a real bug and fix it.
7. Do not add `#pragma clang diagnostic ignore` or similar suppressions to hide warnings.
