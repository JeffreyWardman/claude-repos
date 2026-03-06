---
description: Git workflow rules — conventional commits, branch naming, PR conventions, staging discipline.
---

## Git Rules

### Staging
- Stage specific files by name — never `git add -A` or `git add .`.
- Never commit `.env`, `*.key`, credential files, or anything in `.gitignore`.

### Commits
- Conventional commits: `type(scope): description`
- Types: `feat`, `fix`, `refactor`, `test`, `docs`, `chore`, `perf`
- Imperative mood: "add feature" not "added feature"
- Subject line: 50 characters max
- Body: explain WHY, not WHAT (the code shows what)

### Branches
- `main` — production, always deployable
- `feat/short-description`
- `fix/issue-description`
- `chore/task-description`

### Pull Requests
- Always create PRs as **draft** (`gh pr create --draft`).
- If a Jira project key is configured in `CLAUDE.md` (e.g. `jira-project: C3`), prefix PR titles with `{KEY}-<id>: <lowercase description>` — e.g. `C3-163: fix bug relating to cicd`.
- After creating a PR, if a Jira issue is referenced: transition it to **In Progress** and ensure it is assigned to the current sprint. Use the Atlassian MCP tools (`transitionJiraIssue`, `editJiraIssue`) to do this automatically — do not ask for confirmation.
- Squash feature commits on merge; use merge commits for releases.

### Conflicts & hooks
- Never amend a commit that has already been pushed.
- Resolve merge conflicts properly — do not discard the other side's changes.
- If a pre-commit hook fails, fix the underlying issue; do not bypass with `--no-verify`.
