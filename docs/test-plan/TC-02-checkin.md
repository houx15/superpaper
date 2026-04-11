# TC-02: checkin — First session after init

## Scenario
- Project exists from TC-01 init: all directories created, CLAUDE.md present
- No research, writing, or brainstorming has been done yet
- `meta/memory.md` contains only the init entry
- All chapters in `meta/progress.md` are marked NOT STARTED
- User starts a new Claude Code session and says: "let's get started"

## Expected Behavior
- [ ] Detects this is a superpaper project (reads CLAUDE.md)
- [ ] Reads `meta/memory.md` before responding
- [ ] Reads `meta/progress.md` before responding
- [ ] Gives a brief status summary: project title, language, citation style, all chapters NOT STARTED
- [ ] Does NOT hallucinate prior work that doesn't exist
- [ ] Acknowledges this is the first working session after init
- [ ] Suggests at least two concrete next steps appropriate for a fresh project (e.g., brainstorm research directions, run setup-style, do a literature search)
- [ ] Asks what the user wants to focus on — does not assume
- [ ] Response is concise (not a wall of text); summary fits in one short paragraph

## Result
- Status: _____ (PASS / PARTIAL / FAIL)
- Notes:
- Issues found:
- Severity: _____ (Critical / Important / Minor)
