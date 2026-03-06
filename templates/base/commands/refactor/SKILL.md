---
description: Refactor code with test verification at each step. Use when the user asks to refactor, restructure, simplify, or clean up existing code without changing its behavior.
---

Refactor code with safety checks.

1. Identify what needs refactoring — ask if not clear from context.
2. Read the target code and all call sites before making any changes.
3. State the refactoring goal in one sentence (e.g., "Extract method to reduce duplication").
4. Apply the refactoring in small, testable steps — not one giant change.
5. After each step, run the project's test suite to verify no regressions.
6. If tests fail, undo the last step and try a different approach.
7. Do not change behaviour — refactoring is structure-only. If a behaviour change is needed, flag it separately.
