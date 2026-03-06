---
name: new-project
description: Scaffold a new Claude-ready project from templates. Use when the user wants to create a new project with Claude configuration.
argument-hint: "{project_name}"
user-invocable: true
---

The project name is taken from `$ARGUMENTS` (the text after `/new-project`). If `$ARGUMENTS` is empty, respond with: "Usage: /new-project {project_name}" and stop.

Follow these steps exactly.

**Step 1 — Ask the remaining questions** (one message, use AskUserQuestion):

1. **Language** — Python / C++ / Rust / TypeScript (note: Rust and TypeScript have no cookiecutter template yet — Claude config only)
2. Destination path (default: `projects/{name}` relative to this repo). Abort if folder already exists.

**Step 2 — Run**:

```
bash .claude/commands/new-project/script.sh "{name}" "{lang}" "{path}"
```

Show the full output. Confirm the project was created and where it lives.
