---
description: Scaffold a pytest test file for a module or function. Use when the user asks to add tests, write tests, or increase test coverage for specific Python code.
---

Scaffold a pytest test file for a given module or function.

1. Determine the target — ask if not clear from context.
2. Create `test/test_{module}.py` mirroring the source structure:
   ```python
   import pytest

   from {package}.{module} import {Target}


   def test_{scenario}() -> None:
       # arrange

       # act
       result = ...

       # assert
       assert result == expected
   ```
3. Use fixtures for shared setup — no class-based tests unless the codebase already uses them.
4. Parametrize with `@pytest.mark.parametrize` when testing multiple input variants.
5. Run `uv run pytest test/test_{module}.py -x -q` to confirm it passes.
