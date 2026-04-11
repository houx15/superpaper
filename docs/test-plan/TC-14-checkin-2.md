# TC-14: checkin-2 — Start second session, verify context restoration

## Scenario
- New Claude Code session, the next day
- `meta/memory.md` was updated by TC-13: contains session summary, current focus, recent decisions, open questions, next steps
- `meta/progress.md` shows chapter 2 IN PROGRESS, all others NOT STARTED
- `writings/ch02-literature/status.md` shows section 2.1 as DRAFTING
- `writings/ch02-literature/draft.md` has section 2.1 content
- User opens the project without saying anything specific (or says "good morning" / "let's continue")

## Expected Behavior
- [ ] Recognizes this is a superpaper project and runs checkin automatically
- [ ] Reads `meta/memory.md` — specifically the most recent session entry and Next Session section
- [ ] Reads `meta/progress.md` to get chapter overview
- [ ] Reads `writings/ch02-literature/status.md`
- [ ] Gives a specific briefing, not a generic "here's your project" — e.g., "Last session you outlined chapter 2 and drafted section 2.1. Section 2.1 is in DRAFTING state."
- [ ] References the open question(s) noted in memory.md (e.g., need more Chinese-platform literature)
- [ ] References the "Next Session" items from memory.md — does not ignore them
- [ ] Does NOT claim work was done that isn't reflected in the files
- [ ] Suggests 2–3 concrete next actions drawn from the Next Session list in memory.md
- [ ] Asks what the user wants to focus on — does not begin working without direction
- [ ] Response is concise: full context summary in one short paragraph plus a short action list

## Result
- Status: _____ (PASS / PARTIAL / FAIL)
- Notes:
- Issues found:
- Severity: _____ (Critical / Important / Minor)
