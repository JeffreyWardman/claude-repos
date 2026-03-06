---
description: Create a git commit for staged changes with a well-crafted message. Use when the user says "commit", "save my work", or asks to checkpoint changes.
---

Create a git commit for the staged changes.

1. Run `git diff --staged` to see what's staged. If nothing is staged, run `git status` and ask what to stage.
2. Draft a concise commit message:
   - Imperative mood, present tense ("Add feature" not "Added feature")
   - Under 72 characters for the subject line
   - Focus on the "why" not the "what" if non-obvious
3. Show the message to the user and confirm before committing.
4. Run `git commit -m "{message}"`.
5. Do NOT push unless explicitly asked.
