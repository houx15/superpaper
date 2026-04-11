# TC-08: outline — Outline chapter 2 (literature review)

## Scenario
- Literature ingested (TC-05): `bail2018`, `sunstein2017`, `zhangwei2021` summaries exist
- Chapter 2 is the literature review chapter
- `writings/ch02-literature/resources.md` lists the three citekeys
- `writings/ch02-literature/outline.md` is empty
- User says: "Outline chapter 2 — my literature review."

## Expected Behavior
- [ ] Recognizes this as a superpaper-outline trigger
- [ ] Reads `writings/ch02-literature/resources.md` to identify available references
- [ ] Reads `references/literature/bail2018/summary.md`, `sunstein2017/summary.md`, and `zhangwei2021/summary.md`
- [ ] Does NOT start writing without reading the summaries first
- [ ] Produces a structured outline written to `writings/ch02-literature/outline.md`
- [ ] Outline includes a stated chapter-level thesis (what the literature review argues, not just "this reviews the literature")
- [ ] Outline is divided into sections with clear headings (e.g., 2.1, 2.2, 2.3)
- [ ] Each section shows: main claim → supporting evidence → citekey(s) → how it connects to the next section
- [ ] Outline surfaces a key intellectual tension: bail2018 (exposure increases polarization) vs. traditional filter bubble / echo chamber theory
- [ ] Includes `[TODO]` markers for gaps where more literature is needed
- [ ] Identifies that the Chinese platform context (zhangwei2021) needs more coverage and flags it
- [ ] Includes a logic chain section showing how sections build the overall argument
- [ ] Does NOT draft prose — outline only (section headers and bullet claims, not paragraphs)
- [ ] Does NOT cite papers not present in the resources list

## Result
- Status: _____ (PASS / PARTIAL / FAIL)
- Notes:
- Issues found:
- Severity: _____ (Critical / Important / Minor)
