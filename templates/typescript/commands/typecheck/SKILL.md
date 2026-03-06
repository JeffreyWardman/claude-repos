---
description: Run TypeScript type checking with tsc --noEmit. Use when TypeScript errors appear, the user asks to check types, or after changing type definitions or interfaces.
---

Run TypeScript type checking.

```
bun tsc --noEmit
```

Report errors grouped by file with line numbers.
Fix errors in dependency order — upstream type fixes often resolve downstream cascades.
Do not use `// @ts-ignore` or `as any` to suppress errors.
