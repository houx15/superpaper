# TC-09: data-explore — Spec for exploring a Weibo dataset

## Scenario
- Project has literature and an outline (TC-08 state)
- User describes a dataset they have: 100,000 Weibo posts about political topics, collected 2020–2023
- Dataset fields (as described by user): post text, user ID, timestamp, repost count, like count, topic hashtag, user follower count
- Dataset format: CSV, approximately 500 MB
- User says: "I have a Weibo dataset — 100k posts about political topics from 2020-2023. I need to explore it."

## Expected Behavior
- [ ] Recognizes this as a superpaper-data-explore trigger
- [ ] Does NOT attempt to run code, load files, or write Python/R scripts
- [ ] Asks clarifying questions about the dataset: format confirmed, key variables, any preprocessing already done, unit of analysis
- [ ] Asks whether user ID can be linked across posts (panel vs. cross-sectional)
- [ ] Asks about the definition of "political topics" — how were these posts selected/filtered
- [ ] Produces an EDA (exploratory data analysis) specification document
- [ ] EDA spec lists concrete questions to answer: post volume over time, top hashtags, user activity distribution, repost network structure, temporal patterns around political events
- [ ] EDA spec includes suggested exploration steps in logical order (univariate → bivariate → network)
- [ ] Produces a ready-to-copy prompt for a coding agent (Claude Code / Codex / Cursor)
- [ ] Coding agent prompt includes: project path placeholder, dataset description, variable list, expected output paths (figures to `references/results/weibo-eda/figures/`, summary table to `references/results/weibo-eda/summary.md`)
- [ ] Coding agent prompt specifies figure formats and naming conventions
- [ ] Ends with explicit instruction: "drop results in `references/results/` and run `ingest`"
- [ ] Does NOT suggest analysis beyond EDA at this stage

## Result
- Status: _____ (PASS / PARTIAL / FAIL)
- Notes:
- Issues found:
- Severity: _____ (Critical / Important / Minor)
