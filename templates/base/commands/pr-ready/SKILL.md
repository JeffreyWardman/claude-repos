---
description: Verify the current branch is ready for a pull request — CI, review, and PR creation. Use when the user says "open a PR", "create a pull request", "submit this branch", or "I'm done with this feature".
---

Prepare the current branch for a pull request.

1. **Verify branch**:
   - Confirm not on `main` or `master`. Abort if so.
   - Run `git log main...HEAD --oneline` to show what commits will be in the PR.

2. **Run CI**:
   - Run `/ci`. Abort if any step fails.

3. **Self-review**:
   - Run `git diff main...HEAD` and review for:
     - Debug code left in (print statements, console.log, TODO/FIXME)
     - Hardcoded secrets or credentials
     - Large files that shouldn't be committed
     - Missing test coverage for new logic
   - Report any issues found. If critical issues exist, stop and list them.

4. **Create PR**:
   - If all checks pass, run `/pr` to draft and create the pull request.
