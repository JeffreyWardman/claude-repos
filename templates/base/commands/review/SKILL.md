---
description: Review code changes for correctness, security, performance, and clarity. Use when the user asks to review changes, do a code review, check what's changed before merging, or passes a specific file or diff to review.
---

Review the code changes in the current session, or the file/diff specified by the user.

If no target is specified, diff the current branch:
```
git diff main...HEAD
```
If that fails, try `master...HEAD` or `origin/HEAD...HEAD`.

Focus on:
1. **Correctness** — bugs, edge cases, off-by-ones, wrong assumptions
2. **Security** — injection, auth bypass, data exposure, unvalidated input
3. **Performance** — O(n²) where O(n) is straightforward, unnecessary allocations, blocking calls
4. **Clarity** — will this be obvious to a reader in 6 months?
5. **Consistency** — style and patterns matching the rest of the codebase

Output: one-line summary of what the changes do, then bullet points grouped by severity:

**Critical** — bugs or security issues that must be fixed
**Warning** — likely problems or meaningful improvements
**Suggestion** — minor clarity or style improvements

Be terse. Skip categories with no findings. Reference `file:line` for every issue.
