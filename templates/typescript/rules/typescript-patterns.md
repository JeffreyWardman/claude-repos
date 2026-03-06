---
description: TypeScript coding patterns — unknown over any, named exports, Drizzle types, TanStack conventions.
---

# TypeScript Patterns

- `unknown` over `any` — narrow with type guards before use.
- Prefer `type` aliases over `interface` for unions and computed types; use `interface` for object shapes that may be extended.
- Named exports everywhere. Default exports only for route components (TanStack Router convention).
- `const` over `let`. Never `var`.
- Exhaustive `switch` with `satisfies never` in the default branch for discriminated unions.
- Use Drizzle's type inference (`typeof schema.table.$inferSelect`) — do not duplicate DB types manually.
- TanStack Router: define loader data types via `createFileRoute` — do not cast router context.
- shadcn/ui components live in `src/components/ui/` — do not modify them directly; compose on top.
- Tailwind: use `cn()` utility for conditional class merging, not string interpolation.
- Server functions (TanStack Start `createServerFn`) for all DB reads/writes — never expose Drizzle to the client bundle.
