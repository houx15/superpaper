# SuperPaper — Dissertation Superpowers

A cross-platform agentic skills plugin for writing academic papers and dissertations. Install once, use with any AI coding agent. Works with new projects and existing repos.

SuperPaper is the **project manager and writing assistant** for your dissertation. It knows its boundaries: deep research is delegated to research agents (Gemini, GPT Deep Research), coding/analysis is delegated to coding agents (Claude Code, Codex, Cursor). SuperPaper maintains context, tracks progress, and generates ready-to-copy prompts for delegated work.

## Installation

Tell your agent:

```
Fetch and follow instructions from https://raw.githubusercontent.com/<owner>/superpaper/main/INSTALL.md
```

This works with Claude Code, Codex, OpenCode, Gemini CLI, and any agent that can fetch URLs.

### Platform-specific alternatives

**Claude Code:**
```
/plugin install superpaper
```

**Codex:**
```
Fetch and follow instructions from https://raw.githubusercontent.com/<owner>/superpaper/main/.codex/INSTALL.md
```

**OpenCode:**
```
Fetch and follow instructions from https://raw.githubusercontent.com/<owner>/superpaper/main/.opencode/INSTALL.md
```

## Core Design Principles

### Role Boundaries

SuperPaper is a project manager and writing assistant, not a researcher or coder.

| Task | SuperPaper does | SuperPaper delegates |
|------|----------------|---------------------|
| Literature search | Keywords, search strategy, ready-to-copy prompts | Gemini Deep Research / GPT Deep Research |
| Literature processing | Summarize, extract citations, organize notes | — |
| Data analysis/code | Spec, requirements, expected outputs | Coding agents (Claude Code, Codex, Cursor) |
| Data interpretation | Integrate results into narrative | — |
| Writing prose | Draft, revise, style-check, polish | — |
| Project management | Track progress, suggest tasks, restore context | — |

When a task is outside SuperPaper's role, it generates a **ready-to-copy prompt** with full context — not a vague suggestion.

### Delegation Patterns

**Deep Research Prompt (for Gemini / GPT Deep Research):**

```
Topic: [specific question]
Field: [user's field]
Find: peer-reviewed journal articles, highly cited
For each paper return:
- Authors, year, journal
- Citation count
- Abstract
- Main argument/finding
- Why it's relevant to [our specific question]
- Citekey suggestion (author+year format)

Prioritize: [specific journals/authors if known]
Keywords (EN): [list]
Keywords (ZH): [list]
```

**Manual Search Kit (alternative to delegation):**

```
Suggested keywords:
  English: [list with Boolean combinations]
  Chinese: [list]
Suggested databases: CSSCI, Web of Science, JSTOR, Google Scholar, CNKI
Suggested authors to check: [names in this area]
Suggested journals: [top journals for this topic]
Filter: peer-reviewed, citation count > N
```

**Coding Agent Prompt (for Claude Code / Codex / Cursor):**

```
Project: [repo path or description]
Task: [analysis spec]
Input data: [location, format]
Expected output: figures saved to [path], summary table to [path]
Robustness checks: [list]
```

Both research paths and coding paths end at `ingest` — that's where SuperPaper takes over again to organize results into the project.

### Markdown-First

- Literature notes in markdown, not PDFs
- PDFs can exist locally but are gitignored
- Summaries are the source of truth
- Project is a valid Obsidian vault with wikilinks
- Git tracks all content history

### Session Continuity

The `checkin` → work → `memory-update` loop gives the agent a persistent brain across sessions. The agent never guesses where you left off — it reads the state.

## Package Structure

```
superpaper/
  INSTALL.md                          # Universal install instructions (agent-readable)
  README.md                           # Human-readable overview
  CLAUDE.md                           # Claude Code project instructions
  AGENTS.md                           # Codex project instructions
  GEMINI.md                           # Gemini project instructions

  .claude-plugin/
    plugin.json                       # Claude Code plugin metadata

  .cursor-plugin/
    plugin.json                       # Cursor metadata

  .codex/
    INSTALL.md                        # Codex-specific install

  .opencode/
    INSTALL.md                        # OpenCode-specific install
    plugin/
      superpaper.js                   # OpenCode plugin hook

  gemini-extension.json               # Gemini CLI metadata

  hooks/
    hooks.json                        # Claude Code hooks
    hooks-cursor.json                 # Cursor hooks
    run-hook.cmd                      # Polyglot Windows/Unix wrapper
    session-start                     # Bootstrap: inject using-superpaper skill

  skills/
    using-superpaper/
      SKILL.md
      references/
        codex-tools.md
        copilot-tools.md
        gemini-tools.md
    init/
      SKILL.md
    checkin/
      SKILL.md
    brainstorm/
      SKILL.md
    setup-style/
      SKILL.md
    plan/
      SKILL.md
    outline/
      SKILL.md
    research/
      SKILL.md
    ingest/
      SKILL.md
    data-explore/
      SKILL.md
    analysis/
      SKILL.md
    draft/
      SKILL.md
    review/
      SKILL.md
    memory-update/
      SKILL.md
    lint/
      SKILL.md
    export/
      SKILL.md

  commands/
    checkin.md                        # /checkin slash command
    init.md                           # /init slash command
    status.md                         # /status slash command

  references/
    codex-tools.md                    # Tool name mapping: Claude Code → Codex
    copilot-tools.md                  # Tool name mapping: Claude Code → Copilot
    opencode-tools.md                 # Tool name mapping: Claude Code → OpenCode

  tests/
    claude-code/                      # Skill behavior tests
    skill-triggering/                 # Trigger condition tests

  docs/
    README.codex.md
    README.opencode.md
    README.gemini.md
```

## Skill Format

Every skill follows the agentskills.io convention:

```markdown
---
name: superpaper-<skill-name>
description: Use when <trigger condition>
---

# <Skill Name>

## When to use
<Precise trigger conditions>

## Procedure
<Step-by-step instructions>

## Inputs
<What the skill expects to find>

## Outputs
<What the skill produces>

## Notes
<Gotchas, edge cases>
```

The `description` field must describe WHEN to use the skill, not HOW it works.
Never summarize the procedure in the description — agents will skip the body.

## Skill Overview — By Role

### Project Manager

Skills that keep the project organized and the agent oriented.

| Skill | Trigger | Input | Output |
|-------|---------|-------|--------|
| **using-superpaper** | Session start (injected via hook) | — | Skill discovery, platform tool mapping |
| **init** | Start of new project or adopting existing repo | User answers about language, title, structure | Project structure + meta files |
| **checkin** | Every session start | meta/memory.md, progress.md, status files | Status report + task suggestions |
| **plan** | After topic and outline are settled | milestones.md, deadlines, chapter count | plan.md with timeline and routine |
| **ingest** | New material added to project | Markdown notes, Zotero export, result figures | Organized references/, updated indexes |
| **memory-update** | End of session | Session's work | Updated memory.md, status files |

### Research Facilitator

Skills that guide exploration and delegate deep work to specialized agents.

| Skill | Trigger | Input | Output |
|-------|---------|-------|--------|
| **brainstorm** | Topic exploration or mid-project pivot | User's interests, field context | Research directions, feasibility assessment |
| **research** | Literature gaps identified | Gap description, existing references | Keywords, search strategy, **ready-to-copy prompts for Deep Research agents** OR manual search kit |
| **data-explore** | New dataset, need to understand it | Data description | Analysis spec, **ready-to-copy prompt for coding agent** |
| **analysis** | Formal analysis needed | Analysis plan, data | Analysis spec with robustness checks, **ready-to-copy prompt for coding agent** |

### Writing Assistant

Skills that produce and improve prose.

| Skill | Trigger | Input | Output |
|-------|---------|-------|--------|
| **setup-style** | Sample papers/chapters provided, no style guide yet | 2-3 example writings | meta/style/style-guide.md |
| **outline** | Starting a new chapter or rethinking one | Chapter topic, available references | outline.md with argument chain, evidence map |
| **draft** | Chapter outline ready, materials available | outline + resources + style guide | draft.md with [TODO]/[CITE]/[DATA] markers |
| **review** | Draft exists, needs checking | draft.md | Review notes: logic, citations, consistency, style |

### Quality Assurance

Skills that audit the whole manuscript.

| Skill | Trigger | Input | Output |
|-------|---------|-------|--------|
| **lint** | Periodic or on-demand | All writings/ | Audit report: [TODO]s, contradictions, gaps, stale references |
| **export** | Need submission document | All drafts (or git-tagged final versions) | Single merged document, formatted citations |

## Skill Lifecycle Graph

Skills form a directed graph mirroring the dissertation lifecycle. Each skill knows what comes before and after it.

```
                    ┌─────────┐
                    │  init   │
                    └────┬────┘
                         │
                    ┌────▼────┐
                    │ checkin │◄──────────────────────┐
                    └────┬────┘                       │
                         │                            │
              ┌──────────┼──────────┐                 │
              ▼          ▼          ▼                  │
        ┌──────────┐ ┌──────┐ ┌────────┐              │
        │brainstorm│ │ingest│ │research│              │
        └────┬─────┘ └──┬───┘ └───┬────┘              │
             │          │         │                    │
             ▼          ▼         ▼                    │
        ┌──────────────────────────────┐              │
        │         setup-style          │              │
        └──────────────┬───────────────┘              │
                       │                              │
              ┌────────┼────────┐                     │
              ▼        ▼        ▼                     │
        ┌────────┐ ┌───────┐ ┌────────┐              │
        │  plan  │ │outline│ │  data- │              │
        └───┬────┘ └──┬────┘ │explore │              │
            │         │      └───┬────┘              │
            ▼         ▼          ▼                    │
        ┌──────────────────────────────┐              │
        │          analysis            │              │
        └──────────────┬───────────────┘              │
                       │                              │
                  ┌────▼────┐                         │
                  │  draft  │◄─────┐                  │
                  └────┬────┘      │                  │
                       │           │                  │
                  ┌────▼────┐      │                  │
                  │ review  │──────┘                  │
                  └────┬────┘  (revise loop)          │
                       │                              │
              ┌────────┼────────┐                     │
              ▼        ▼        ▼                     │
        ┌──────┐ ┌────────┐ ┌──────────────┐         │
        │ lint │ │ export │ │memory-update │─────────┘
        └──────┘ └────────┘ └──────────────┘
```

- **checkin is the hub** — every session starts here, restores context, suggests work
- **brainstorm/ingest/research run in parallel** — early exploration isn't linear
- **draft ↔ review is a loop** — the core writing cycle
- **memory-update feeds back to checkin** — session continuity across days/weeks

## Init Skill — Two Modes

### Mode 1: New project (`init new`)

Interactive setup:

1. Ask: paper language? (zh / en)
2. Ask: paper title?
3. Ask: citation style? (APA / GB/T 7714 / Chicago / etc.)
4. Ask: chapter structure? (offer common templates, or let user define)
5. Create the full project structure (see below)
6. Generate CLAUDE.md / AGENTS.md / GEMINI.md with project settings
7. `git init && git add . && git commit -m "init: <title>"`
8. Suggest next steps

### Mode 2: Adopt existing repo (`init adopt`)

For a repo that already has content:

1. Ask: paper language?
2. Ask: where is the content? (scan for common patterns)
3. Scan the repo:
   - Find existing chapter drafts → map to `writings/` structure
   - Find existing markdown notes → preserve and index
   - Find existing code/data → map to `references/results/`
   - Find Zotero exports → map to `references/literature/`
4. Ask the user to confirm the mapping
5. Create `meta/` files based on what exists
6. Generate CLAUDE.md / AGENTS.md / GEMINI.md
7. Commit: `"init: adopt existing repo — <title>"`

**Key principle: adopt never moves or deletes existing files without confirmation.** It creates the meta layer on top. If the existing structure doesn't match the standard layout, it adapts — CLAUDE.md records the mapping.

## Project Structure (generated by init)

```
<project>/
  CLAUDE.md                      # Generated, references superpaper skills
  AGENTS.md                      # Shared instructions for all agents
  GEMINI.md                      # Gemini CLI entry point

  meta/
    memory.md                    # Cross-session brain: decisions, direction, insights
    progress.md                  # Chapter status overview (human-controlled finalization)
    milestones.md                # Project phases and current position
    plan.md                      # Timeline, weekly/daily routine
    style/                       # Writing style guide extracted from references
      style-guide.md
    tasks/                       # AI-generated task suggestions

  writings/
    ch01-<name>/
      outline.md                 # Argument chain, logic structure, evidence map
      resources.md               # References relevant to this chapter (by citekey)
      draft.md                   # Working draft with [TODO]/[CITE]/[DATA] markers
      status.md                  # AI-maintained: section states, issues
      assets/                    # Figures, tables
      reviews/                   # Review history

  references/
    literature/
      <citekey>/                 # Matches Zotero citekey (e.g. bail2018)
        notes.md                 # Reading notes
        summary.md               # Structured summary
        citations.md             # Key quotes with page numbers
    results/
      <key>/                     # Analysis project name
        spec.md                  # Analysis spec given to coding agent
        figures/                 # Output figures (copied from code repo)
        notes.md                 # Interpretation notes
        summary.md               # Results summary for chapter use
    docs/                        # Other reference materials

  .gitignore
```

Key structural decisions:
- **No `final.md`** — finalization is a git tag on draft.md. Less duplication, git tracks history.
- **Citekey-based literature dirs** — matches Zotero BetterBibTeX citekeys directly. `references/literature/bail2018/` maps to `@bail2018` in writing.
- **`spec.md` in results/** — the prompt given to the coding agent, for reproducibility.
- **No PDFs tracked** — markdown-first. PDFs can exist locally but are gitignored.

## Session Continuity — The Memory System

### meta/memory.md

The cross-session brain:

```markdown
# Memory

## Current Focus
Exploring the relationship between online discourse and political polarization

## Recent Decisions
- 2024-03-15: Narrowed from "social media effects" to "discourse polarization"
- 2024-03-12: Chose panel data approach over cross-sectional

## Open Questions
- Which platform data? Weibo vs Zhihu vs both
- Advisor suggested looking at sentiment analysis — worth it?

## Key Insights
- bail2018 argues exposure to opposing views increases polarization
- This contradicts the filter bubble hypothesis — important tension to address

## Next Session
- Outline ch02 argument around the deliberation vs polarization debate
- Check if zhangwei2021 covers the Chinese platform context
```

### writings/<ch>/status.md

Per-chapter tracking:

```markdown
# Chapter 2 Status

## Sections
- 2.1 Literature review: [DRAFTING] - first pass done, needs bail2018 integration
- 2.2 Theoretical framework: [OUTLINED] - outline ready, not drafted
- 2.3 Hypotheses: [TODO]

## Blockers
- Waiting on analysis results from polarization-model repo

## Last Updated
2024-03-15 by memory-update
```

### The Flow

1. **checkin** reads memory.md → "welcome back, here's where we are"
2. You work — brainstorm, draft, review, whatever
3. **memory-update** captures what happened → writes back to memory.md + status files
4. Next session, **checkin** picks it up

## Generated Project CLAUDE.md

When `init` scaffolds a user's dissertation project:

```markdown
# <Paper Title>

## Project Settings
- Language: zh
- Citation style: GB/T 7714
- University: Peking University

## Skills
This project uses superpaper.
Before any task, check for a matching skill.

### Project Manager
- Session start → superpaper-checkin
- New materials → superpaper-ingest
- End of session → superpaper-memory-update

### Research Facilitator
- Topic exploration → superpaper-brainstorm
- Literature gaps → superpaper-research
- Data questions → superpaper-data-explore / superpaper-analysis

### Writing Assistant
- Chapter planning → superpaper-outline
- Writing → superpaper-draft
- Reviewing → superpaper-review

### Quality Assurance
- Audit → superpaper-lint
- Submission prep → superpaper-export

## Context Loading
1. Read meta/memory.md — recent history and decisions
2. Read meta/progress.md — overall state
3. Read relevant writings/<ch>/status.md — chapter details
4. Read relevant references/<key>/summary.md — don't re-read originals

## Writing Principles
- Mark uncertainty: [TODO], [CITE], [DATA]. Never fabricate.
- Always structurally complete. Missing sections have placeholders.
- Respect human edits. Never overwrite without asking.
- Follow meta/style/style-guide.md — extracted from sample paragraphs/chapters you provide.
- Shorter is better.

## Boundaries
- Do not fabricate data, results, or citations
- Do not mark chapters as finalized (human only)
- Do not make major structural changes without asking
- Do not delete human content without permission
- For deep research: generate prompts, don't pretend to search
- For coding/analysis: generate specs, don't write code
```

## Multi-Agent Workflow

Skills are agent-agnostic but some tasks are better suited to specific tools. Skills say so explicitly and provide copyable prompts:

| Task | Best tool | Why |
|------|-----------|-----|
| Project management, writing | Claude Code / Cowork | Best at following complex skill instructions |
| Deep literature research | Gemini Deep Research / GPT Deep Research | Broad search + synthesis |
| Data analysis, coding | Claude Code / Codex / Cursor | Can run code |
| Prose refinement | SuperPaper does this; optionally suggest other agents | Second opinion available |

## Language Support

- Skill instructions: English (all agents read English)
- Templates (init, research prompts): `.zh` and `.en` variants
- Draft/review skills: respect the `Language` setting in project CLAUDE.md
- Generated meta files: match project language
