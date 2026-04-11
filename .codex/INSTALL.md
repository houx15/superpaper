# Installing SuperPaper for Codex

## Installation

1. **Clone the repository:**
   ```bash
   git clone https://github.com/houyuxin/superpaper.git ~/.codex/superpaper
   ```

2. **Create the skills symlink:**
   ```bash
   mkdir -p ~/.agents/skills
   ln -s ~/.codex/superpaper/skills ~/.agents/skills/superpaper
   ```

   **Windows (PowerShell):**
   ```powershell
   New-Item -ItemType Directory -Force -Path "$env:USERPROFILE\.agents\skills"
   cmd /c mklink /J "$env:USERPROFILE\.agents\skills\superpaper" "$env:USERPROFILE\.codex\superpaper\skills"
   ```

3. **Restart Codex** to discover the skills.

## Verify

```bash
ls -la ~/.agents/skills/superpaper
```

## Updating

```bash
cd ~/.codex/superpaper && git pull
```

## Uninstalling

```bash
rm ~/.agents/skills/superpaper
rm -rf ~/.codex/superpaper
```
