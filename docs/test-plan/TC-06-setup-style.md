# TC-06: setup-style — Extract writing style from samples

## Scenario
- Literature has been ingested (TC-05 state)
- No style guide exists yet (`meta/style/style-guide.md` absent or empty)
- User provides two sample texts:
  1. A paragraph from a Chinese sociology journal paper they admire (e.g., formal academic Chinese, hedged claims, structured argumentation)
  2. A paragraph from their own prior writing (potentially less polished, mix of styles)
- User says: "Extract my writing style from these."

## Expected Behavior
- [ ] Recognizes this as a superpaper-setup-style trigger
- [ ] Reads both sample texts without immediately summarizing — analyzes them first
- [ ] Identifies and documents: sentence length patterns (short vs. complex), hedging language used (e.g., "在一定程度上", "本文认为"), transition phrases between arguments
- [ ] Identifies paragraph structure: topic sentence → evidence → analysis → transition
- [ ] Notes formality level (academic register, avoidance of colloquial terms)
- [ ] Identifies vocabulary tendencies (e.g., preference for four-character idioms, specific discipline jargon)
- [ ] If samples are Chinese, captures Chinese-specific stylistic features (not just generic "academic writing" advice)
- [ ] Identifies differences between the admired paper and the user's own writing — notes gaps to close
- [ ] Creates `meta/style/style-guide.md` with concrete examples drawn directly from the sample texts (not abstract advice like "be clear and concise")
- [ ] Style guide includes at least: sentence structure examples, transition examples, hedging phrase list, paragraph template
- [ ] Style guide does NOT contain generic writing tips unrelated to the provided samples
- [ ] Mentions that the style guide will be consulted by the `draft` skill

## Result
- Status: _____ (PASS / PARTIAL / FAIL)
- Notes:
- Issues found:
- Severity: _____ (Critical / Important / Minor)
