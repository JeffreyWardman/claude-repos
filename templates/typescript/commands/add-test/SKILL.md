---
description: Scaffold a Vitest test file for a module or component. Use when the user asks to add tests, write tests, or increase test coverage for specific TypeScript code.
---

Scaffold a Vitest test file for a given module or component.

1. Determine the target — ask if not clear from context.
2. Create `{module}.test.ts` co-located with the source:
   ```ts
   import { describe, it, expect } from "vitest";
   import { target } from "./{module}";

   describe("{module}", () => {
     it("{scenario}", () => {
       // arrange

       // act
       const result = target(...);

       // assert
       expect(result).toBe(expected);
     });
   });
   ```
3. For React components, use `@testing-library/react` with `render` and `screen`.
4. Run `bun vitest run {module}.test.ts` to confirm it passes.
