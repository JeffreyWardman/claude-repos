---
description: Run the full CI quality pipeline locally — lint, typecheck, test, build. Use when the user wants to verify everything passes before pushing, opening a PR, or releasing.
---

Run the full CI pipeline locally. Execute each step in order and stop on first failure.

> `/lint`, `/test`, and `/build` are provided by language-specific templates. If a step isn't available for this project, skip it and note that in the summary.

1. **Lint** — run `/lint` if available.
2. **Test** — run `/test`.
3. **Build** — run `/build` if the project has a build step.

Report a summary at the end:
- Which steps passed
- Which step failed (if any), with the relevant error output
- Which steps were skipped as not configured
- Do not proceed to the next step if the current one fails
