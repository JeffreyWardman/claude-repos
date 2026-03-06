---
name: pr
description: Create a pull request for the current branch. Use when the user says "create a PR", "open a pull request", "submit this branch", or work on a branch is ready for review.
user-invocable: true
---

Create a pull request for the current branch.

1. Run `git log main...HEAD --oneline` to see all commits. If that fails, try `master` or `origin/HEAD`.
2. Run `git diff main...HEAD --stat` to see the scope of changes.
3. Draft:
   - **Title**: imperative mood, under 70 characters, describes the change (not "update stuff")
   - **Body**:
     - What: one paragraph describing what changed
     - Why: why this change was needed
     - Testing: how it was tested
4. Show the draft to the user and confirm before creating.
5. Run: `gh pr create --title "..." --body "..."`
6. Return the PR URL.
