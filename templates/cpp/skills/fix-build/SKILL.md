---
name: fix-build
description: Diagnose and fix build failures by analyzing compiler output. Use when the build fails, there are compiler errors, or the user asks to fix a broken build.
user-invocable: true
argument-hint: "[debug|release|cicd]"
---

Diagnose and fix build failures.

## Steps

1. Run the build using the Makefile target for the requested variant ($ARGUMENTS, default "debug"):
   - "debug" → `make build_debug 2>&1`
   - "release" → `make build_release 2>&1`
   - "cicd" → `make build_cicd 2>&1`

2. If the build fails, analyze the compiler output:
   - Identify the failing source file(s) and line numbers
   - Read the relevant source files
   - Determine the root cause (missing includes, type errors, linker issues, etc.)

3. Fix the issues:
   - Apply the minimal fix needed
   - Re-run the build to verify

4. If the build succeeds, report what was fixed.
