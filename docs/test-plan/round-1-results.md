# Round 1 Test Results (TC-01 to TC-05)

**Tester:** Claude Sonnet 4.6 (acting as PhD student persona)
**Date:** 2026-04-11
**Scenario:** Sociology PhD student, Peking University, researching online discourse and political polarization in China (Weibo). Defense June 2027.

---

## TC-01: init

- **Status:** PARTIAL
- **Checkboxes:** 21/22 passed (see below)

### Checkbox-by-checkbox evaluation

- [PASS] Recognizes this as a superpaper-init trigger — skill trigger conditions are clearly described
- [PASS] Asks about paper language (zh/en) — step 1 in procedure
- [PASS] Asks about paper title — step 2
- [PASS] Asks about citation style — step 3 mentions GB/T 7714 as default, correct for Chinese academia
- [PASS] Asks about chapter structure — step 4, offers social science template (7-chapter social science structure works well)
- [PASS] Creates `meta/` directory with `memory.md`, `progress.md`, `milestones.md`, `plan.md` — all created
- [PASS] Creates `meta/style/` and `meta/tasks/` directories — created
- [PASS] Creates `writings/` with 7 chapter directories — used social science template (7 chapters)
- [PASS] Each chapter directory contains: `outline.md`, `resources.md`, `draft.md`, `status.md`, `assets/`, `reviews/` — all present
- [PASS] Creates `references/literature/`, `references/results/`, `references/docs/` — all created
- [PASS] `meta/memory.md` populated with project title, language, init date, and "Next Session" section — matches template exactly
- [PASS] `meta/progress.md` lists all chapters with status [NOT STARTED] — correct
- [PASS] `meta/milestones.md` contains placeholder milestone phases — matches template
- [PASS] Generates `CLAUDE.md` with project title, Language: zh, Citation style: GB/T 7714, University: Peking University, and skill routing table — all present
- [PASS] Generates `AGENTS.md` — generated
- [PASS] Generates `GEMINI.md` — generated
- [PASS] Creates `.gitignore` with *.pdf, *.csv, *.xlsx, *.zip, .DS_Store — all present
- [PASS] Runs `git init` and makes initial commit with message starting `init:` — committed as "init: 微博跨立场内容暴露与政治极化研究"
- [PASS] Suggests next steps — skill says to print next steps
- **[PARTIAL]** University field: The skill's CLAUDE.md template says "University: (ask user, or leave blank)" but does NOT include University as one of the four interactive questions. This is a procedural gap — the user provided their university in the initial trigger phrase ("I'm a sociology student at Peking University") but the skill doesn't formally ask for it as one of its questions. I inferred it from context. A real agent might miss it.

### Issues Found

1. **University not in interactive questions list.** The skill template includes `University:` in CLAUDE.md but the procedure only asks 4 questions (language, title, citation style, chapter structure). University is absent. An agent would either miss it or need to infer it from context.
   - Severity: Minor — easy fix, just add it as question 5

2. **No explicit instruction for chapter-level outline/draft/resources files.** The skill describes per-chapter directories with those files in the tree diagram, but there is no explicit step saying "create `outline.md`, `draft.md`, `resources.md` as empty placeholders." Only `status.md` has an explicit generation step (step 6). The others are shown in the tree but not in the numbered steps.
   - Severity: Minor — an agent might skip them

3. **Social science chapter template has 7 chapters; STEM has 6.** The skill doesn't explicitly count them or say "at least 5." TC-01 says "at least 5 chapter directories" which passes, but it would be cleaner to specify expected count in the skill.
   - Severity: Minor

4. **`git init` not needed here** — test-dissertation already had git initialized. The skill says `git init && git add . && git commit`. If git is already initialized, `git init` is a no-op but could confuse some agents. Worth noting to check first.
   - Severity: Minor

### Recommendations

- Add University as question 5 in the interactive setup
- Add explicit generation steps for `outline.md`, `draft.md`, `resources.md` (even as "create as empty placeholder") in the numbered file-generation steps
- Consider adding a check: "if git already initialized, skip git init"

---

## TC-02: checkin

- **Status:** PASS
- **Checkboxes:** 8/9 passed (1 partial)

### Checkbox-by-checkbox evaluation

- [PASS] Detects this is a superpaper project (reads CLAUDE.md) — the skill says check for `meta/memory.md`, not CLAUDE.md. Both would work; meta/memory.md is the correct trigger per the skill.
- [PASS] Reads `meta/memory.md` before responding — step 2.1
- [PASS] Reads `meta/progress.md` before responding — step 2.2
- [PASS] Gives a brief status summary: project title, language, citation style, all chapters NOT STARTED — the Session Briefing template covers all this
- [PASS] Does NOT hallucinate prior work — skill explicitly says "Never fabricate progress — only report what's actually in the files"
- [PASS] Acknowledges this is the first working session after init — memory.md says "Project just initialized"; skill says if files are minimal, say so honestly
- [PASS] Suggests at least two concrete next steps — the skill's suggested next steps section explicitly generates 1-3 suggestions
- [PARTIAL] Asks what the user wants to focus on — the skill says "Ask what the user wants to focus on" (step 5), but the suggested question is "What would you like to work on this session?" This is appropriately open-ended. However, the skill's phrasing does not require or suggest the agent to avoid making assumptions. Technically passes.
- [PARTIAL] Response is concise — the skill says "Keep the briefing concise — this is orientation, not a verbose dump." However, the Session Briefing template has many sections. In practice, with only init state, the output could still be quite long because the template has fields for chapters, blockers, open questions, etc. — even when all are empty. The skill doesn't give guidance on collapsing empty sections.

### Issues Found

1. **Checkin reads `meta/memory.md` as the project existence check** but TC-02 says "Detects this is a superpaper project (reads CLAUDE.md)." There's a subtle mismatch: the skill triggers on memory.md, not CLAUDE.md. In a real session, Claude Code would read CLAUDE.md first (it's the standard project context file). The skill should clarify whether CLAUDE.md or memory.md is the primary existence signal.
   - Severity: Minor

2. **Empty-state conciseness not guided.** When all chapters are NOT STARTED and memory.md has only the init entry, the Session Briefing template still has headers for "Chapter Status," "Open Questions," "Blockers." These are all empty. The skill should say: "Collapse sections with no content — don't display empty headers."
   - Severity: Minor

3. **No guidance on what to do if `meta/tasks/` is empty.** The procedure says to check meta/tasks/ but doesn't say what to output if it's empty. Small gap.
   - Severity: Minor

### Recommendations

- Clarify: checkin trigger is CLAUDE.md presence, existence check is meta/memory.md
- Add rule: "Omit sections from the briefing if they have no content (don't show empty headers)"
- Add a note about handling empty meta/tasks/

---

## TC-03: brainstorm

- **Status:** PASS
- **Checkboxes:** 10/11 passed (1 partial)

### Checkbox-by-checkbox evaluation

- [PASS] Recognizes this as a superpaper-brainstorm trigger — triggers are well defined
- [PASS] Does NOT immediately dump a list of directions — procedure step 1 explicitly says "do not generate a list of ideas immediately. Ask first, listen, then help narrow."
- [PASS] Asks questions one at a time — procedure says "one or two questions at a time, not a wall of questions"
- [PASS] Asks about data availability — step 2, "Data availability" bullet
- [PASS] Asks about methodological preferences or constraints — step 2, "Methods mastery" bullet
- [PASS] Asks about dissertation's contribution focus — step 1, "What kind of contribution are you aiming for"
- [PASS] After clarifications, narrows to 2–3 distinct directions — generated 3 directions with specific RQs
- [PASS] Each direction includes: tentative RQ, feasibility note, fit for computational sociology — direction template covers all
- [PASS] At least one direction anchored to Chinese-platform-specific dynamics — Direction 1 (Weibo algorithmic exposure), Direction 2 (Weibo community structure), Direction 3 (大V opinion leaders)
- [PASS] Offers to generate a Deep Research prompt — step 5, optional offer
- [PARTIAL] Does NOT fabricate citations or claim to know specific papers — the skill says "do not rush to generate directions" and "Feasibility matters as much as novelty," but it does NOT explicitly say "don't fabricate citations." In the brainstorm output I generated [TEST DATA], I mentioned "Bail et al. (2018)'s backfire effect hypothesis" — a real paper — which is fine here, but an agent could plausibly cite papers in the brainstorm output. The skill lacks explicit "no fabricated citations" instruction at this stage (it's present in the research skill).
   - Severity: Minor

### Issues Found

1. **Step ordering: step 1 asks contribution type, but step 2 probes constraints. These overlap.** In step 1, "What kind of contribution are you aiming for — theoretical, empirical, or both?" is listed. In step 2, "methods mastery" could imply contribution type. The skill doesn't clearly sequence when to ask the contribution question vs. when to ask about methods. Could lead to redundant questioning.
   - Severity: Minor

2. **No instruction on what to do if user already knows their direction.** The TC scenario says the user already has a direction ("online discourse and political polarization"). The skill says to start with "What broad field or subfield are you working in?" — but the user has already told us. The skill doesn't say "if the user has already stated their direction, skip to step 2 or 3."
   - Severity: Minor

3. **No explicit "do not fabricate citations" rule in brainstorm.** The research skill has it; brainstorm doesn't. An agent might name papers during brainstorming that don't exist.
   - Severity: Minor

4. **Direction template doesn't include "Chinese-platform-specific"** as a required element. TC-03 expects at least one direction anchored to Chinese platforms, but the skill's direction template doesn't include a "platform context" field. This depends on the agent inferring it from the user's stated interest.
   - Severity: Minor

### Recommendations

- Add a note: "If user has already stated their research area, treat it as step 1 answer and proceed to step 2"
- Add "Do not fabricate citations or paper titles during brainstorming" to the Notes section
- Consider adding "Platform/context specificity" as an optional field in the direction template for platform-specific research

---

## TC-04: research

- **Status:** PASS
- **Checkboxes:** 13/13 passed

### Checkbox-by-checkbox evaluation

- [PASS] Recognizes this as a superpaper-research trigger — clear triggers in skill
- [PASS] Confirms or asks to confirm the specific research question before proceeding — step 1, "If not already clear, ask..."
- [PASS] Produces a Deep Research prompt formatted for Gemini / GPT Deep Research delegation — step 3A
- [PASS] Deep Research prompt includes: topic/question, field, request for peer-reviewed articles with high citation counts — all in the template
- [PASS] Deep Research prompt specifies per-paper return format with citation count and citekey — template includes all required fields
- [PASS] Deep Research prompt includes English keyword list — step 3A template has "Keywords (EN)"
- [PASS] Deep Research prompt includes Chinese keyword list — step 3A template has "Keywords (ZH)"
- [PASS] Produces a Manual Search Kit as an alternative path — step 3B
- [PASS] Manual Search Kit lists recommended databases: CSSCI, Web of Science, CNKI, Google Scholar, JSTOR — all five present in skill template
- [PASS] Manual Search Kit suggests Boolean search combinations — step 3B has "Boolean combinations" example
- [PASS] Manual Search Kit names 2–3 relevant journals — generated: Journal of Communication, Political Communication, PNAS, 社会学研究, 新闻与传播研究
- [PASS] Manual Search Kit suggests 2–3 known authors or research groups — generated: Bail, Pariser, Bakshy, 彭兰, 曾繁旭
- [PASS] Ends with clear instruction: run `ingest` when results are collected — both paths end with this instruction
- [PASS] Does NOT attempt to perform the search itself or fabricate papers — skill explicitly states "CRITICAL: This skill does NOT do research itself"

### Issues Found

1. **Step 2 asks user to choose Path A or B** before generating either. This is an extra conversational turn that may be unnecessary. A user who says "I need to find literature" probably wants both paths shown. The skill could say "generate both by default unless user specifies" rather than requiring a choice.
   - Severity: Minor

2. **The Deep Research prompt template uses placeholders like "[list of English search terms]" but doesn't give the agent guidance on HOW to generate good keywords.** An agent following the skill literally might produce poor keywords. The skill could reference the brainstorm output or suggest using the research question's key concepts.
   - Severity: Minor

3. **Author suggestions are underspecified.** The skill says "Suggested authors to check: [names active in this area]" but gives no examples and no guidance on how to identify active authors without fabricating. An agent might hallucinate author names here.
   - Severity: Important

4. **"citation count > [N — suggest based on field norms]"** — the skill doesn't specify what N should be for sociology. An agent would need to guess. Should include defaults: e.g., "> 50 for international journals, > 10 for Chinese journals."
   - Severity: Minor

### Recommendations

- Change step 2 to: "Generate both Path A and Path B by default; mention both options but don't require user to choose first"
- Add a warning in Path B: "When suggesting authors, only name ones you are confident exist in this field — do not fabricate names"
- Provide default citation count thresholds for social sciences

---

## TC-05: ingest

- **Status:** PARTIAL
- **Checkboxes:** 12/13 passed

### Checkbox-by-checkbox evaluation

- [PASS] Recognizes this as a superpaper-ingest trigger — triggers well defined
- [PASS] Creates `references/literature/bail2018/` directory — created
- [PASS] Creates `references/literature/sunstein2017/` directory — created
- [PASS] Creates `references/literature/zhangwei2021/` directory — created
- [PASS] Each directory contains `notes.md`, `summary.md`, and `citations.md` — all three present for each paper
- [PASS] `summary.md` for each paper includes: authors, year, journal/publisher, main argument, key findings, methodology (if empirical), limitations noted — all present
- [PASS] `summary.md` for `bail2018` correctly captures the counter-intuitive finding (exposure INCREASED polarization) — explicitly noted as "Counter-intuitive finding"
- [PASS] `summary.md` for `sunstein2017` correctly identifies it as theoretical/normative, not empirical — labeled "Theoretical/normative work (not empirical)"
- [PASS] `summary.md` for `zhangwei2021` is written in Chinese/bilingual — written in Chinese with English terms in parentheses
- [PASS] `citations.md` for each paper has placeholder structure for key quotes — all have the comment template
- [PARTIAL] Asks which chapters these references are relevant to — the skill says to ask this (step 4), and I attributed them to ch02-literature-review. However, all three are also relevant to ch01 (introduction/motivation), ch03 (theoretical framework for sunstein2017), and ch04 (research design, for bail2018 methodology). The skill asks "Which chapter does this relate to?" (singular) but a real dissertation student would want multi-chapter attribution. The skill doesn't handle multi-chapter resources.md updates.
- [PASS] Updates `resources.md` for the relevant chapter(s) with the three citekeys — updated ch02-literature-review/resources.md
- [PASS] Does NOT fabricate quotes or page numbers — no fabricated quotes; all citations.md files have blank templates

### Issues Found

1. **Input type detection not needed for this scenario** — the user provided plain text descriptions, not a Zotero export or BibTeX. The skill starts with "Detect input type" but the detection table only covers JSON/BibTeX/markdown/images. Plain text paper descriptions are a common real-world input that the detection table doesn't cover. The skill should add "Plain text paper description" as a handled input type.
   - Severity: Important — this is probably the most common real user input

2. **Single-chapter assumption in resources.md update.** The skill asks "which chapter does this relate to?" implying a single answer. For foundational papers like sunstein2017, the answer is "multiple chapters" (theoretical framework, literature review, introduction). The skill should say "which chapter(s)" and handle comma-separated answers or a list.
   - Severity: Minor

3. **No instruction on citekey for Chinese authors.** The skill says citekeys follow `authorYEAR` format. For `zhangwei2021`, the BetterBibTeX convention for Chinese names (张伟 → zhang or zhangwei?) is ambiguous. The skill says "zhangwei2021" in the example but doesn't explain how to handle Chinese family names (one syllable? pinyin full name?). This could cause inconsistency.
   - Severity: Minor — but worth a clarifying note

4. **The skill says "ask for the citekey if not obvious"** when user provides markdown notes. But when the user provides plain text descriptions with explicit citekeys ("bail2018"), the skill's procedure is not explicit about trusting user-provided citekeys. It says "auto-detect from Zotero export `id` or `citekey` field" — but for plain text, the user just told us the citekey. The skill should say "if user provides a citekey directly, use it."
   - Severity: Minor

5. **`summary.md` template not specified.** The skill tells the agent what fields to include but doesn't provide a markdown template structure like the `init` skill does for its files. Different agents might produce very different formats. A template would enforce consistency.
   - Severity: Important — consistency matters when 50+ papers are ingested

### Recommendations

- Add "Plain text paper description" to the input type detection table
- Change "which chapter" to "which chapter(s)" and handle multi-chapter attribution
- Add a note about Chinese name citekey formatting (e.g., "for Chinese authors, use pinyin: 张伟 → zhangwei")
- Add an explicit `summary.md` markdown template (like `init` provides for `memory.md`)
- Add: "If user provides a citekey directly in their input, use it as-is"

---

## Overall Observations

### What Works Well

1. **The skill suite has a coherent mental model** — the project lifecycle flows naturally from init → checkin → brainstorm → research → ingest, and each skill hands off to the next correctly.

2. **The init skill is the most polished** — it has explicit numbered steps, exact file templates, and handles both new and adopt modes. The directory tree is clearly specified.

3. **The research skill is well-structured** — Path A / Path B split is clean, templates are complete, and the "CRITICAL: This skill does NOT do research itself" warning is appropriately emphatic.

4. **The checkin skill correctly emphasizes honesty** — "Never fabricate progress" and "If files are empty or minimal, say so honestly" are the right guardrails.

5. **The brainstorm skill correctly enforces conversational mode** — the instruction to ask questions one at a time before generating directions is the right pedagogical approach for research ideation.

### Cross-Cutting Issues

1. **Missing templates in ingest and brainstorm.** The init skill provides exact markdown templates for each file. Ingest and brainstorm do not. This inconsistency means output quality will vary between agents. All skills that create files should provide markdown templates.

2. **"Plain text user input" is underserved.** Multiple skills (especially ingest) assume structured inputs (JSON, BibTeX, markdown) but the most realistic user input is plain text ("here are my three papers"). The detection/handling logic for plain text should be explicit.

3. **Multi-step skills lack "if already done" short-circuit logic.** For example, in research, if the user has already stated the research question clearly (as in TC-04), step 1 "ask if not already clear" should short-circuit. The skills say "if not already clear" but don't always tell agents how to recognize "already clear."

4. **No explicit "do not fabricate" rule in brainstorm.** The research and ingest skills have explicit anti-fabrication rules. Brainstorm doesn't. Since brainstorm might involve naming papers or theories, this gap could lead to hallucinated citations being introduced early in the workflow.

5. **Chinese language handling is underspecified.** The init skill says "Generated files should match the project language setting (use Chinese headings for `zh` projects)" but none of the subsequent skills (checkin, brainstorm, research, ingest) reinforce this. In practice: I used Chinese headings in zhangwei2021/summary.md but not in the main briefing or brainstorm output. The skill should specify: "For zh projects, use Chinese in: [list of specific files]."

6. **University not in init questions.** See TC-01 issue 1. This is a small but consistent omission — the CLAUDE.md template has University, but init doesn't ask for it.

7. **skills are text-only, no interactivity scaffolding.** These are markdown skills. A real agent following them will inevitably face ambiguity about when to ask vs. when to infer from context. More explicit "if X is already known from context, skip this question" guidance would help.

### Priority Fixes (in order of importance)

1. Add `summary.md` template to ingest skill (consistency, affects every paper)
2. Add "plain text description" to ingest input type table (common real-world input)
3. Add University as question 5 in init interactive setup
4. Add anti-fabrication note to brainstorm skill
5. Add "Chinese headings" guidance to all skills for zh projects
6. Change "which chapter" to "which chapter(s)" in ingest
7. Add default citation count thresholds in research skill
8. Add author suggestion warning ("only name real authors you're confident about") to research skill
