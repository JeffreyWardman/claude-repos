---
description: Build the C++ project (debug, release, or CI). Use when the user asks to build or compile, or after making code or CMake changes.
---

Build the C++ project using the Makefile.

## Usage
- `/build` — build debug (default)
- `/build release` — build release
- `/build cicd` — build CI/CD variant

## Instructions

Based on $ARGUMENTS (default: "debug"), run the appropriate Makefile target:

- "debug" or empty → `make build_debug`
- "release" → `make build_release`
- "cicd" → `make build_cicd`

Run the command and report the result. If the build fails, analyze the error output and suggest fixes. If a VCPKG dependency is missing, suggest adding it to `vcpkg.json`.
