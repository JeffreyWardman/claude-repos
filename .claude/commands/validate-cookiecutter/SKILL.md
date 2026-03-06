---
name: validate-cookiecutter
description: Validate that cookiecutter projects match current templates. Use when the user wants to check for configuration drift or audit which projects are out of sync.
argument-hint: "[project-path|all]"
user-invocable: true
---

Validate that cookiecutter projects have Claude configs matching the current templates.

`$ARGUMENTS` is either a specific project path, "all", or empty.

**Step 1 — Determine scope** (skip if `$ARGUMENTS` is already a path or "all"):

Ask the user (one message, use AskUserQuestion):
- **Validate all** projects in `projects/`, or
- **Pick one** — list the projects found in `projects/` (by reading `.claude/template.lock` in each subdirectory) and let them choose.

**Step 2 — Run validation**:

```
bash .claude/commands/validate-cookiecutter/script.sh "{path_or_all}"
```

Show the full output.

**Step 3 — Summarise results**:

For each project, report:
- **PASS**: all `.claude/` config files match the current templates.
- **FAIL**: list the issues:
  - `MISSING` — file exists in the template but not the project.
  - `DIFFERS` — file exists but content doesn't match (show the diff).
  - `EXTRA` — file exists in the project's `.claude/` but not in the template.

If any projects fail, suggest running `/update-project {path}` to sync them.
