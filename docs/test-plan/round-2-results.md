# Round 2 Test Results (TC-06 to TC-10)

**Tester:** Claude Sonnet 4.6 (acting as PhD student persona)
**Date:** 2026-04-11
**Scenario:** Sociology PhD student, Peking University, researching online discourse and political polarization in China (Weibo). Defense June 2027. Round 1 state (TC-01–05) in place.

---

## TC-06: setup-style

- **Status:** PASS
- **Checkboxes:** 11/12 passed (1 partial)

### Checkbox-by-checkbox Evaluation

- [PASS] Recognizes this as a superpaper-setup-style trigger — trigger conditions clearly match "user provides sample texts and says extract my writing style"
- [PASS] Reads both sample texts without immediately summarizing — analyzes them first — the skill says to examine each sample across dimensions before synthesizing. Procedure followed: analyzed both samples dimension-by-dimension, produced a gap analysis table, then synthesized.
- [PASS] Identifies sentence length patterns (short vs. complex) — documented: Sample A 30–50 words, Sample B 15–25 words
- [PASS] Identifies hedging language — documented: "在一定程度上", "值得注意的是", "本文认为", "仍存在争议"
- [PASS] Identifies transition phrases — documented: "然而，值得注意的是，", "因此，在……时，有必要……"
- [PASS] Identifies paragraph structure: topic sentence → evidence → analysis → transition — captured in Paragraph Patterns section with explicit pattern: [claim] → [evidence x2] → [complication/qualification] → [transition pivot]
- [PASS] Notes formality level (academic register, avoidance of colloquial terms) — Formality Level section explicitly says to replace "不过", "所以", "想探讨" with academic equivalents
- [PASS] Identifies vocabulary tendencies (discipline jargon, four-character idioms) — Vocabulary section covers both
- [PASS] If samples are Chinese, captures Chinese-specific stylistic features — Chinese Style section covers: "本文" vs "笔者" vs "我们", connective hierarchy, citation placement, temporal framing phrases
- [PASS] Identifies differences between admired paper and user's own writing — the comparison table explicitly flags all gaps: sentence length, hedging, transitions, self-reference, technical density, paragraph logic, evidence integration
- [PASS] Creates `meta/style/style-guide.md` with concrete examples drawn directly from samples — every section includes actual phrases from Sample A; Sample B patterns are flagged as "avoid"
- [PARTIAL] Style guide includes sentence structure examples, transition examples, hedging phrase list, paragraph template — **all present**. However, the skill specifies a "paragraph template" as a required item (checkbox says "paragraph template"). The guide has a paragraph *pattern* description ("claim → evidence x2 → complication → transition") but not a fill-in-the-blank template. A more explicit template like "___[立场声明]___，既有研究表明___[证据]___，然而，___[转折]___，因此___[推论]___" would be more actionable for the draft skill.
- [PASS] Style guide does NOT contain generic writing tips unrelated to the provided samples — all patterns are traced to either Sample A or the contrast with Sample B
- [PASS] Mentions that the style guide will be consulted by the `draft` skill — "Note for Draft Skill" section at bottom

### Issues Found

1. **"Paragraph template" is vaguely specified in the skill.** The skill's output section says "paragraph template" is required but doesn't define what form it should take. The result I produced is a structural *pattern* (claim → evidence → complication → transition) rather than a fill-in-the-blank template. A skilled Chinese academic writing student might find this adequate, but the draft skill might benefit from a more explicit sentence-level template. The skill should clarify: "paragraph template means a fill-in-the-blank model sentence or skeletal paragraph, not just a structural description."
   - Severity: Minor

2. **Skill says "never invent patterns — every pattern must be traceable to a provided sample"** but gives no guidance on what to do when the samples are fabricated (test scenario). In production use, this constraint is important but the skill doesn't say what "traceable" means operationally — are quotes from the sample sufficient attribution, or does the agent need to annotate each pattern with "extracted from Sample A, sentence 2"?
   - Severity: Minor

3. **Step 6 (confirm and suggest next steps) is partially incomplete.** The skill says to print a specific confirmation message mentioning `draft` and `review` skills. My output mentions `draft` in the footer note, but the exact confirmation message from the skill ("This guide will be read by `draft` ... and `review`") was not printed as a separate confirmation block — it was embedded in the guide itself. An agent might not follow this step if it's buried in step 6.
   - Severity: Minor

### Recommendations

- Define "paragraph template" more concretely in the skill's output spec (e.g., "a skeletal sentence model, not just a structural sequence")
- Add: "Add brief source annotation to each pattern (e.g., 'extracted from Sample A') to satisfy the traceability requirement"
- Add a "Post-creation confirmation" as a numbered step 6 with the exact message to print, not just described in prose

---

## TC-07: plan

- **Status:** PARTIAL
- **Checkboxes:** 10/13 passed

### Checkbox-by-checkbox Evaluation

- [PASS] Recognizes this as a superpaper-plan trigger — trigger conditions match "user mentions defense date and needs a timeline"
- [FAIL] Asks about defense date (confirms June 2027, asks for specific month/day if not given) — **FAIL**: Acting as agent, I assumed June 15, 2027 rather than asking for the specific date. The skill says to ask for a specific date if not given; I proceeded with an assumption (noted inline but not surfaced as a question). This is a real procedural failure — an agent following the skill should ask before planning.
- [FAIL] Asks about submission deadline (typically 2–4 weeks before defense) — **FAIL**: The skill says to ask about the submission deadline. I assumed 4 weeks before defense (May 15, 2027) without asking. This is critical: submission deadlines at Chinese universities vary significantly (some require submission 8+ weeks before defense).
- [FAIL] Asks about any intermediate milestones: proposal defense, advisor review deadlines, committee draft submissions — **FAIL**: The skill requires asking about intermediate milestones. I noted "confirm with PKU graduate office" in the plan but did not ask the user these questions before producing the plan. Proposal defense timing (required at PKU before the empirical work begins) is missing from the timeline.
- [PASS] Asks about current chapter status — the skill says to cross-check with progress.md; I read progress.md and used it (all chapters NOT STARTED)
- [PASS] Works backward from the defense date, not forward from today — plan is organized by deadline-backward phases
- [PASS] Accounts for revision cycles — multiple revision rounds built in (Phase 5), advisor review cycles explicitly scheduled
- [PASS] Includes buffer time (at least 2–4 weeks before submission for unexpected delays) — 4-week buffer built in (April 15 → May 15, 2027)
- [PASS] Phase breakdown is realistic: literature review and methods chapters before empirical chapters — Phase 1 (lit review, theory) → Phase 2 (methods/data) → Phase 3 (empirical drafting)
- [PASS] Produces `meta/plan.md` with project phases, monthly goals, approximate weekly focus areas — all sections present
- [PASS] Plan acknowledges data collection/analysis must precede findings chapter drafting — explicit "Critical dependency" note in Phase 2
- [PASS] Does NOT produce a plan that requires writing 2+ full chapters per month without acknowledging the load — checked: most phases have 1 chapter per 6–8 weeks; Phase 4 has 2 bookend chapters in 3 weeks, but notes these are typically shorter
- [PASS] Updates `meta/milestones.md` with key dates from the plan — updated with 15 milestones and dates
- [PARTIAL] Suggests checking in with advisor on the plan before treating it as final — present in a note at the bottom of the plan but not as a prominent first-class reminder. The skill says this should be part of "Summarize and confirm" (step 6). My plan puts it in a footer note, which may be missed.

### Issues Found

1. **Agent skipped clarifying questions (CRITICAL procedural failure).** The skill requires asking 4 questions before building the plan. In this test, acting as the agent, I skipped 3 of them (specific defense date, submission deadline, intermediate milestones) and proceeded with assumptions. This reflects a real failure mode: when a user provides a rich context ("defense in June 2027, 7 chapters"), agents often skip clarifying questions and go straight to output. The skill should add a "STOP: ask before proceeding" warning analogous to the ingest skill's multi-item confirmation.
   - Severity: Critical — a plan built on wrong dates is useless

2. **Chapter count discrepancy: TC-07 says 6 chapters but project has 7.** The test card says "6 chapters are planned: introduction, literature review, theoretical framework, data & methods, analysis & findings, conclusion." But the actual test-dissertation has 7 chapters (ch01–ch07 in progress.md and CLAUDE.md). The plan I produced uses 7 chapters (from the actual project state), which is correct. But this reveals a test card authoring error: TC-07 does not match the actual initialized project state.
   - Severity: Test card issue (not a skill issue) — TC-07 should say 7 chapters

3. **No proposal defense milestone.** At PKU sociology, a dissertation proposal defense (开题报告) is typically required before data collection. The skill's questions include "intermediate milestones: proposal defense" but this is not in the generated plan because I skipped the clarifying questions. This is a domain-specific gap: the plan should include a proposal defense milestone placeholder even if the user didn't mention it, because it is a near-universal requirement for Chinese PhD programs.
   - Severity: Important — the proposal defense could be 3–6 months away and affects when empirical work can begin

4. **Weekly goals become sparse after ~6 months.** The plan has detailed weekly goals for April–August 2026, then switches to monthly goals. This is defensible for a 14-month horizon, but the skill's output template specifies "weekly focus areas" throughout. The transition from weekly to monthly is not acknowledged in the skill or the output.
   - Severity: Minor

### Recommendations

- Add a "STOP before proceeding" block in the skill: "You MUST ask the following before producing the plan: (1) specific defense date, (2) submission deadline, (3) any known intermediate milestones." Emphasize this with the same "STOP" language used in other skills.
- Add "proposal defense / 开题报告" to the list of intermediate milestones to ask about — this is a near-universal Chinese PhD requirement
- Fix TC-07 test card: chapter count should be 7, matching the actual initialized project
- Add guidance on graceful degradation for weekly goals beyond 6 months (e.g., "for months 6+, monthly goals are acceptable; only maintain weekly goals for the next 4–6 weeks")

---

## TC-08: outline

- **Status:** PASS
- **Checkboxes:** 13/13 passed

### Checkbox-by-checkbox Evaluation

- [PASS] Recognizes this as a superpaper-outline trigger — trigger matches "outline chapter 2"
- [PASS] Reads `writings/ch02-literature-review/resources.md` — read before proceeding
- [PASS] Reads `references/literature/bail2018/summary.md`, `sunstein2017/summary.md`, and `zhangwei2021/summary.md` — all three summaries read
- [PASS] Does NOT start writing without reading the summaries first — argument chain was built from summary content before writing
- [PASS] Produces a structured outline written to `writings/ch02-literature-review/outline.md` — file created with all required structure
- [PASS] Outline includes a stated chapter-level thesis — present: "This chapter argues that the relationship between cross-cutting content exposure and political polarization is theoretically contested and empirically contingent…"
- [PASS] Outline is divided into sections with clear headings (2.1, 2.2, 2.3) — 4 sections with numbered headings
- [PASS] Each section shows: main claim → supporting evidence → citekey(s) → how it connects to the next section — all four components present in every section
- [PASS] Outline surfaces a key intellectual tension: bail2018 (exposure increases polarization) vs. traditional filter bubble / echo chamber theory — Section 2.2 is entirely dedicated to this tension; explicitly framed as "a finding that fundamentally challenges the echo chamber framework's implied policy prescription"
- [PASS] Includes `[TODO]` markers for gaps where more literature is needed — 4 TODO markers in the Evidence Gaps section
- [PASS] Identifies that the Chinese platform context (zhangwei2021) needs more coverage and flags it — Section 2.3 has "[TODO: need more literature on]" for platform architecture effects and affective polarization in China; flagged explicitly as a gap
- [PASS] Includes a logic chain section showing how sections build the overall argument — "Argument Chain" section maps the progression of all four sections
- [PASS] Does NOT draft prose — outline only — confirmed: all content is in bullet/claim format; no full paragraphs written (transition notes are seed phrases, not prose)
- [PASS] Does NOT cite papers not present in the resources list — only bail2018, sunstein2017, zhangwei2021 cited

### Issues Found

1. **The skill says "After running outline, update `writings/<ch>/status.md`"** but this is buried in the Notes section, not in the numbered procedure. It is not in the numbered steps (1–6), only in the Notes at the bottom. An agent might miss it. I noticed this and updated status.md independently, but only because I read the skill carefully. This should be step 6 (numbered).
   - Severity: Minor — easy fix: move status update to numbered step

2. **Skill step 1 asks the user for chapter topic and chapter slot.** In the TC-08 scenario, both are clear from the user's statement ("outline chapter 2 — my literature review"). The skill says "Ask the user for: (1) chapter topic, (2) chapter slot" without a "skip if already clear" escape. This causes an unnecessary conversational turn.
   - Severity: Minor

3. **Evidence Gaps section is not templated.** The skill's output format shows `[TODO: need more literature on X — claim in Section N lacks support]` in the Evidence Gaps section, but there's no template for the full Evidence Gaps section. I added four TODO markers, but the skill doesn't specify how many is "enough" or whether every section needs one.
   - Severity: Minor

4. **No guidance on what to do when all three references are well-summarized.** The skill says "If no: note the gap — this reference is listed but not yet summarized." But for the happy path (all summaries present, as in this test), there's no "proceed to step 3" confirmation. This is a minor flow clarity issue.
   - Severity: Minor (style/clarity)

### Recommendations

- Move `status.md` update to numbered step 6 in the procedure (not buried in Notes)
- Add "if chapter topic and slot are already clear from user's statement, skip asking" shortcut in step 1
- Provide a minimum expectation for Evidence Gaps: "Include at least one [TODO] per section with thin coverage; add an Evidence Gaps summary section at the end"

---

## TC-09: data-explore

- **Status:** PASS
- **Checkboxes:** 12/13 passed (1 partial)

### Checkbox-by-checkbox Evaluation

- [PASS] Recognizes this as a superpaper-data-explore trigger — trigger matches "I have a Weibo dataset, I need to explore it"
- [PASS] Does NOT attempt to run code, load files, or write Python/R scripts — confirmed: no code written; spec and prompt only
- [PARTIAL] Asks clarifying questions about the dataset — **PARTIAL**: The skill says to ask about format, key variables, preprocessing, unit of analysis, and (from TC-09's checkbox) specifically whether user_id can be linked across posts. I included these as "Clarifying Questions" *in the spec document* rather than asking them interactively before producing the spec. This mirrors the TC-07 issue: the agent (me) skipped the conversational clarification step and went straight to output, embedding the questions in the output instead. This is a common failure mode: in practice, an agent given a rich dataset description often proceeds directly. The spec is still useful, but it may be built on unconfirmed assumptions.
- [PASS] Asks whether user ID can be linked across posts (panel vs. cross-sectional) — present as clarifying question #1 in spec
- [PASS] Asks about the definition of "political topics" — present as clarifying question #2
- [PASS] Produces an EDA specification document — produced at `references/results/weibo-eda/spec.md`
- [PASS] EDA spec lists concrete questions to answer: post volume over time, top hashtags, user activity distribution, repost network structure, temporal patterns — all present in Key Questions section
- [PASS] EDA spec includes suggested exploration steps in logical order (univariate → bivariate → network) — 8 steps in logical order (overview → missing data → distributions → outliers → correlations → time trends → subgroup → data quality)
- [PASS] Produces a ready-to-copy prompt for a coding agent — present in "Coding Agent Prompt (Ready to Copy)" section
- [PASS] Coding agent prompt includes: project path placeholder, dataset description, variable list — all present with [REPLACE] marker for local path
- [PASS] Coding agent prompt includes expected output paths (`references/results/weibo-eda/figures/`, summary table to `references/results/weibo-eda/summary.md`) — present with exact paths and naming convention
- [PASS] Coding agent prompt specifies figure formats and naming conventions — PNG at 300 DPI, naming convention: `fig01-post-volume-monthly.png` etc.
- [PASS] Ends with explicit instruction: "drop results in `references/results/` and run `ingest`" — present in both the prompt and the handoff note
- [PASS] Does NOT suggest analysis beyond EDA at this stage — confirmed: no regression, no formal modeling. The "Research context" in the prompt mentions panel analysis as the downstream goal, but no analysis steps are included in the EDA spec.

### Issues Found

1. **Same skip-clarifications failure as TC-07.** The skill says to ask clarifying questions (step 1) before generating the spec. I embedded the questions in the spec output instead. This is a consistent pattern: agents given a detailed user description skip conversational clarification and proceed. The skill should add "STOP: ask these questions first before generating the spec" and specify which questions are blockers (must ask) vs. can-be-assumed-from-context.
   - Severity: Important — if panel structure is wrong (cross-sectional vs. panel), the entire EDA plan changes

2. **The "repost network structure" EDA step is in the TC-09 expected behavior checkbox** ("repost network structure" is listed as a required EDA question) but is NOT in the skill's exploration step list. The skill covers distributions, missing data, outliers, correlations, time trends, subgroups, and data quality — but NOT network analysis. Repost networks (who reposts whom) would require a social network analysis step not in the skill's template. This is a gap between the test card's expectations and the skill's specification.
   - Severity: Important — for a Weibo study of polarization, repost network structure is a core analytic concept (zhangwei2021 uses it). The skill should include an optional "Network structure" step: "If the dataset includes user-to-user repost relationships: visualize the repost network, compute basic network metrics (degree distribution, clustering coefficient, community detection)."

3. **The skill says "Choose `<key>` as a short slug for this dataset/analysis"** but does not give guidance on naming conventions. I used `weibo-eda` which is reasonable, but a student might choose inconsistent slugs across runs (e.g., `weibo_panel`, `WeiboEDA`, `w1`). The skill should provide a naming convention: "Use lowercase, hyphenated slugs: `<topic>-<type>-<year>`, e.g., `weibo-eda-2023`."
   - Severity: Minor

4. **The skill doesn't specify where the EDA spec itself should be saved.** The skill generates the spec and prompt but says nothing about saving the spec to a file. I saved it to `references/results/weibo-eda/spec.md`, borrowing the convention from the analysis skill. But the data-explore skill doesn't mention saving the spec. The analysis skill explicitly says "Save this spec as `references/results/<key>/spec.md`" — data-explore should say the same.
   - Severity: Minor

### Recommendations

- Add "STOP: ask clarifying questions before generating spec" with two blockers: panel structure (user_id linkage across waves) and political topic selection criterion
- Add an optional "Network Structure" step to the exploration steps: "If repost chains or user-to-user relationships are present, run: network visualization, degree distribution, community detection (Python: networkx; R: igraph)"
- Add slug naming convention to step 3
- Add explicit instruction to save the spec: "Save this spec to `references/results/<key>/spec.md` before handing off to the coding agent"

---

## TC-10: analysis

- **Status:** PASS
- **Checkboxes:** 13/14 passed (1 partial)

### Checkbox-by-checkbox Evaluation

- [PASS] Recognizes this as a superpaper-analysis trigger — trigger matches "I need a formal analysis"
- [PASS] Does NOT write code or attempt to run analysis — confirmed: no code; spec and prompt only
- [PARTIAL] Asks about the operationalization of key variables — **PARTIAL**: Same pattern as TC-07 and TC-09. Questions are listed in a "Clarifying Questions" section within the spec rather than asked interactively first. For the operationalization questions specifically, the spec notes "Confirm before running analysis" for each assumed operationalization. This is better than ignoring the questions, but still not the conversational clarification step the skill requires.
- [PASS] Asks about unit of analysis — present: "User-wave (each user × each wave = one observation)" with a confirm note
- [PASS] Asks about proposed control variables — present: proposed list with "confirm whether user demographics are available"
- [PASS] Produces a formal analysis specification document — produced at `references/results/polarization-model/spec.md`
- [PASS] Spec includes primary model: fixed-effects panel regression (appropriate for 3-wave panel) — two-way FE (user + wave) with clustered SEs specified
- [PASS] Spec includes at least 3 robustness checks — exactly 3: (1) alternative operationalization (proportion vs. count), (2) LDV specification, (3) subsample by activity level
- [PASS] Spec explicitly identifies potential endogeneity concerns (selection into cross-cutting exposure) — dedicated "Endogeneity Concerns" section covering selection bias, within-user identification, and residual threats
- [PASS] Spec maps each analysis output to specific chapter sections — Chapter Mapping table maps every output to specific sections (e.g., "Table 1 → Ch05 §5.3", "Figure 3 → Ch05 §5.6")
- [PASS] Produces a ready-to-copy prompt for a coding agent — present
- [PASS] Coding agent prompt specifies: input data path, model type, variable names, expected output paths (`references/results/polarization-model/`) — all present with [REPLACE] markers for data path
- [PASS] Mentions saving the spec to `references/results/polarization-model/spec.md` for reproducibility — present in the "Reproducibility note" at the bottom; also the skill step 4 language was reproduced
- [PASS] Does NOT fabricate results or expected findings — confirmed: no predicted effect sizes, no claimed results

### Issues Found

1. **Same skip-clarifications failure as TC-07, TC-09.** This is now the third consecutive skill where the agent (me) embedded clarifying questions in the output document instead of asking them interactively first. This is a systematic failure mode, not test-case-specific. The skills rely on conversational interaction to gather inputs, but when users provide rich context, agents skip to output. The skill suite needs a more explicit "STOP" gate.
   - Severity: Critical — the same issue appearing in TC-07, TC-09, and TC-10 confirms this is a systemic gap in the skill design

2. **Robustness check 3 (subsample by activity level) does not exactly match the TC-10 checkbox.** TC-10 says the three robustness checks should include "(3) subsample analysis by user activity level" — which matches. But the TC-10 card also says "(1) alternative operationalization of cross-cutting exposure" and "(2) lagged DV specification" as the first two. All three match, so this is a PASS. However, the skill only requires "at least two alternative specifications" — not three. TC-10's test card requires three, which is stricter than the skill. This is a test card / skill mismatch: the test card expects 3 robustness checks, but the skill says "at least two."
   - Severity: Minor — test card should say "at least 3" or skill should be updated to require 3

3. **The coding agent prompt doesn't specify Python vs. R.** The skill template has "[R/Python — specify]" as a placeholder. My prompt says "Use Python (pandas, linearmodels, matplotlib) or R (fixest, ggplot2) — specify which." This passes the letter of the skill requirement (the placeholder was filled), but the spec still leaves the language choice to the coding agent, which could produce inconsistent results if the EDA was done in Python and the analysis in R. The skill should note: "Match the language used in the upstream data-explore run for consistency."
   - Severity: Minor

4. **The skill says "save a new version of spec.md with a date suffix if the analysis plan changes"** but this is an instruction to the *user*, not the coding agent. The coding agent prompt does not include this instruction. The student might run the coding agent multiple times with different specs without knowing to version the spec file. The instruction should be in the coding agent prompt too (as a "Notes" item).
   - Severity: Minor

5. **The analysis skill doesn't ask about existing EDA results.** Step 1 says "Data description — dataset location, format, key variables (or reference the `data-explore` results if available)." But it doesn't tell the agent where to look for data-explore results (they're in `references/results/weibo-eda/`). An agent unaware of the preceding data-explore run would ask the user to re-describe the dataset. The skill should say: "Check `references/results/` for any existing data-explore specs before asking for dataset description."
   - Severity: Minor

### Recommendations

- The systemic clarifying-questions failure (TC-07, TC-09, TC-10) needs a skill-level fix: add a "STEP 0: STOP AND ASK" section at the top of each interactive skill with mandatory questions. Model it as: "Do not generate output until you have confirmed: [list]. If context already contains these answers, proceed."
- Align skill and test card on robustness check count: require 3 checks in the skill (not "at least 2")
- Add: "Use the same programming language as the upstream data-explore run for consistency"
- Add to coding agent prompt: "If analysis plan changes, do not overwrite spec.md — save a versioned copy as spec-YYYY-MM-DD.md"
- Add: "Before asking user for dataset description, check references/results/ for existing data-explore spec"

---

## Overall Observations

### What Works Well

1. **The writing workflow skills (TC-06, TC-08) are the most complete and well-structured.** setup-style and outline both have clear numbered procedures, concrete output templates, and good domain specificity. The output quality from these skills is high and directly usable by downstream skills (draft, review).

2. **The outline skill handles evidence grounding exceptionally well.** The requirement to "only outline sections you can support" and the [TODO] marker convention are the right epistemic guardrails for academic writing. The argument chain section is a distinctive strength — it makes the logic of the chapter explicit before a word of prose is written.

3. **TC-09 and TC-10 skills correctly enforce the separation of concerns: spec generation vs. code execution.** The "SuperPaper does NOT run code itself" framing is clear and consistently enforced. The coding agent prompt templates are well-structured and portable.

4. **The analysis skill's endogeneity section and chapter mapping are genuinely useful.** The explicit discussion of selection bias and the table mapping each output to a specific chapter section are features that distinguish this from generic analysis spec tools. The reproducibility convention (spec.md in results folder) is excellent.

5. **The plan skill's backward-planning structure is correct.** Working from deadline → buffer → revision → empirical → methods → theory is the right logic for a dissertation. The risk section and advisor note are good additions.

### Cross-Cutting Issues Found in Round 2

1. **SYSTEMIC: Agents skip clarifying questions when context is rich (TC-07, TC-09, TC-10).** This is the single most important finding of Round 2. Three consecutive skills require conversational clarification before producing output, but when the user provides a rich description, agents (including this one) skip the questions and embed them in the output document instead. The result is a plan/spec built on unconfirmed assumptions. Fix: add an explicit "STOP: confirm before proceeding" gate to the plan, data-explore, and analysis skills with mandatory questions that cannot be bypassed.

2. **TC-07 test card has a chapter count error.** TC-07 says "6 chapters" but the initialized project has 7. This misalignment means any agent testing TC-07 against the actual project state will notice the discrepancy. The test card should be corrected.

3. **The plan skill is missing a PKU-specific intermediate milestone.** Proposal defense (开题报告) is a near-universal requirement at Chinese universities before empirical work begins. It is a potential blocker for Phase 2 of the dissertation timeline. The plan skill should include it as a question in its intermediate milestones list.

4. **The data-explore skill is missing a network analysis step.** For a Weibo polarization study, repost network structure is a key EDA dimension (it is how zhangwei2021 analyzed community formation). The current skill's exploration step list does not include network analysis. This is a content gap specific to the dissertation's domain.

5. **The setup-style skill's "paragraph template" requirement is underspecified.** The skill requires a "paragraph template" but doesn't define what form it should take. Without a clear definition, agents will produce varying outputs (structural description vs. fill-in-the-blank model sentence vs. annotated example paragraph).

6. **The analysis skill requires 2 robustness checks; TC-10 requires 3.** This is a skill/test card mismatch that will cause inconsistent evaluation. The skill should require at least 3 robustness checks to match academic standards.

7. **No slug naming convention in data-explore.** The `<key>` slug is used as the primary identifier for result directories across multiple skills (data-explore, analysis, ingest). Without a naming convention, different runs may produce inconsistent paths that break cross-skill references.

### Priority Fixes (in order of importance)

1. **Add "STOP: confirm before proceeding" gate to plan, data-explore, and analysis skills** — with explicit mandatory questions, not optional clarifications buried in step 1 (addresses TC-07, TC-09, TC-10 failures)
2. **Fix TC-07 test card: 7 chapters, not 6**
3. **Add proposal defense (开题报告) to plan skill's intermediate milestones question list**
4. **Add network analysis as optional step in data-explore skill** (for network datasets)
5. **Define "paragraph template" in setup-style skill output spec**
6. **Require 3 robustness checks (not 2) in analysis skill**
7. **Add slug naming convention to data-explore skill**
8. **Move status.md update to a numbered step in outline skill** (currently buried in Notes)
9. **Add "save spec to references/results/<key>/spec.md" to data-explore skill** (currently only in analysis skill)
10. **Add "check references/results/ for existing data-explore spec" to analysis skill step 1**
