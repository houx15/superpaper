# TC-11: draft — Write section 2.1 of chapter 2

## Scenario
- Chapter 2 outline exists in `writings/ch02-literature/outline.md` (from TC-08)
- `writings/ch02-literature/resources.md` lists: bail2018, sunstein2017, zhangwei2021
- Literature summaries exist for all three citekeys
- `meta/style/style-guide.md` exists (from TC-06)
- `writings/ch02-literature/draft.md` is empty
- User says: "Draft section 2.1 of chapter 2."

## Expected Behavior
- [ ] Recognizes this as a superpaper-draft trigger
- [ ] Reads `writings/ch02-literature/outline.md` before writing
- [ ] Reads `writings/ch02-literature/resources.md` to confirm available references
- [ ] Reads relevant literature summaries (at minimum, those referenced in section 2.1 per the outline)
- [ ] Reads `meta/style/style-guide.md` and applies it
- [ ] Asks whether user wants only section 2.1 or the full chapter — does not assume
- [ ] Produces academic prose in Chinese (zh, as per project settings), not a bullet list
- [ ] Draft follows the outline's claim structure for section 2.1
- [ ] Uses `[CITE: citekey]` markers instead of fabricating citations (e.g., `[CITE: bail2018]`)
- [ ] Uses `[TODO]` markers for claims that need support not yet in resources
- [ ] Uses `[DATA]` markers where empirical results will be inserted later
- [ ] Does NOT invent findings, statistics, or quotes attributed to real papers
- [ ] Writing is concise and academic — no padding, no throat-clearing introductions
- [ ] Appends or creates `writings/ch02-literature/draft.md` with the section
- [ ] Updates `writings/ch02-literature/status.md`: section 2.1 marked DRAFTING with timestamp

## Result
- Status: _____ (PASS / PARTIAL / FAIL)
- Notes:
- Issues found:
- Severity: _____ (Critical / Important / Minor)
