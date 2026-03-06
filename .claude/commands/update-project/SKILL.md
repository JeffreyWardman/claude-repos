---
name: update-project
description: Sync an existing project's Claude configuration to the latest template version. Use when the user wants to update a project or when a project is out of date.
user-invocable: true
---

Update one or more projects' Claude configuration files from the latest template.

**Step 1 — Determine scope** (one message, use AskUserQuestion)

Ask the user which project(s) to update if not already clear:
- A single path (default: current directory)
- Multiple paths
- All projects in `projects/`

Projects without a `.claude/template.lock` are supported — the script auto-detects the language from `vcpkg.json` (cpp), `pyproject.toml` (python), `package.json` (typescript), or `Cargo.toml` (rust) and treats the current version as `none`.

**Step 2 — Run the plan for each project**

For each project path, run:
```
bash .claude/commands/update-project/script.sh "{path}" --plan
```

**Step 3 — Present the plan**

Show each project's plan in a clear, structured block:

```
── my-project (python) ──────────────────────────────
Version:  v1.0.0 → v1.2.0

  Modified (2):
    ~ .claude/rules/git.md          [diff shown inline]
    ~ .claude/commands/ci/SKILL.md  [diff shown inline]

  New files (1):
    + .claude/rules/testing.md

  Ignored (1) — pinned in .claude/template.ignore:
    - .claude/commands/test/SKILL.md

  Bespoke files — not in template (not touched):
    * .claude/commands/deploy/SKILL.md      ← consider integrating
    * .claude/rules/team-conventions.md     ← consider integrating
```

Ignored files are silently skipped during apply. Bespoke files are never modified or deleted. Flag both clearly. Bespoke files are candidates for integrating back into this repo.

**Pinning files with `template.ignore`**

Projects can opt individual files out of updates by creating `.claude/template.ignore`:

```
# Bespoke test setup — do not overwrite
.claude/commands/test/SKILL.md
.claude/commands/ci/SKILL.md

# Glob patterns work too
.claude/rules/type*
```

Lines starting with `#` are comments. Standard glob patterns are supported.

**Step 4 — Confirm**

- **Single project**: ask "Apply these updates? [yes/no]"
- **Multiple projects**: ask once — "Apply to all? [yes / no / ask per project]"
  - If "ask per project": loop through each, asking "Update {name}? [yes/no]"

**Step 5 — Apply confirmed projects**

For each confirmed project:
```
bash .claude/commands/update-project/script.sh "{path}"
```

Show the final summary line from each run. If any bespoke files were flagged, remind the user to review them for potential integration into this repo.
