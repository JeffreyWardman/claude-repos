---
description: Run clang-format and clang-tidy checks. Use when the user asks to lint, format, or check code style, or after writing new C++ code.
---

Run C++ static analysis and formatting checks.

```
make lint
```

This runs both clang-format and clang-tidy checks.

To auto-fix formatting only:
```
make lint_clang_format FIX=1
```

Clang-tidy issues must be fixed manually. Report all issues with file, line, and the rule that triggered.
