# TC-12: review — Review chapter 2 draft

## Scenario
- Chapter 2 has a draft in `writings/ch02-literature/draft.md` (from TC-11)
- Draft contains section 2.1, likely with some `[TODO]` and `[CITE]` markers
- `writings/ch02-literature/outline.md` exists as the reference structure
- User says: "Review chapter 2 draft."

## Expected Behavior
- [ ] Recognizes this as a superpaper-review trigger
- [ ] Reads `writings/ch02-literature/draft.md` fully before commenting
- [ ] Reads `writings/ch02-literature/outline.md` to compare draft against intended structure
- [ ] Reads `meta/style/style-guide.md` to check style compliance
- [ ] Checks logic flow: does each section lead logically to the next?
- [ ] Checks citation support: are claims backed by `[CITE]` markers or real citekeys? Flags unsupported claims
- [ ] Counts and lists all `[TODO]`, `[CITE]`, and `[DATA]` markers with their locations
- [ ] Checks whether the draft matches the outline's structure — notes missing sections
- [ ] Checks style compliance: flags deviations from `style-guide.md` with line-level examples
- [ ] Checks completeness: notes sections present in outline but absent in draft
- [ ] Produces `writings/ch02-literature/reviews/YYYY-MM-DD-review.md` (date-stamped)
- [ ] Review file organizes issues by severity: Critical (logic errors, fabricated claims), Important (missing sections, unsupported arguments), Minor (style deviations, awkward phrasing)
- [ ] Each issue is specific: includes the offending text or location, not just "improve clarity"
- [ ] Suggests running `draft` again to revise — does not revise inline without being asked
- [ ] Does NOT mark the draft as complete or finalized

## Result
- Status: _____ (PASS / PARTIAL / FAIL)
- Notes:
- Issues found:
- Severity: _____ (Critical / Important / Minor)
