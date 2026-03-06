---
description: Constraints for safe git operations — prevents force-push, secret commits, and hook bypasses.
---

# Git Safety

- Never force-push to `main` or `master`.
- Never use `--no-verify` to skip hooks.
- Never amend a commit that has already been pushed.
- Always confirm before: force-push to any branch, hard reset, branch delete, rebase with conflicts.
- Prefer creating a new commit over amending when fixing a recent pushed commit.
- Never stage `.env`, `.env.local`, secrets, credentials, private keys, build artifacts, or generated files.
- Before `git add -A`, run `git status` to verify no unintended files are included.
- Never commit or push without explicit user instruction.
- Tests must pass before committing.
