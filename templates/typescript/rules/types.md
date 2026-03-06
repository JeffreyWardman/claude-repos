---
description: TypeScript type rules — no any, no unguarded assertions, readonly by default.
---

## TypeScript Type Rules

- No `any` — use `unknown` with type narrowing, or define a proper type.
- No type assertions (`as T`) without a comment explaining why it is safe.
- Prefer named exports over default exports.
- Use `satisfies` for config objects to retain literal types while still type-checking.
- Keep component prop interfaces in the same file as the component.
- Use `readonly` on arrays and object types where mutation is not intended.
