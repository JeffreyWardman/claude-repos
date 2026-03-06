---
name: explain
description: Explain how a piece of code works. Use when the user asks to explain code, understand how something works, or wants a walkthrough of a file, function, or concept.
argument-hint: "[file, function, or concept]"
user-invocable: true
---

Explain: $ARGUMENTS

1. Find the relevant code — search by file path, function name, or grep for the concept.
2. Read the code and its immediate dependencies (imports, called functions, types used).
3. Explain in plain language:
   - **What it does** — the purpose, in one sentence.
   - **How it works** — walk through the logic step by step. Reference `file:line` for key points.
   - **Key design decisions** — why it's structured this way (if non-obvious).
   - **Dependencies** — what it relies on and what relies on it.
4. Keep the explanation concise. Skip obvious parts. Focus on the non-trivial logic.
5. If the code has bugs or smells, mention them briefly at the end — but don't fix them unless asked.
