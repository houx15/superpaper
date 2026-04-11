#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
source "$SCRIPT_DIR/test-helpers.sh"

echo "=== Test: data-explore skill ==="

SKILL_FILE="$SCRIPT_DIR/../../skills/data-explore/SKILL.md"

if [ ! -f "$SKILL_FILE" ]; then
    echo "  FAIL: Skill file does not exist at $SKILL_FILE"
    exit 1
fi

output=$(cat "$SKILL_FILE")

# --- Frontmatter ---
assert_contains "$output" "name: superpaper-data-explore" "Has correct skill name"
assert_contains "$output" "description:" "Has description field"

# --- Does NOT run code itself ---
assert_contains "$output" "does NOT\|does not\|Do not\|Do NOT\|never run\|not run" "States it does NOT run code itself"
assert_not_contains "$output" "run the analysis\|execute the code\|run this code" "Does not instruct to execute code directly"

# --- Generates analysis spec ---
assert_contains "$output" "analysis spec\|Analysis Spec\|spec" "Generates an analysis spec"

# --- Key questions to answer ---
assert_contains "$output" "question\|Question" "Mentions key questions to answer"

# --- Suggested exploration steps ---
assert_contains "$output" "distribution\|correlation\|outlier\|missing" "Mentions exploration steps (distributions, correlations, outliers, missing data)"

# --- Expected outputs ---
assert_contains "$output" "figure\|Figure\|summary table\|summary stat" "Mentions expected output formats (figures, summary tables)"

# --- Ready-to-copy prompt for coding agent ---
assert_contains "$output" "ready-to-copy\|Ready-to-copy\|coding agent\|Coding Agent\|Claude Code\|Codex\|Cursor" "Generates ready-to-copy prompt for coding agent"

# --- Prompt contains expected structure ---
assert_contains "$output" "Project:" "Ready-to-copy prompt includes Project:"
assert_contains "$output" "Dataset:\|Input data:" "Ready-to-copy prompt includes Dataset/Input data"
assert_contains "$output" "Expected output\|Expected Output" "Ready-to-copy prompt includes Expected output"

# --- References results directory ---
assert_contains "$output" "references/results/" "Mentions references/results/ directory"

# --- Ends at ingest ---
assert_contains "$output" "ingest\|Ingest" "Mentions ingest as next step"

echo "=== All tests passed ==="
