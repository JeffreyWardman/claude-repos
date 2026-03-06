# Template Authoring Rules

- **Minimal**: Only include content that projects will actually use. No speculative additions.
- **Language-appropriate**: C++ content goes in `templates/cpp/`, not `templates/base/`.
- **Commands are prompts**: `.claude/commands/*.md` tells Claude what to do, not how it works internally.
- **Rules are constraints**: `rules/*.md` files state what Claude must/must not do. Keep them short and specific.
- **Agents have narrow scope**: Each agent has one well-defined job. Not a general helper.
- **Skills take arguments**: Use `$ARGUMENTS` when the skill acts on a specific target.
- **After any change**: Run the template-validator agent, then bump with `cz bump`.
- **settings.json is additive**: Language settings.json only contains additions to base — new permissions and hooks. Do not duplicate base config.
