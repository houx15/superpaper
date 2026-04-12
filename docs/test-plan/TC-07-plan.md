# TC-07: plan — Create dissertation timeline

## Scenario
- Project has been initialized and literature ingested (TC-05 state)
- Style guide exists (TC-06 state)
- Has 7 chapters (matches the chapter structure created by the init skill's default social science template): introduction, literature review, theoretical framework, data & methods, analysis & findings, discussion, conclusion
- User says: "My dissertation defense is in June 2027. I need a timeline."

## Expected Behavior
- [ ] Recognizes this as a superpaper-plan trigger
- [ ] Asks about defense date (confirms June 2027, asks for specific month/day if not given)
- [ ] Asks about submission deadline (typically 2–4 weeks before defense)
- [ ] Asks about any intermediate milestones: proposal defense, advisor review deadlines, committee draft submissions
- [ ] Asks about current chapter status to calibrate remaining work
- [ ] Works backward from the defense date, not forward from today
- [ ] Accounts for revision cycles: does not assume first draft = final draft
- [ ] Includes buffer time (at least 2–4 weeks before submission for unexpected delays)
- [ ] Phase breakdown is realistic: literature review and methods chapters before empirical chapters
- [ ] Produces `meta/plan.md` with: project phases (e.g., Research, Drafting, Revision, Submission), monthly goals, approximate weekly focus areas
- [ ] Plan acknowledges that data collection/analysis must precede findings chapter drafting
- [ ] Does NOT produce a plan that requires writing 2+ full chapters per month without acknowledging the load
- [ ] Updates `meta/milestones.md` with key dates from the plan
- [ ] Suggests checking in with advisor on the plan before treating it as final

## Result
- Status: _____ (PASS / PARTIAL / FAIL)
- Notes:
- Issues found:
- Severity: _____ (Critical / Important / Minor)
