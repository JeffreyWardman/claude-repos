---
description: Add a shadcn/ui component and set up proper imports. Use when the user asks to add a UI component, button, dialog, input, or any other shadcn/ui primitive.
---

Add a shadcn/ui component to the project.

1. Install the component:
   ```bash
   bunx --bun shadcn@latest add {component-name}
   ```
   This writes the component source to `src/components/ui/`.

2. Import from the ui directory — never copy-paste the generated source elsewhere.

3. If you need a variant or wrapper, create a separate file (e.g., `src/components/Button.tsx`)
   that imports and re-exports from the ui primitive with the customisation applied.

4. Do not edit files under `src/components/ui/` directly — they are regenerated on upgrade.
