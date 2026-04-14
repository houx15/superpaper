# Installing SuperPaper

## Claude Code (recommended)

In Claude Code, add the marketplace then install the plugin:

```
/plugin marketplace add houx15/superpaper
/plugin install superpaper@superpaper
```

## Codex

```bash
git clone https://github.com/houx15/superpaper.git ~/.codex/superpaper
mkdir -p ~/.agents/skills
ln -s ~/.codex/superpaper/skills ~/.agents/skills/superpaper
```

Restart Codex.

## OpenCode

Add to `opencode.json`:
```json
{
  "plugin": ["superpaper@git+https://github.com/houx15/superpaper.git"]
}
```

Restart OpenCode.

## Gemini CLI

```bash
gemini extensions install https://github.com/houx15/superpaper
```

## Verify

Ask your agent: "Tell me about your superpaper skills"
