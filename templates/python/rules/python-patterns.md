---
description: Python coding patterns — pathlib, logging, dataclasses, specific exceptions.
---

# Python Patterns

- Prefer `pathlib.Path` over `os.path` for all filesystem operations.
- Use `logging` instead of `print`. Never use `print` for debug output.
- Prefer dataclasses or pydantic models over plain dicts for structured data.
- Use `contextlib.suppress` or `with` blocks for resource management, not bare try/finally.
- Generator expressions over list comprehensions when you don't need the full list in memory.
- `enumerate()` over `range(len(...))`. `zip()` over parallel index loops.
- Raise specific exceptions, not bare `Exception`. Catch specific exceptions, not bare `except`.
- Module-level constants in `UPPER_SNAKE_CASE`. Private helpers prefixed with `_`.
- Avoid mutable default arguments: use `None` and assign inside the function body.
