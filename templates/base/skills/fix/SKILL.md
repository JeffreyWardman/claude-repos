---
name: fix
description: Diagnose and fix an error or failing test. Use when there is an error message, failing test, exception, or unexpected behavior.
argument-hint: "[error message or description]"
user-invocable: true
---

Diagnose and fix: $ARGUMENTS

1. Read the error message carefully — identify the file, line, and error type.
2. Read the relevant source code. Do not guess — find the actual cause.
3. Identify the root cause (not just the symptom where the error surfaces).
4. Apply the minimal fix that resolves the root cause. Do not refactor surrounding code.
5. If the fix is non-obvious, explain the root cause in one sentence.
6. Check if the same bug exists elsewhere in the codebase.
