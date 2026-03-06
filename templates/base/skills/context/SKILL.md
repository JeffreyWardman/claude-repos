---
name: context
description: Build a mental model of the current project's tech stack, conventions, and structure. Use at the start of a session, when asked "what is this project?", "what's the tech stack?", or before starting unfamiliar work.
user-invocable: true
---

Build context for the current project.

1. Read `CLAUDE.md` at the project root — this is the primary source of conventions.
2. Read any additional `.claude/rules/*.md` files.
3. Read the relevant config file for the tech stack — whichever exists:
   - `pyproject.toml` (Python — language, dependencies, tool config)
   - `package.json` + `tsconfig.json` (TypeScript/JavaScript — runtime, deps, compiler settings)
   - `Cargo.toml` (Rust — edition, dependencies, features)
   - `CMakeLists.txt` + `vcpkg.json` (C++ — compiler, standards, deps)
4. List the top-level directory structure (one level deep).
5. Summarise in this structure — keep each section to 2–3 lines max:

   **Language & runtime** — language version, runtime, package manager.

   **Key dependencies** — frameworks, databases, testing libraries. Only list ones that shape how code is written.

   **Build & test** — the exact commands to build, test, lint. Reference the relevant `/commands` if available.

   **Conventions** — the most important rules from CLAUDE.md and rules files. Skip anything obvious.

   **Entry points** — main binary, server entrypoint, library root, or primary package.

6. If CLAUDE.md is missing, outdated, or lacks a conventions section, flag it.
