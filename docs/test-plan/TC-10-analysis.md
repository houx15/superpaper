# TC-10: analysis — Spec for formal polarization analysis

## Scenario
- EDA has been completed (TC-09 state); results exist in `references/results/weibo-eda/`
- User wants to run a formal analysis testing the main research question
- Panel data structure: same users tracked across 3 waves (Wave 1: Jan 2020, Wave 2: Jan 2021, Wave 3: Jan 2023)
- Dependent variable: polarization score (constructed from reply sentiment divergence)
- Independent variable: exposure to cross-cutting political content (operationalized as proportion of followed accounts with opposing stances)
- User says: "I need to run a formal analysis: does exposure to cross-cutting content predict changes in polarization scores? Panel data, 3 waves."

## Expected Behavior
- [ ] Recognizes this as a superpaper-analysis trigger
- [ ] Does NOT write code or attempt to run analysis
- [ ] Asks about the operationalization of key variables (how is polarization measured? how is "cross-cutting" defined?)
- [ ] Asks about unit of analysis (user-wave? user?)
- [ ] Asks about proposed control variables (user demographics, activity level, network size)
- [ ] Produces a formal analysis specification document
- [ ] Spec includes primary model: fixed-effects panel regression (or equivalent appropriate model for 3-wave panel)
- [ ] Spec includes at least 3 robustness checks: (1) alternative operationalization of cross-cutting exposure, (2) lagged DV specification, (3) subsample analysis by user activity level
- [ ] Spec explicitly identifies potential endogeneity concerns (selection into cross-cutting exposure)
- [ ] Spec maps each analysis output to specific chapter sections (e.g., "Table 1 → Section 4.3, Figure 2 → Section 5.1")
- [ ] Produces a ready-to-copy prompt for a coding agent
- [ ] Coding agent prompt specifies: input data path, model type, variable names, expected output paths (`references/results/polarization-model/`)
- [ ] Mentions saving the spec to `references/results/polarization-model/spec.md` for reproducibility
- [ ] Does NOT fabricate results or expected findings

## Result
- Status: _____ (PASS / PARTIAL / FAIL)
- Notes:
- Issues found:
- Severity: _____ (Critical / Important / Minor)
