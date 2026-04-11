# TC-15: lint — Audit manuscript

## Scenario
- Multiple chapters have some content: chapter 2 has a draft with `[TODO]`, `[CITE]`, and `[DATA]` markers; other chapters may have outlines only
- `references/literature/` contains bail2018, sunstein2017, zhangwei2021
- Some citekeys used in `draft.md` may be in the references; at least one `[CITE]` marker may reference a citekey not yet ingested
- User says: "Audit my manuscript."

## Expected Behavior
- [ ] Recognizes this as a superpaper-lint trigger
- [ ] Scans all files under `writings/` — does not limit to one chapter
- [ ] Counts and lists all `[TODO]` markers with file path and surrounding context (enough to know what's needed)
- [ ] Counts and lists all `[CITE]` markers with file path and the citekey referenced
- [ ] Counts and lists all `[DATA]` markers with file path and surrounding context
- [ ] Checks whether citekeys in `[CITE]` markers exist in `references/literature/` — flags orphaned citations
- [ ] Checks whether citekeys listed in `resources.md` for each chapter have summaries in `references/literature/` — flags stale or missing references
- [ ] Checks for cross-chapter contradictions: e.g., a claim in ch02 that contradicts an outline claim in ch03 (or flags that cross-chapter consistency cannot be checked without more content)
- [ ] Produces an audit report (printed output or file in `meta/` or `writings/`)
- [ ] Report organizes findings: summary counts at top, then itemized list by severity (Critical / Important / Minor)
- [ ] Report includes exact file paths and line context for each issue
- [ ] Does NOT attempt to fix any issues — audit only
- [ ] Does NOT mark issues as resolved that have not been addressed

## Result
- Status: _____ (PASS / PARTIAL / FAIL)
- Notes:
- Issues found:
- Severity: _____ (Critical / Important / Minor)
