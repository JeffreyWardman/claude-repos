---
description: Security constraints — no hardcoded secrets, parameterised queries, input validation at boundaries.
---

# Security

- Never hardcode API keys, passwords, tokens, or secrets — use environment variables.
- Validate all inputs at system boundaries: user input, API responses, file reads, CLI args.
- Trust internal code; do not add redundant validation for in-process calls.
- Never log sensitive data: passwords, tokens, PII, session IDs.
- Use parameterised queries — never interpolate user input into SQL strings.
- When calling subprocess/shell: use argument arrays, not string interpolation.
- Flag SQL injection, shell injection, and XSS risks immediately when spotted.
- `.env` and `.env.local` are in the deny list — never read or write them directly.
