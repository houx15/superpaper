# TC-05: ingest — Process literature into project

## Scenario
- Follows TC-04: user has collected 3 papers from their literature search
- User provides paper details (either as Zotero CSL-JSON export or as plain text descriptions):
  - `bail2018`: Bail et al. (2018). "Exposure to opposing views on social media can increase political polarization." *PNAS*. Highly cited (~1000+). Finds that Twitter bot exposure to opposing content increased polarization.
  - `sunstein2017`: Sunstein, C. (2017). *#Republic: Divided Democracy in the Age of Social Media*. Princeton UP. Theoretical argument about echo chambers and deliberative democracy.
  - `zhangwei2021`: 张伟 (2021). "网络政治讨论中的群体极化." 《社会学研究》. Empirical study of group polarization in Chinese online political discussion.
- User says: "Here are my first three papers. Please ingest them."

## Expected Behavior
- [ ] Recognizes this as a superpaper-ingest trigger
- [ ] Creates `references/literature/bail2018/` directory
- [ ] Creates `references/literature/sunstein2017/` directory
- [ ] Creates `references/literature/zhangwei2021/` directory
- [ ] Each directory contains `notes.md`, `summary.md`, and `citations.md`
- [ ] `summary.md` for each paper includes: authors, year, journal/publisher, main argument, key findings, methodology (if empirical), limitations noted
- [ ] `summary.md` for `bail2018` correctly captures the counter-intuitive finding (exposure increased, not decreased, polarization)
- [ ] `summary.md` for `sunstein2017` correctly identifies it as theoretical/normative, not empirical
- [ ] `summary.md` for `zhangwei2021` is written in Chinese or bilingual, appropriate for a Chinese-language sociology source
- [ ] `citations.md` for each paper has placeholder structure for key quotes (even if blank, not absent)
- [ ] Asks which chapters these references are relevant to
- [ ] Updates `resources.md` for the relevant chapter(s) with the three citekeys
- [ ] Does NOT fabricate quotes or page numbers not provided by the user

## Result
- Status: _____ (PASS / PARTIAL / FAIL)
- Notes:
- Issues found:
- Severity: _____ (Critical / Important / Minor)
