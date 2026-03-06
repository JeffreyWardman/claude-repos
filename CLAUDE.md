# Claude Code Cookiecutter

Template repo for Claude Code project configurations. Projects live in `projects/` (gitignored).

## Structure
- `templates/base/` — files copied into every project
- `templates/{cpp,python,typescript,rust}/` — language-specific overlays merged on top
- `.claude/commands/` — `/new-project`, `/update-project`, `/validate-cookiecutter`

## Workflow
- Add or modify templates, commit, then `git tag vX.Y.Z`
- `/new-project` — bootstrap a new project from templates
- `/update-project` — sync an existing project to the latest template version
- `/validate-cookiecutter` — ensures cookiecutter repositories match the templates contained in this repository

## Versioning
Semantic git tags only (`v1.0.0`, `v1.1.0`, …). Tag after every meaningful template change.
