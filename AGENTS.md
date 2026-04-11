# SuperPaper — Dissertation Superpowers

## Contributing

Skills are NOT prose — they shape agent behavior. Every change must be evaluated by testing with an actual agent.

### Before submitting changes

1. Read the full spec: `docs/SPEC.md`
2. Test your skill change with at least one agent platform
3. Verify the skill triggers correctly
4. Check that the skill produces the expected outputs

### Zero dependencies

This plugin has zero runtime dependencies. No npm packages, no external services. Hooks are portable bash/cmd. Keep it that way.

### Skill format

Every skill uses YAML frontmatter + markdown body. The `description` field describes WHEN to use the skill, not HOW it works.

### Domain boundaries

SuperPaper is a project manager and writing assistant. It does NOT:
- Perform deep literature research (delegates to Gemini/GPT Deep Research)
- Write or run analysis code (delegates to coding agents)
- Pretend to search databases

It DOES:
- Generate ready-to-copy prompts for delegated work
- Process and organize results that come back
- Track progress across sessions
- Write and review prose
