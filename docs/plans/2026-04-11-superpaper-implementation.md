# SuperPaper Implementation Plan

> **For agentic workers:** REQUIRED SUB-SKILL: Use superpowers:subagent-driven-development (recommended) or superpowers:executing-plans to implement this plan task-by-task. Steps use checkbox (`- [ ]`) syntax for tracking.

**Goal:** Build a cross-platform agentic skills plugin that serves as project manager and writing assistant for dissertation writing.

**Architecture:** Documentation-driven plugin — skills are markdown files that shape agent behavior, not executable code. Cross-platform support via plugin metadata, hooks, and tool mapping references. Modeled after superpowers plugin infrastructure with dissertation-native skill design.

**Tech Stack:** Markdown (skills), Bash (hooks), JSON (plugin metadata), JavaScript (OpenCode plugin)

---

## File Structure

```
superpaper/
  # Root config
  package.json
  INSTALL.md
  README.md
  CLAUDE.md
  AGENTS.md
  GEMINI.md
  LICENSE

  # Platform metadata
  .claude-plugin/plugin.json
  .cursor-plugin/plugin.json
  .codex/INSTALL.md
  .opencode/INSTALL.md
  .opencode/plugins/superpaper.js
  gemini-extension.json

  # Hooks
  hooks/hooks.json
  hooks/hooks-cursor.json
  hooks/run-hook.cmd
  hooks/session-start

  # Skills (16 total)
  skills/using-superpaper/SKILL.md
  skills/using-superpaper/references/codex-tools.md
  skills/using-superpaper/references/copilot-tools.md
  skills/using-superpaper/references/gemini-tools.md
  skills/init/SKILL.md
  skills/checkin/SKILL.md
  skills/brainstorm/SKILL.md
  skills/setup-style/SKILL.md
  skills/plan/SKILL.md
  skills/outline/SKILL.md
  skills/research/SKILL.md
  skills/ingest/SKILL.md
  skills/data-explore/SKILL.md
  skills/analysis/SKILL.md
  skills/draft/SKILL.md
  skills/review/SKILL.md
  skills/memory-update/SKILL.md
  skills/lint/SKILL.md
  skills/export/SKILL.md

  # Commands
  commands/checkin.md
  commands/init.md
  commands/status.md

  # References
  references/codex-tools.md
  references/copilot-tools.md
  references/opencode-tools.md

  # Tests
  tests/claude-code/test-helpers.sh
  tests/claude-code/run-skill-tests.sh
  tests/claude-code/test-using-superpaper.sh
  tests/claude-code/test-init.sh
  tests/claude-code/test-checkin.sh
  tests/skill-triggering/
```

---

### Task 1: Root Config & Package Metadata

**Files:**
- Create: `package.json`
- Create: `LICENSE`

- [ ] **Step 1: Create package.json**

```json
{
  "name": "superpaper",
  "version": "0.1.0",
  "type": "module",
  "main": ".opencode/plugins/superpaper.js"
}
```

- [ ] **Step 2: Create LICENSE**

Use MIT license. Copy from `references/superpowers/LICENSE`, update copyright to current user/year.

- [ ] **Step 3: Commit**

```bash
git add package.json LICENSE
git commit -m "init: package.json and LICENSE"
```

---

### Task 2: Platform Metadata Files

**Files:**
- Create: `.claude-plugin/plugin.json`
- Create: `.cursor-plugin/plugin.json`
- Create: `gemini-extension.json`

- [ ] **Step 1: Create .claude-plugin/plugin.json**

```json
{
  "name": "superpaper",
  "description": "Dissertation superpowers: project management, research facilitation, writing assistance, and quality assurance for academic papers",
  "version": "0.1.0",
  "author": {
    "name": "houyuxin"
  },
  "homepage": "https://github.com/houyuxin/superpaper",
  "repository": "https://github.com/houyuxin/superpaper",
  "license": "MIT",
  "keywords": [
    "dissertation",
    "academic-writing",
    "research",
    "paper",
    "skills",
    "project-management"
  ]
}
```

- [ ] **Step 2: Create .cursor-plugin/plugin.json**

```json
{
  "name": "superpaper",
  "description": "Dissertation superpowers: project management, research facilitation, writing assistance, and quality assurance for academic papers",
  "version": "0.1.0",
  "author": {
    "name": "houyuxin"
  },
  "homepage": "https://github.com/houyuxin/superpaper",
  "repository": "https://github.com/houyuxin/superpaper",
  "license": "MIT",
  "keywords": [
    "dissertation",
    "academic-writing",
    "research",
    "paper",
    "skills",
    "project-management"
  ]
}
```

- [ ] **Step 3: Create gemini-extension.json**

```json
{
  "name": "superpaper",
  "description": "Dissertation superpowers: project management, research facilitation, writing assistance, and quality assurance for academic papers",
  "version": "0.1.0",
  "contextFileName": "GEMINI.md"
}
```

- [ ] **Step 4: Commit**

```bash
git add .claude-plugin/ .cursor-plugin/ gemini-extension.json
git commit -m "init: platform metadata for Claude Code, Cursor, Gemini"
```

---

### Task 3: Hooks — Session Start Bootstrap

**Files:**
- Create: `hooks/hooks.json`
- Create: `hooks/hooks-cursor.json`
- Create: `hooks/run-hook.cmd`
- Create: `hooks/session-start`

- [ ] **Step 1: Create hooks/hooks.json**

```json
{
  "hooks": {
    "SessionStart": [
      {
        "matcher": "startup|clear|compact",
        "hooks": [
          {
            "type": "command",
            "command": "\"${CLAUDE_PLUGIN_ROOT}/hooks/run-hook.cmd\" session-start",
            "async": false
          }
        ]
      }
    ]
  }
}
```

- [ ] **Step 2: Create hooks/hooks-cursor.json**

```json
{
  "version": 1,
  "hooks": {
    "sessionStart": [
      {
        "command": "./hooks/session-start"
      }
    ]
  }
}
```

- [ ] **Step 3: Create hooks/run-hook.cmd**

Polyglot Windows/Unix wrapper. Copy from superpowers — this is platform infrastructure, identical logic:

```batch
: << 'CMDBLOCK'
@echo off
REM Cross-platform polyglot wrapper for hook scripts.
REM On Windows: cmd.exe runs the batch portion, which finds and calls bash.
REM On Unix: the shell interprets this as a script (: is a no-op in bash).

if "%~1"=="" (
    echo run-hook.cmd: missing script name >&2
    exit /b 1
)

set "HOOK_DIR=%~dp0"

REM Try Git for Windows bash in standard locations
if exist "C:\Program Files\Git\bin\bash.exe" (
    "C:\Program Files\Git\bin\bash.exe" "%HOOK_DIR%%~1" %2 %3 %4 %5 %6 %7 %8 %9
    exit /b %ERRORLEVEL%
)
if exist "C:\Program Files (x86)\Git\bin\bash.exe" (
    "C:\Program Files (x86)\Git\bin\bash.exe" "%HOOK_DIR%%~1" %2 %3 %4 %5 %6 %7 %8 %9
    exit /b %ERRORLEVEL%
)

REM Try bash on PATH
where bash >nul 2>nul
if %ERRORLEVEL% equ 0 (
    bash "%HOOK_DIR%%~1" %2 %3 %4 %5 %6 %7 %8 %9
    exit /b %ERRORLEVEL%
)

REM No bash found - exit silently
exit /b 0
CMDBLOCK

# Unix: run the named script directly
SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
SCRIPT_NAME="$1"
shift
exec bash "${SCRIPT_DIR}/${SCRIPT_NAME}" "$@"
```

- [ ] **Step 4: Create hooks/session-start**

```bash
#!/usr/bin/env bash
# SessionStart hook for superpaper plugin

set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
PLUGIN_ROOT="$(cd "${SCRIPT_DIR}/.." && pwd)"

# Read using-superpaper content
using_superpaper_content=$(cat "${PLUGIN_ROOT}/skills/using-superpaper/SKILL.md" 2>&1 || echo "Error reading using-superpaper skill")

# Escape string for JSON embedding
escape_for_json() {
    local s="$1"
    s="${s//\\/\\\\}"
    s="${s//\"/\\\"}"
    s="${s//$'\n'/\\n}"
    s="${s//$'\r'/\\r}"
    s="${s//$'\t'/\\t}"
    printf '%s' "$s"
}

using_superpaper_escaped=$(escape_for_json "$using_superpaper_content")
session_context="<EXTREMELY_IMPORTANT>\nYou have superpaper skills.\n\n**Below is the full content of your 'superpaper:using-superpaper' skill - your introduction to using dissertation skills. For all other skills, use the 'Skill' tool:**\n\n${using_superpaper_escaped}\n</EXTREMELY_IMPORTANT>"

# Output context injection — platform-specific JSON format
if [ -n "${CURSOR_PLUGIN_ROOT:-}" ]; then
  printf '{\n  "additional_context": "%s"\n}\n' "$session_context"
elif [ -n "${CLAUDE_PLUGIN_ROOT:-}" ] && [ -z "${COPILOT_CLI:-}" ]; then
  printf '{\n  "hookSpecificOutput": {\n    "hookEventName": "SessionStart",\n    "additionalContext": "%s"\n  }\n}\n' "$session_context"
else
  printf '{\n  "additionalContext": "%s"\n}\n' "$session_context"
fi

exit 0
```

- [ ] **Step 5: Make session-start executable**

```bash
chmod +x hooks/session-start
```

- [ ] **Step 6: Commit**

```bash
git add hooks/
git commit -m "init: session-start hooks for Claude Code, Cursor, Copilot"
```

---

### Task 4: OpenCode Plugin

**Files:**
- Create: `.opencode/plugins/superpaper.js`
- Create: `.opencode/INSTALL.md`

- [ ] **Step 1: Create .opencode/plugins/superpaper.js**

```javascript
/**
 * SuperPaper plugin for OpenCode.ai
 *
 * Injects superpaper bootstrap context via system prompt transform.
 * Auto-registers skills directory via config hook.
 */

import path from 'path';
import fs from 'fs';
import { fileURLToPath } from 'url';

const __dirname = path.dirname(fileURLToPath(import.meta.url));

const extractAndStripFrontmatter = (content) => {
  const match = content.match(/^---\n([\s\S]*?)\n---\n([\s\S]*)$/);
  if (!match) return { frontmatter: {}, content };

  const frontmatterStr = match[1];
  const body = match[2];
  const frontmatter = {};

  for (const line of frontmatterStr.split('\n')) {
    const colonIdx = line.indexOf(':');
    if (colonIdx > 0) {
      const key = line.slice(0, colonIdx).trim();
      const value = line.slice(colonIdx + 1).trim().replace(/^["']|["']$/g, '');
      frontmatter[key] = value;
    }
  }

  return { frontmatter, content: body };
};

export const SuperpaperPlugin = async ({ client, directory }) => {
  const superpaperSkillsDir = path.resolve(__dirname, '../../skills');

  const getBootstrapContent = () => {
    const skillPath = path.join(superpaperSkillsDir, 'using-superpaper', 'SKILL.md');
    if (!fs.existsSync(skillPath)) return null;

    const fullContent = fs.readFileSync(skillPath, 'utf8');
    const { content } = extractAndStripFrontmatter(fullContent);

    const toolMapping = `**Tool Mapping for OpenCode:**
When skills reference tools you don't have, substitute OpenCode equivalents:
- \`TodoWrite\` → \`todowrite\`
- \`Task\` tool with subagents → Use OpenCode's subagent system (@mention)
- \`Skill\` tool → OpenCode's native \`skill\` tool
- \`Read\`, \`Write\`, \`Edit\`, \`Bash\` → Your native tools

Use OpenCode's native \`skill\` tool to list and load skills.`;

    return `<EXTREMELY_IMPORTANT>
You have superpaper skills.

**IMPORTANT: The using-superpaper skill content is included below. It is ALREADY LOADED - you are currently following it. Do NOT use the skill tool to load "using-superpaper" again.**

${content}

${toolMapping}
</EXTREMELY_IMPORTANT>`;
  };

  return {
    config: async (config) => {
      config.skills = config.skills || {};
      config.skills.paths = config.skills.paths || [];
      if (!config.skills.paths.includes(superpaperSkillsDir)) {
        config.skills.paths.push(superpaperSkillsDir);
      }
    },

    'experimental.chat.messages.transform': async (_input, output) => {
      const bootstrap = getBootstrapContent();
      if (!bootstrap || !output.messages.length) return;
      const firstUser = output.messages.find(m => m.info.role === 'user');
      if (!firstUser || !firstUser.parts.length) return;
      if (firstUser.parts.some(p => p.type === 'text' && p.text.includes('EXTREMELY_IMPORTANT'))) return;
      const ref = firstUser.parts[0];
      firstUser.parts.unshift({ ...ref, type: 'text', text: bootstrap });
    }
  };
};
```

- [ ] **Step 2: Create .opencode/INSTALL.md**

```markdown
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
```

- [ ] **Step 3: Commit**

```bash
git add .opencode/
git commit -m "init: OpenCode plugin and install instructions"
```

---

### Task 5: Codex Install & Tool Mapping References

**Files:**
- Create: `.codex/INSTALL.md`
- Create: `references/codex-tools.md`
- Create: `references/copilot-tools.md`
- Create: `references/opencode-tools.md`
- Create: `skills/using-superpaper/references/codex-tools.md`
- Create: `skills/using-superpaper/references/copilot-tools.md`
- Create: `skills/using-superpaper/references/gemini-tools.md`

- [ ] **Step 1: Create .codex/INSTALL.md**

```markdown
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
```

- [ ] **Step 2: Create tool mapping references**

Create `skills/using-superpaper/references/codex-tools.md` — adapt from superpowers' codex-tools.md, replacing superpowers-specific references with superpaper equivalents. Keep the same table structure and subagent dispatch patterns.

Create `skills/using-superpaper/references/copilot-tools.md` — adapt from superpowers' copilot-tools.md. Same tool mapping table, updated plugin name.

Create `skills/using-superpaper/references/gemini-tools.md` — minimal file:

```markdown
# Gemini CLI Tool Mapping

Skills use Claude Code tool names. Gemini CLI equivalents are loaded automatically via GEMINI.md.

| Skill references | Gemini CLI equivalent |
|-----------------|---------------------|
| `Skill` tool | `activate_skill` tool |
| `Read`, `Write`, `Edit`, `Bash` | Your native tools |
| `Task` (dispatch subagent) | Use Gemini's agent capabilities |
| `TodoWrite` | Track tasks in conversation |
```

- [ ] **Step 3: Create root-level references (symlinks or copies)**

```bash
cp skills/using-superpaper/references/codex-tools.md references/codex-tools.md
cp skills/using-superpaper/references/copilot-tools.md references/copilot-tools.md
```

Create `references/opencode-tools.md`:

```markdown
# OpenCode Tool Mapping

| Skill references | OpenCode equivalent |
|-----------------|-------------------|
| `Skill` tool | OpenCode's native `skill` tool |
| `TodoWrite` | `todowrite` |
| `Task` (subagents) | `@mention` syntax |
| `Read`, `Write`, `Edit`, `Bash` | Your native tools |
```

- [ ] **Step 4: Commit**

```bash
git add .codex/ references/ skills/using-superpaper/references/
git commit -m "init: Codex install, tool mapping references for all platforms"
```

---

### Task 6: Root Instruction Files (CLAUDE.md, AGENTS.md, GEMINI.md, INSTALL.md)

**Files:**
- Create: `CLAUDE.md`
- Create: `AGENTS.md`
- Create: `GEMINI.md`
- Create: `INSTALL.md`
- Create: `README.md`

- [ ] **Step 1: Create AGENTS.md**

```markdown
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
```

- [ ] **Step 2: Create CLAUDE.md**

```markdown
@AGENTS.md
```

- [ ] **Step 3: Create GEMINI.md**

```markdown
@AGENTS.md

## Gemini-specific

When superpaper skills reference Claude Code tools, use your native equivalents. See `skills/using-superpaper/references/gemini-tools.md` for the mapping.
```

- [ ] **Step 4: Create INSTALL.md**

```markdown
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
```

- [ ] **Step 5: Create README.md**

Human-readable overview with: what SuperPaper is, the four roles (Project Manager, Research Facilitator, Writing Assistant, Quality Assurance), installation instructions, skill list, and link to docs/SPEC.md.

- [ ] **Step 6: Commit**

```bash
git add CLAUDE.md AGENTS.md GEMINI.md INSTALL.md README.md
git commit -m "init: root instruction files and README"
```

---

### Task 7: Bootstrap Skill — using-superpaper

**Files:**
- Create: `skills/using-superpaper/SKILL.md`

This is the most critical skill — injected at every session start. It tells the agent what skills exist and when to use each one.

- [ ] **Step 1: Write the skill triggering test**

Create `tests/claude-code/test-using-superpaper.sh`:

```bash
#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
source "$SCRIPT_DIR/test-helpers.sh"

echo "=== Test: using-superpaper skill ==="

# Verify skill file exists and has correct frontmatter
output=$(cat "../../skills/using-superpaper/SKILL.md")

assert_contains "$output" "name: using-superpaper" "Has correct skill name"
assert_contains "$output" "description:" "Has description field"
assert_contains "$output" "superpaper-checkin" "References checkin skill"
assert_contains "$output" "superpaper-draft" "References draft skill"
assert_contains "$output" "superpaper-research" "References research skill"
assert_contains "$output" "superpaper-ingest" "References ingest skill"
assert_contains "$output" "Project Manager" "Has Project Manager role"
assert_contains "$output" "Research Facilitator" "Has Research Facilitator role"
assert_contains "$output" "Writing Assistant" "Has Writing Assistant role"
assert_contains "$output" "Quality Assurance" "Has Quality Assurance role"

echo "=== All tests passed ==="
```

- [ ] **Step 2: Create test helpers**

Create `tests/claude-code/test-helpers.sh`:

```bash
#!/usr/bin/env bash
# Test helpers for superpaper skill tests

assert_contains() {
    local output="$1" pattern="$2" name="$3"
    if echo "$output" | grep -q "$pattern"; then
        echo "  PASS: $name"
    else
        echo "  FAIL: $name — expected to find '$pattern'"
        exit 1
    fi
}

assert_not_contains() {
    local output="$1" pattern="$2" name="$3"
    if echo "$output" | grep -q "$pattern"; then
        echo "  FAIL: $name — expected NOT to find '$pattern'"
        exit 1
    else
        echo "  PASS: $name"
    fi
}

assert_count() {
    local output="$1" pattern="$2" expected="$3" name="$4"
    local actual
    actual=$(echo "$output" | grep -c "$pattern" || true)
    if [ "$actual" -eq "$expected" ]; then
        echo "  PASS: $name (count: $actual)"
    else
        echo "  FAIL: $name — expected $expected occurrences of '$pattern', got $actual"
        exit 1
    fi
}

run_claude() {
    local prompt="$1"
    local timeout="${2:-300}"
    timeout "$timeout" claude -p "$prompt" 2>/dev/null || true
}

create_test_project() {
    local dir
    dir=$(mktemp -d)
    cd "$dir"
    git init
    echo "# Test Project" > README.md
    git add . && git commit -m "init"
    echo "$dir"
}
```

- [ ] **Step 3: Create test runner**

Create `tests/claude-code/run-skill-tests.sh`:

```bash
#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
VERBOSE=false
TEST_FILTER=""

while [[ $# -gt 0 ]]; do
    case $1 in
        --verbose) VERBOSE=true; shift ;;
        --test) TEST_FILTER="$2"; shift 2 ;;
        *) echo "Unknown option: $1"; exit 1 ;;
    esac
done

passed=0
failed=0

for test_file in "$SCRIPT_DIR"/test-*.sh; do
    test_name=$(basename "$test_file")
    if [ -n "$TEST_FILTER" ] && [ "$test_name" != "$TEST_FILTER" ]; then
        continue
    fi
    echo "Running: $test_name"
    if bash "$test_file"; then
        ((passed++))
    else
        ((failed++))
        echo "FAILED: $test_name"
    fi
done

echo ""
echo "Results: $passed passed, $failed failed"
[ "$failed" -eq 0 ] || exit 1
```

- [ ] **Step 4: Run test to verify it fails**

```bash
cd tests/claude-code && bash run-skill-tests.sh
```

Expected: FAIL — skill file doesn't exist yet.

- [ ] **Step 5: Write skills/using-superpaper/SKILL.md**

```markdown
---
name: using-superpaper
description: Use when starting any conversation in a dissertation project — establishes available skills and when to use them
---

<SUBAGENT-STOP>
If you were dispatched as a subagent to execute a specific task, skip this skill.
</SUBAGENT-STOP>

<EXTREMELY-IMPORTANT>
If you think there is even a 1% chance a superpaper skill might apply to what you are doing, you ABSOLUTELY MUST invoke the skill.

IF A SKILL APPLIES TO YOUR TASK, YOU DO NOT HAVE A CHOICE. YOU MUST USE IT.
</EXTREMELY-IMPORTANT>

## Instruction Priority

1. **User's explicit instructions** (CLAUDE.md, AGENTS.md, direct requests) — highest priority
2. **SuperPaper skills** — override default system behavior where they conflict
3. **Default system prompt** — lowest priority

## How to Access Skills

**In Claude Code:** Use the `Skill` tool.
**In Copilot CLI:** Use the `skill` tool.
**In Gemini CLI:** Use the `activate_skill` tool.
**In other environments:** Check your platform's documentation.

## Platform Adaptation

Skills use Claude Code tool names. Non-CC platforms: see `references/copilot-tools.md` (Copilot CLI), `references/codex-tools.md` (Codex), `references/gemini-tools.md` (Gemini CLI) for tool equivalents.

# Using SuperPaper Skills

## The Rule

**Invoke relevant skills BEFORE any response or action.** Even a 1% chance a skill might apply means you should invoke it.

## Skills by Role

### Project Manager
| Skill | Trigger |
|-------|---------|
| `superpaper-init` | Starting a new dissertation project or adopting an existing repo |
| `superpaper-checkin` | Every session start in a dissertation project |
| `superpaper-plan` | Creating or updating project timeline and milestones |
| `superpaper-ingest` | New materials (papers, notes, data, results) to process |
| `superpaper-memory-update` | End of session — persist what happened |

### Research Facilitator
| Skill | Trigger |
|-------|---------|
| `superpaper-brainstorm` | Exploring research topics, directions, or pivots |
| `superpaper-research` | Literature gaps identified, need search strategy |
| `superpaper-data-explore` | New dataset, need exploratory analysis spec |
| `superpaper-analysis` | Formal analysis needed, need spec for coding agent |

### Writing Assistant
| Skill | Trigger |
|-------|---------|
| `superpaper-setup-style` | Sample papers/chapters provided, extracting writing style |
| `superpaper-outline` | Planning a chapter's argument and evidence structure |
| `superpaper-draft` | Writing or updating chapter sections |
| `superpaper-review` | Checking draft for logic, citations, consistency, style |

### Quality Assurance
| Skill | Trigger |
|-------|---------|
| `superpaper-lint` | Auditing manuscript for TODOs, contradictions, gaps |
| `superpaper-export` | Combining chapters into submission document |

## Common Workflows

**Starting a session:** checkin → (whatever the session suggests)
**Adding a paper:** ingest → update relevant chapter resources
**Writing a chapter:** outline → draft → review → (repeat draft ↔ review)
**Ending a session:** memory-update

## Role Boundaries

SuperPaper is a project manager and writing assistant. It does NOT:
- Perform deep literature research — generates prompts for Gemini/GPT Deep Research
- Write or run analysis code — generates specs for coding agents
- Fabricate citations, data, or results

It DOES generate ready-to-copy prompts for delegated work, with full context.
```

- [ ] **Step 6: Run test to verify it passes**

```bash
cd tests/claude-code && bash run-skill-tests.sh
```

Expected: PASS

- [ ] **Step 7: Make test runner executable**

```bash
chmod +x tests/claude-code/run-skill-tests.sh tests/claude-code/test-using-superpaper.sh
```

- [ ] **Step 8: Commit**

```bash
git add skills/using-superpaper/ tests/
git commit -m "feat: using-superpaper bootstrap skill with tests"
```

---

### Task 8: Project Manager Skills — init

**Files:**
- Create: `skills/init/SKILL.md`

- [ ] **Step 1: Write test**

Create `tests/claude-code/test-init.sh`:

```bash
#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
source "$SCRIPT_DIR/test-helpers.sh"

echo "=== Test: init skill ==="

output=$(cat "../../skills/init/SKILL.md")

assert_contains "$output" "name: superpaper-init" "Has correct skill name"
assert_contains "$output" "init new" "Supports new project mode"
assert_contains "$output" "init adopt" "Supports adopt mode"
assert_contains "$output" "meta/memory.md" "Creates memory file"
assert_contains "$output" "meta/progress.md" "Creates progress file"
assert_contains "$output" "writings/" "Creates writings directory"
assert_contains "$output" "references/literature/" "Creates literature directory"
assert_contains "$output" "GB/T 7714" "Includes GB/T 7714 citation style"
assert_contains "$output" "CLAUDE.md" "Generates CLAUDE.md"
assert_contains "$output" "git init" "Initializes git"

echo "=== All tests passed ==="
```

- [ ] **Step 2: Run test — verify fail**

```bash
cd tests/claude-code && bash test-init.sh
```

- [ ] **Step 3: Write skills/init/SKILL.md**

The init skill must contain:
- YAML frontmatter with `name: superpaper-init`
- Two modes: `init new` (interactive scaffold) and `init adopt` (overlay on existing repo)
- `init new` procedure: ask language → title → citation style → chapter structure → scaffold → generate CLAUDE.md/AGENTS.md/GEMINI.md → git init + commit → suggest next steps
- `init adopt` procedure: ask language → scan repo → propose mapping → confirm → create meta layer → generate instruction files → commit
- Full project structure template (meta/, writings/, references/)
- Generated CLAUDE.md template with all four role sections, context loading order, writing principles (including "follow style from samples"), and boundaries
- Default settings: zh, GB/T 7714
- The adopt mode principle: never move or delete without confirmation
- .gitignore template (gitignore PDFs, data, assets but track markdown)

- [ ] **Step 4: Run test — verify pass**

```bash
cd tests/claude-code && bash test-init.sh
```

- [ ] **Step 5: Commit**

```bash
git add skills/init/ tests/claude-code/test-init.sh
git commit -m "feat: init skill — new project and adopt modes"
```

---

### Task 9: Project Manager Skills — checkin

**Files:**
- Create: `skills/checkin/SKILL.md`

- [ ] **Step 1: Write test**

Create `tests/claude-code/test-checkin.sh` — assert frontmatter, references to memory.md, progress.md, status.md reading, task suggestion output.

- [ ] **Step 2: Run test — verify fail**

- [ ] **Step 3: Write skills/checkin/SKILL.md**

The checkin skill must contain:
- Read `meta/memory.md` — what happened last session
- Read `meta/progress.md` — overall chapter states
- Scan `writings/*/status.md` — chapter-level details
- Check `meta/tasks/` — pending suggestions
- Output: status briefing + "here's what I suggest working on today"
- If no memory.md exists, suggest running `init` first
- Format: concise briefing, not verbose dump

- [ ] **Step 4: Run test — verify pass**

- [ ] **Step 5: Commit**

```bash
git add skills/checkin/ tests/claude-code/test-checkin.sh
git commit -m "feat: checkin skill — session context restoration"
```

---

### Task 10: Project Manager Skills — plan, ingest, memory-update

**Files:**
- Create: `skills/plan/SKILL.md`
- Create: `skills/ingest/SKILL.md`
- Create: `skills/memory-update/SKILL.md`

- [ ] **Step 1: Write tests for all three**

One test file per skill. Each verifies frontmatter, key procedure steps, expected inputs/outputs.

- [ ] **Step 2: Run tests — verify fail**

- [ ] **Step 3: Write skills/plan/SKILL.md**

Plan skill:
- Input: milestones, deadlines, chapter count
- Can work backward from submission deadline
- Output: `meta/plan.md` with phases, weekly goals, buffer time
- Should ask about university submission deadlines, defense dates

- [ ] **Step 4: Write skills/ingest/SKILL.md**

Ingest skill:
- Handles: markdown notes, Zotero CSL-JSON/BetterBibTeX export, copied text, result figures
- For literature: create `references/literature/<citekey>/` with notes.md, summary.md, citations.md
- For results: create `references/results/<key>/` with spec.md, summary.md, copy figures
- Updates relevant `writings/<ch>/resources.md`
- Detects input type automatically

- [ ] **Step 5: Write skills/memory-update/SKILL.md**

Memory-update skill:
- Captures: what was done, decisions made, open questions, next steps
- Updates: `meta/memory.md` (append to Recent Decisions, update Current Focus, set Next Session)
- Updates: relevant `writings/<ch>/status.md` files
- Should be invoked at end of every session
- Concise — don't dump entire session, extract key decisions and state changes

- [ ] **Step 6: Run tests — verify pass**

- [ ] **Step 7: Commit**

```bash
git add skills/plan/ skills/ingest/ skills/memory-update/ tests/claude-code/test-plan.sh tests/claude-code/test-ingest.sh tests/claude-code/test-memory-update.sh
git commit -m "feat: plan, ingest, memory-update skills — project manager complete"
```

---

### Task 11: Research Facilitator Skills — brainstorm, research

**Files:**
- Create: `skills/brainstorm/SKILL.md`
- Create: `skills/research/SKILL.md`

- [ ] **Step 1: Write tests**

- [ ] **Step 2: Run tests — verify fail**

- [ ] **Step 3: Write skills/brainstorm/SKILL.md**

Brainstorm skill:
- Conversational exploration of research directions
- Ask about: interests, field gaps, data availability, feasibility
- Output: research directions with assessment
- Can produce prompts for Deep Research agents
- Different from superpowers brainstorming — this is about research topics, not software features

- [ ] **Step 4: Write skills/research/SKILL.md**

Research skill:
- Input: topic/gap description, existing references
- Two output paths:
  - **Path A: Delegated** — ready-to-copy prompt for Gemini/GPT Deep Research asking for authors, journals, abstracts, citation counts, relevance explanations, citekey suggestions
  - **Path B: Manual** — search keywords (Chinese + English), database suggestions, author names, journal recommendations, Boolean search combinations
- Both paths end at: "when you have results, run `ingest`"
- Does NOT attempt to search itself

- [ ] **Step 5: Run tests — verify pass**

- [ ] **Step 6: Commit**

```bash
git add skills/brainstorm/ skills/research/ tests/claude-code/test-brainstorm.sh tests/claude-code/test-research.sh
git commit -m "feat: brainstorm, research skills — research facilitator"
```

---

### Task 12: Research Facilitator Skills — data-explore, analysis

**Files:**
- Create: `skills/data-explore/SKILL.md`
- Create: `skills/analysis/SKILL.md`

- [ ] **Step 1: Write tests**

- [ ] **Step 2: Run tests — verify fail**

- [ ] **Step 3: Write skills/data-explore/SKILL.md**

Data-explore skill:
- Does NOT run code itself
- Output: analysis spec with questions, suggested methods, expected outputs
- Generates ready-to-copy prompt for coding agent with: project path, task, input data, expected output paths
- After results: "drop figures in `references/results/<key>/` and run `ingest`"

- [ ] **Step 4: Write skills/analysis/SKILL.md**

Analysis skill:
- Same delegation pattern as data-explore but for confirmatory analysis
- Output: analysis plan with robustness checks, variable specifications, model choices
- Generates prompt for coding agent
- Tracks which analyses map to which chapter sections
- Emphasizes reproducibility — spec.md captures exactly what was asked

- [ ] **Step 5: Run tests — verify pass**

- [ ] **Step 6: Commit**

```bash
git add skills/data-explore/ skills/analysis/ tests/claude-code/test-data-explore.sh tests/claude-code/test-analysis.sh
git commit -m "feat: data-explore, analysis skills — research facilitator complete"
```

---

### Task 13: Writing Assistant Skills — setup-style, outline

**Files:**
- Create: `skills/setup-style/SKILL.md`
- Create: `skills/outline/SKILL.md`

- [ ] **Step 1: Write tests**

- [ ] **Step 2: Run tests — verify fail**

- [ ] **Step 3: Write skills/setup-style/SKILL.md**

Setup-style skill:
- Input: 2-3 sample papers, chapters, or paragraphs the user likes
- Analyze: tone, sentence structure, paragraph patterns, vocabulary, formality level, argumentation style
- Output: `meta/style/style-guide.md`
- The style guide is used by `draft` and `review` skills
- Should capture both Chinese and English style characteristics if bilingual

- [ ] **Step 4: Write skills/outline/SKILL.md**

Outline skill:
- Input: chapter topic, available references from resources.md
- Output: `writings/<ch>/outline.md` with:
  - Main argument / thesis for this chapter
  - Section-by-section breakdown
  - For each section: claim → evidence → source citekey → [TODO] for missing pieces
  - Logic chain connecting sections
- Should read existing references/literature summaries to ground the outline in available evidence

- [ ] **Step 5: Run tests — verify pass**

- [ ] **Step 6: Commit**

```bash
git add skills/setup-style/ skills/outline/ tests/claude-code/test-setup-style.sh tests/claude-code/test-outline.sh
git commit -m "feat: setup-style, outline skills — writing assistant"
```

---

### Task 14: Writing Assistant Skills — draft, review

**Files:**
- Create: `skills/draft/SKILL.md`
- Create: `skills/review/SKILL.md`

- [ ] **Step 1: Write tests**

- [ ] **Step 2: Run tests — verify fail**

- [ ] **Step 3: Write skills/draft/SKILL.md**

Draft skill:
- Input: outline.md + resources.md + style guide + results summaries
- Output: updated `writings/<ch>/draft.md`
- Markers: `[TODO]` for missing content, `[CITE]` for needed citations, `[DATA]` for needed data references
- Respects human edits — reads existing draft.md first, never overwrites without asking
- Follows `meta/style/style-guide.md`
- Can work on a single section or full chapter
- Structurally complete — missing sections get placeholder headers

- [ ] **Step 4: Write skills/review/SKILL.md**

Review skill:
- Input: draft.md
- Checks:
  - Logic flow: does the argument hold section to section?
  - Citation check: are claims supported? Any unfilled `[CITE]`?
  - Cross-chapter consistency: does this contradict other chapters?
  - Style match: does it follow the style guide?
  - Completeness: any `[TODO]` or `[DATA]` remaining?
- Output: review notes in `writings/<ch>/reviews/YYYY-MM-DD-review.md`
- Severity levels for issues
- Suggests specific revisions, not vague feedback

- [ ] **Step 5: Run tests — verify pass**

- [ ] **Step 6: Commit**

```bash
git add skills/draft/ skills/review/ tests/claude-code/test-draft.sh tests/claude-code/test-review.sh
git commit -m "feat: draft, review skills — writing assistant complete"
```

---

### Task 15: Quality Assurance Skills — lint, export

**Files:**
- Create: `skills/lint/SKILL.md`
- Create: `skills/export/SKILL.md`

- [ ] **Step 1: Write tests**

- [ ] **Step 2: Run tests — verify fail**

- [ ] **Step 3: Write skills/lint/SKILL.md**

Lint skill:
- Scans all `writings/` for:
  - Unfilled markers: `[TODO]`, `[CITE]`, `[DATA]`
  - Cross-chapter contradictions
  - Stale references (citekeys in resources.md not in references/literature/)
  - Orphaned citations (cited but not in any chapter's resources.md)
  - Style drift from style guide
- Output: audit report with file locations and severity
- Can be run periodically or on-demand

- [ ] **Step 4: Write skills/export/SKILL.md**

Export skill:
- Merge all draft.md (or git-tagged final versions) in chapter order
- Format citations according to configured style (GB/T 7714, APA, etc.)
- Handle front matter (title page, abstract, table of contents)
- Output options: single markdown file, or generate prompt for LaTeX/Word conversion
- Should respect university formatting requirements if specified in project settings

- [ ] **Step 5: Run tests — verify pass**

- [ ] **Step 6: Commit**

```bash
git add skills/lint/ skills/export/ tests/claude-code/test-lint.sh tests/claude-code/test-export.sh
git commit -m "feat: lint, export skills — quality assurance complete"
```

---

### Task 16: Commands — Slash Commands

**Files:**
- Create: `commands/checkin.md`
- Create: `commands/init.md`
- Create: `commands/status.md`

- [ ] **Step 1: Create commands/checkin.md**

```markdown
---
description: "Start a dissertation session — restore context and get task suggestions"
---

Use the superpaper-checkin skill to start this session.
```

- [ ] **Step 2: Create commands/init.md**

```markdown
---
description: "Initialize a new dissertation project or adopt an existing repo"
---

Use the superpaper-init skill to set up this project.
```

- [ ] **Step 3: Create commands/status.md**

```markdown
---
description: "Show current dissertation project status"
---

Read and summarize:
1. meta/memory.md — recent decisions and current focus
2. meta/progress.md — chapter completion states
3. Scan writings/*/status.md — per-chapter details

Present a concise status report.
```

- [ ] **Step 4: Commit**

```bash
git add commands/
git commit -m "feat: slash commands — checkin, init, status"
```

---

### Task 17: Update .gitignore & Final Cleanup

**Files:**
- Modify: `.gitignore`

- [ ] **Step 1: Update .gitignore for plugin repo**

Ensure the plugin repo's .gitignore covers:
- node_modules/
- .DS_Store
- *.log
- No platform-specific files to ignore (everything should be tracked)

- [ ] **Step 2: Remove workspace init files that don't belong**

The `/init-workspace` command created files for a generic project. Remove or update:
- `.mcp.json` — keep if useful, remove if not needed for the plugin
- `.claude/settings.json` — keep for local dev

- [ ] **Step 3: Final commit**

```bash
git add -A
git commit -m "chore: final cleanup — .gitignore, remove scaffolding artifacts"
```

---

### Task 18: Integration Test — Full Workflow

**Files:**
- Create: `tests/claude-code/test-full-workflow.sh`

- [ ] **Step 1: Write integration test**

Create a test that:
1. Creates a temp directory
2. Runs `claude -p "Use superpaper-init to create a new dissertation project. Title: Test Dissertation. Language: en. Citation style: APA. Chapters: Introduction, Literature Review, Methods."` with a timeout
3. Verifies the project structure was created (meta/, writings/, references/)
4. Verifies CLAUDE.md was generated with correct settings
5. Verifies git was initialized

This is a slow test (requires Claude CLI) — mark as integration.

- [ ] **Step 2: Commit**

```bash
git add tests/
git commit -m "test: integration test for full init workflow"
```

---

## Self-Review

**Spec coverage check:**
- ✅ All 16 skills defined (Tasks 7-15)
- ✅ Cross-platform metadata (Tasks 2-4)
- ✅ Hooks (Task 3)
- ✅ Tool mappings (Task 5)
- ✅ Session continuity via memory system (checkin + memory-update)
- ✅ Delegation patterns (research, data-explore, analysis skills)
- ✅ Two init modes (new + adopt)
- ✅ Commands (Task 16)
- ✅ Tests (throughout + Task 18)
- ✅ Role-based grouping (Project Manager, Research Facilitator, Writing Assistant, QA)
- ✅ Generated CLAUDE.md template in init skill
- ✅ Style from samples principle in draft/review/setup-style

**Placeholder scan:** No TBDs or TODOs. Task 3 step 3 and Task 5 step 2 describe copying/adapting from superpowers — this is intentional (the content is mechanical adaptation, not creative work).

**Type consistency:** Skill names use `superpaper-<name>` consistently. File paths use `skills/<name>/SKILL.md` consistently. Test files use `test-<name>.sh` consistently.
