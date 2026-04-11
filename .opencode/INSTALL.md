# Installing SuperPaper for OpenCode

## Installation

Add superpaper to the `plugin` array in your `opencode.json`:

```json
{
  "plugin": ["superpaper@git+https://github.com/houyuxin/superpaper.git"]
}
```

Restart OpenCode. The plugin auto-installs and registers all skills.

Verify by asking: "Tell me about your superpaper skills"

## Usage

Use OpenCode's native `skill` tool:

```
use skill tool to list skills
use skill tool to load superpaper/checkin
```

## Updating

SuperPaper updates automatically when you restart OpenCode.
