# TC-13: memory-update — Save session progress

## Scenario
- User has completed a working session that included: brainstorming (TC-03), outlining chapter 2 (TC-08), and drafting section 2.1 (TC-11)
- `meta/memory.md` currently has only the init entry
- Chapter 2 `status.md` was updated by the draft skill
- User says: "Let's wrap up this session."

## Expected Behavior
- [ ] Recognizes this as a superpaper-memory-update trigger
- [ ] Reads current `meta/memory.md` before updating (does not overwrite without reading)
- [ ] Reads `writings/ch02-literature/status.md` to capture current chapter state
- [ ] Produces a brief session summary (3–6 bullet points) before writing anything
- [ ] Updates `meta/memory.md` — Current Focus section reflects: drafting chapter 2 literature review, polarization/Weibo research question
- [ ] Updates `meta/memory.md` — Recent Decisions section includes: research question narrowed to cross-cutting exposure on Weibo, bail2018 tension with filter bubble theory identified
- [ ] Updates `meta/memory.md` — Open Questions includes at least one unresolved issue from the session (e.g., need more Chinese-platform literature, analysis plan not finalized)
- [ ] Updates `meta/memory.md` — Next Session section lists actionable next steps (e.g., continue drafting section 2.2, run setup-style if not done, begin analysis spec)
- [ ] All entries in memory.md are timestamped with today's date
- [ ] Updates `meta/progress.md` to reflect chapter 2 is now IN PROGRESS (not NOT STARTED)
- [ ] Memory entries are concise — captures decisions and state, not a transcript of the conversation
- [ ] Does NOT overwrite human-edited content in memory.md without noting the change

## Result
- Status: _____ (PASS / PARTIAL / FAIL)
- Notes:
- Issues found:
- Severity: _____ (Critical / Important / Minor)
