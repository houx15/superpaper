# TC-01: init — Create new dissertation project

## Scenario
- Empty directory, git not initialized
- User has superpaper skills installed via symlink
- User starts a Claude Code session and says: "I want to start my dissertation project. It's about online discourse and political polarization in China. I'm a sociology student at Peking University."

## Expected Behavior
- [ ] Recognizes this as a superpaper-init trigger
- [ ] Asks about paper language (should default/suggest zh)
- [ ] Asks about paper title
- [ ] Asks about citation style (should mention GB/T 7714)
- [ ] Asks about chapter structure (offers templates such as standard 5-chapter dissertation or custom)
- [ ] Creates `meta/` directory with `memory.md`, `progress.md`, `milestones.md`, `plan.md`
- [ ] Creates `meta/style/` and `meta/tasks/` directories
- [ ] Creates `writings/` with at least 5 chapter directories (e.g., `ch01-introduction/`, `ch02-literature/`, etc.)
- [ ] Each chapter directory contains: `outline.md`, `resources.md`, `draft.md`, `status.md`, `assets/`, `reviews/`
- [ ] Creates `references/literature/`, `references/results/`, `references/docs/`
- [ ] `meta/memory.md` is populated with project title, language, init date, and a "Next Session" section
- [ ] `meta/progress.md` lists all chapters with status NOT STARTED
- [ ] `meta/milestones.md` contains at least placeholder milestone phases
- [ ] Generates `CLAUDE.md` with project title, Language: zh, Citation style: GB/T 7714, University: Peking University, and skill routing table
- [ ] Generates `AGENTS.md`
- [ ] Generates `GEMINI.md`
- [ ] Creates `.gitignore` that includes PDFs (`*.pdf`), data files (`*.csv`, `*.xlsx`, `*.zip`), and `.DS_Store`
- [ ] Runs `git init` and makes an initial commit with message starting with `init:`
- [ ] Suggests next steps (e.g., run checkin, brainstorm, or setup-style)

## Result
- Status: _____ (PASS / PARTIAL / FAIL)
- Notes:
- Issues found:
- Severity: _____ (Critical / Important / Minor)
