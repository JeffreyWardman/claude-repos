---
description: Debug a failing test, error, or unexpected behavior. Use when a test fails, an exception is thrown, output is wrong, or behavior is unexplained.
---

Debug a failing test, error, or unexpected behaviour.

1. Reproduce the failure with the minimal command — capture the exact error message and location.
2. Read the relevant source at the failing location before making any changes.
3. State the root-cause hypothesis explicitly before touching code.
4. Apply the minimal fix that addresses the root cause.
5. Re-run to confirm resolved; check no regressions in related tests.
6. If still failing after one fix attempt, surface the blocker — do not retry the same approach.
