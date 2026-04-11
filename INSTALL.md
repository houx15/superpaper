# Installing SuperPaper

## Claude Code (recommended)

```bash
/plugin install superpaper
```

## Codex

```bash
git clone https://github.com/houyuxin/superpaper.git ~/.codex/superpaper
mkdir -p ~/.agents/skills
ln -s ~/.codex/superpaper/skills ~/.agents/skills/superpaper
```

Restart Codex.

## OpenCode

Add to `opencode.json`:
```json
{
  "plugin": ["superpaper@git+https://github.com/houyuxin/superpaper.git"]
}
```

Restart OpenCode.

## Gemini CLI

```bash
gemini extensions install https://github.com/houyuxin/superpaper
```

## Verify

Ask your agent: "Tell me about your superpaper skills"
