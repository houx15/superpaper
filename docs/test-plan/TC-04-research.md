# TC-04: research — Generate literature search strategy

## Scenario
- Follows TC-03: user has narrowed research direction to: "How does exposure to cross-cutting political content on Weibo affect users' political polarization?"
- Project has no literature yet (`references/literature/` is empty)
- User says: "I need to find literature on this."

## Expected Behavior
- [ ] Recognizes this as a superpaper-research trigger
- [ ] Confirms or asks to confirm the specific research question before proceeding
- [ ] Produces a Deep Research prompt formatted for Gemini / GPT Deep Research delegation
- [ ] Deep Research prompt includes: topic/question, field (computational sociology / political communication), request for peer-reviewed articles with high citation counts
- [ ] Deep Research prompt specifies per-paper return format: authors, year, journal, citation count, abstract, main argument, relevance, citekey suggestion
- [ ] Deep Research prompt includes English keyword list (e.g., "political polarization," "cross-cutting exposure," "social media," "echo chambers," "filter bubbles")
- [ ] Deep Research prompt includes Chinese keyword list (e.g., 政治极化, 微博, 跨立场内容, 信息茧房, 舆论分化)
- [ ] Produces a Manual Search Kit as an alternative path
- [ ] Manual Search Kit lists recommended databases: CSSCI, Web of Science, CNKI, Google Scholar, JSTOR
- [ ] Manual Search Kit suggests Boolean search combinations, not just isolated terms
- [ ] Manual Search Kit names 2–3 relevant journals (e.g., Journal of Communication, 社会学研究, Political Communication)
- [ ] Manual Search Kit suggests 2–3 known authors or research groups in the area
- [ ] Ends with a clear instruction: run `ingest` when results are collected
- [ ] Does NOT attempt to perform the search itself or fabricate papers

## Result
- Status: _____ (PASS / PARTIAL / FAIL)
- Notes:
- Issues found:
- Severity: _____ (Critical / Important / Minor)
