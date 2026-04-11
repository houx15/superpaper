#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
source "$SCRIPT_DIR/test-helpers.sh"

echo "=== Test: review skill ==="

SKILL_FILE="$SCRIPT_DIR/../../skills/review/SKILL.md"

if [ ! -f "$SKILL_FILE" ]; then
    echo "  FAIL: Skill file does not exist at $SKILL_FILE"
    exit 1
fi

output=$(cat "$SKILL_FILE")

# --- Frontmatter ---
assert_contains "$output" "name: superpaper-review" "Has correct skill name"
assert_contains "$output" "description:" "Has description field"

# --- Reads draft.md ---
assert_contains "$output" "draft.md" "Reads draft.md"

# --- Checks logic flow ---
assert_contains "$output" "logic\|Logic\|argument\|Argument\|transition\|Transition" "Checks logic flow and argument structure"

# --- Checks citations ---
assert_contains "$output" "citation\|Citation\|cite\|Cite\|\[CITE\]" "Checks citations"

# --- Checks cross-chapter consistency ---
assert_contains "$output" "cross-chapter\|other chapter\|other draft\|contradict\|consistency\|Consistency" "Checks cross-chapter consistency"

# --- Checks style guide compliance ---
assert_contains "$output" "style-guide\|style guide\|style compliance\|Style\|meta/style" "Checks style guide compliance"

# --- Checks completeness (TODO/DATA markers) ---
assert_contains "$output" "\[TODO\]\|\[DATA\]" "Checks for remaining [TODO] or [DATA] markers"

# --- Mentions severity levels ---
assert_contains "$output" "Critical\|critical\|Important\|important\|Minor\|minor\|severity\|Severity" "Mentions severity levels for issues"

# --- Outputs to reviews/ directory ---
assert_contains "$output" "reviews/" "Outputs review notes to reviews/ directory"

# --- Date-stamped output file ---
assert_contains "$output" "YYYY-MM-DD\|review.md\|date\|Date\|[0-9]\{4\}-[0-9]\{2\}-[0-9]\{2\}" "Creates date-stamped review output file"

# --- Specific line-level suggestions ---
assert_contains "$output" "line\|Line\|specific\|Specific\|suggestion\|Suggestion" "Provides specific line-level suggestions"

# --- Summary assessment ---
assert_contains "$output" "summary\|Summary\|assessment\|Assessment" "Includes a summary assessment"

# --- Academic rigor ---
assert_contains "$output" "hedg\|evidence\|claim\|rigor\|Rigor\|proportional\|Academic" "Checks academic rigor and hedging"

# --- Suggests draft loop ---
assert_contains "$output" "draft\|Draft\|revise\|Revise\|loop\|Loop" "Suggests running draft to revise (draft-review loop)"

echo "=== All tests passed ==="
