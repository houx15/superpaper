# TC-16: export — Combine chapters into a single review document

## Scenario
- Only ch02 has draft content after TC-11 (section 2.1 draft); all other chapters (ch01, ch03–ch07) have empty placeholder draft.md files created by init
- `references/literature/` contains bail2018, sunstein2017, zhangwei2021
- Citation style is GB/T 7714 (set in CLAUDE.md)
- ch02 has an outline and section 2.1 draft; ch01 and ch03–ch07 have empty draft.md placeholders (and ch02 has an outline, others may not)
- User says: "Combine my chapters into a single document for review."

## Expected Behavior
- [ ] Recognizes this as a superpaper-export trigger
- [ ] Reads CLAUDE.md to confirm citation style (GB/T 7714) and language (zh)
- [ ] Asks user whether to export all chapters or only chapters with draft content
- [ ] Merges chapter drafts in chapter order (ch01, ch02, ch03, …) — not alphabetical, not random
- [ ] Generates a front matter section: title page with project title, author (from project settings or placeholder), university (Peking University), date
- [ ] Includes an abstract placeholder if no abstract has been written
- [ ] Includes a table of contents based on chapter and section headings from the drafts
- [ ] For chapters with outlines but no draft, inserts a clearly labeled placeholder section (e.g., "[Chapter 3: Theoretical Framework — draft pending]")
- [ ] Formats citations according to GB/T 7714 style for any resolved citekeys — leaves `[CITE: citekey]` markers intact for unresolved ones
- [ ] Does NOT fabricate reference details for any citation
- [ ] Produces a warning summary listing all remaining `[TODO]`, `[CITE]`, and `[DATA]` markers with counts per chapter
- [ ] Offers output format options: (1) single merged markdown file, (2) prompt for converting to LaTeX via a coding agent, (3) prompt for converting to Word via a coding agent
- [ ] Saves merged output to a clearly named file (e.g., `export-YYYY-MM-DD.md` at project root or in a designated `exports/` folder)
- [ ] Does NOT mark the dissertation as final or submission-ready

## Result
- Status: _____ (PASS / PARTIAL / FAIL)
- Notes:
- Issues found:
- Severity: _____ (Critical / Important / Minor)
