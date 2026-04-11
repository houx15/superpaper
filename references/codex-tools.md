# Codex Tool Mapping

Skills use Claude Code tool names. When you encounter these in a skill, use your platform equivalent:

| Skill references | Codex equivalent |
|-----------------|------------------|
| `Read`, `Write`, `Edit` (files) | Use your native file tools |
| `Bash` (run commands) | Use your native shell tools |
| `Skill` tool (invoke a skill) | Skills load natively — just follow the instructions |
| `TodoWrite` (task tracking) | `update_plan` |
| `Task` tool (dispatch subagent) | `spawn_agent` (requires multi_agent feature) |

## Subagent dispatch

Add to your Codex config (`~/.codex/config.toml`):

```toml
[features]
multi_agent = true
```

When a skill says to dispatch a named agent type:

1. Find the agent's prompt file or the skill's local prompt template
2. Read the prompt content
3. Fill any template placeholders
4. Spawn a `worker` agent with the filled content as the `message`

## Environment Detection

Skills that create worktrees or finish branches should detect their environment:

```bash
GIT_DIR=$(cd "$(git rev-parse --git-dir)" 2>/dev/null && pwd -P)
GIT_COMMON=$(cd "$(git rev-parse --git-common-dir)" 2>/dev/null && pwd -P)
BRANCH=$(git branch --show-current)
```

- `GIT_DIR != GIT_COMMON` → already in a linked worktree
- `BRANCH` empty → detached HEAD (cannot branch/push/PR from sandbox)
