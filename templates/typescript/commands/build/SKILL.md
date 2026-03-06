---
description: Build the TypeScript project. Use when the user asks to build, compile, or bundle the project, or to verify it compiles without errors.
---

Build the TypeScript project.

```
bun run build
```

If no `build` script exists in `package.json`, type-check instead:
```
bun tsc --noEmit
```

Report any type errors with file and line references.
