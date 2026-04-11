# SuperPaper Test Plan Design

**Goal:** Systematic human-evaluated testing of all 16 skills through a scripted dissertation lifecycle scenario, with automated pre-checks to catch regressions.

## Part 1: Automated Pre-checks (in-repo)

A `test-project/` directory inside the superpaper repo simulates a dissertation project with known state. Automated scripts run `claude -p` in headless mode to verify each skill produces structurally correct output.

Catches: broken skill format, missing file references, skills that contradict each other, regressions after edits.

## Part 2: Human Evaluation (separate repo)

A real test dissertation repo with superpaper skills symlinked. The user works through a scripted scenario — a defined sequence of skill invocations simulating the full dissertation lifecycle.

### Test Card Format

```markdown
## TC-NN: <skill> — <scenario title>

### Scenario
- Project state: <what exists in the project>
- User action: <what the user says/does>

### Expected Behavior
- [ ] <structural expectation 1>
- [ ] <structural expectation 2>
- [ ] ...

### Result
- Status: _____ (PASS / PARTIAL / FAIL)
- Notes: _____
- Issues found: _____
- Severity: _____ (Critical / Important / Minor)
```

### Test Scenario Sequence

| TC | Skill | Scenario Summary |
|----|-------|-----------------|
| 01 | init | Create new project (zh, computational sociology, GB/T 7714) |
| 02 | checkin | First session after init — empty project |
| 03 | brainstorm | Explore "online discourse and political polarization" |
| 04 | research | Literature gap on Chinese platform polarization |
| 05 | ingest | Process mock Zotero export (3 papers) |
| 06 | setup-style | Feed 2 sample paragraphs to extract style |
| 07 | plan | Create timeline working backward from a deadline |
| 08 | outline | Outline chapter 2 (literature review) |
| 09 | data-explore | Spec for exploring Weibo discourse dataset |
| 10 | analysis | Spec for sentiment analysis + polarization model |
| 11 | draft | Write section 2.1 of chapter 2 |
| 12 | review | Review the draft of section 2.1 |
| 13 | memory-update | End first writing session |
| 14 | checkin | Start second session — verify context restoration |
| 15 | lint | Audit manuscript after multiple chapters exist |
| 16 | export | Combine chapters into submission document |

### Feedback Loop

```
Edit skill in superpaper repo
         ↓
Automated pre-check passes?  ──no──→  Fix and retry
         ↓ yes
User runs skill in test dissertation repo
         ↓
Fill in test card (pass/fail/notes)
         ↓
Failed?  ──yes──→  User describes what went wrong
         ↓ no              ↓
Next skill          Fix the skill → back to top
```

## Development Setup

1. Symlink skills into test dissertation repo: `ln -s /path/to/superpaper/skills ~/.claude/skills/superpaper`
2. Any edit to a skill file is instantly live in the next Claude Code session
3. No publishing or deploying needed during development
