# SuperPaper Test Plan

Human-evaluated testing of all 16 skills through a scripted dissertation lifecycle.

## Setup

1. **Symlink skills** into Claude Code:
   ```bash
   ln -s /Users/houyuxin/08Coding/superpaper/skills ~/.claude/skills/superpaper
   ```

2. **Create test dissertation repo:**
   ```bash
   mkdir ~/08Coding/test-dissertation && cd ~/08Coding/test-dissertation
   git init
   ```

3. **Start testing** from TC-01 (init). Each test card builds on the previous one.

## How to Use

1. Open the test card for the current skill
2. Read the scenario and set up the project state if needed
3. Start a new Claude Code session in the test dissertation repo
4. Invoke the skill as described
5. Evaluate against the expected behavior checklist
6. Fill in the Result section
7. If FAIL or PARTIAL: note issues, come back to superpaper repo to fix

## Progress

| TC | Skill | Status | Date |
|----|-------|--------|------|
| 01 | init | ⬜ | |
| 02 | checkin | ⬜ | |
| 03 | brainstorm | ⬜ | |
| 04 | research | ⬜ | |
| 05 | ingest | ⬜ | |
| 06 | setup-style | ⬜ | |
| 07 | plan | ⬜ | |
| 08 | outline | ⬜ | |
| 09 | data-explore | ⬜ | |
| 10 | analysis | ⬜ | |
| 11 | draft | ⬜ | |
| 12 | review | ⬜ | |
| 13 | memory-update | ⬜ | |
| 14 | checkin (2nd) | ⬜ | |
| 15 | lint | ⬜ | |
| 16 | export | ⬜ | |
