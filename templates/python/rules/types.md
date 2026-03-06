---
description: Python type annotation rules — strict mypy, no Any, built-in generics.
---

## Python Type Rules

- Type-annotate every function signature — mypy runs in strict mode.
- No `Any` — use `object`, proper generics, or `Union`/`|` types.
- Use `pathlib.Path` everywhere; never `os.path`.
- No `print()` for debugging — use `logging` or pytest capture fixtures.
- Prefer built-in generic syntax: `list[T]`, `dict[K, V]`, `tuple[A, B]` (Python 3.10+).
- Use `TypeVar` or `ParamSpec` for generic functions; avoid `cast()` unless unavoidable.
