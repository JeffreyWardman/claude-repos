---
description: Bump version, update changelog, tag, and prepare for release using commitizen. Use when the user says "release", "bump version", "cut a release", "tag", or "publish".
---

Prepare a release. Follow these steps in order.

1. **Pre-flight checks**:
   - Confirm on the main branch (or the release branch if specified).
   - Confirm working tree is clean (`git status`). Abort if there are uncommitted changes.
   - Run `/ci` to verify everything passes. Abort if CI fails.

2. **Version bump**:
   - Run `cz bump --dry-run` to preview the next version.
   - Show the proposed version and changelog entries to the user.
   - Wait for explicit confirmation before proceeding.

3. **Execute bump**:
   - Run `cz bump` (this updates version files, CHANGELOG.md, and creates a tagged commit).

4. **Summary**:
   - Show the new version tag.
   - Show the changelog diff.
   - Remind the user to push with `git push --follow-tags` — do not push automatically.
