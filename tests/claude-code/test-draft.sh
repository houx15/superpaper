#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
source "$SCRIPT_DIR/test-helpers.sh"

echo "=== Test: draft skill ==="

SKILL_FILE="$SCRIPT_DIR/../../skills/draft/SKILL.md"

if [ ! -f "$SKILL_FILE" ]; then
    echo "  FAIL: Skill file does not exist at $SKILL_FILE"
    exit 1
fi

output=$(cat "$SKILL_FILE")

# --- Frontmatter ---
assert_contains "$output" "name: superpaper-draft" "Has correct skill name"
assert_contains "$output" "description:" "Has description field"

# --- Reads outline.md ---
assert_contains "$output" "outline.md" "Reads outline.md"

# --- Reads resources.md ---
assert_contains "$output" "resources.md" "Reads resources.md"

# --- Reads style guide ---
assert_contains "$output" "style-guide.md\|style guide\|style/\|meta/style" "Reads style guide"

# --- Outputs draft.md ---
assert_contains "$output" "draft.md" "Outputs draft.md"

# --- Uses [TODO] marker ---
assert_contains "$output" "\[TODO\]" "Uses [TODO] marker for missing content"

# --- Uses [CITE] marker ---
assert_contains "$output" "\[CITE\]" "Uses [CITE] marker for citations needed"

# --- Uses [DATA] marker ---
assert_contains "$output" "\[DATA\]" "Uses [DATA] marker for data/results references needed"

# --- Respects human edits ---
assert_contains "$output" "human edit\|overwrite\|never overwrite\|existing draft\|Reads existing\|read.*draft\|existing.*draft" "Reads existing draft and respects human edits"

# --- Structurally complete ---
assert_contains "$output" "structurally complete\|placeholder\|missing section\|Structurally complete\|missing.*section\|placeholder.*header" "Missing sections get placeholder headers"

# --- Follows style guide from samples ---
assert_contains "$output" "style\|Style" "Follows style guide"

# --- References literature summaries ---
assert_contains "$output" "references/literature\|literature/\|summary.md\|citekey" "Reads literature reference summaries"

# --- References results summaries ---
assert_contains "$output" "references/results\|results/\|results.*summary\|DATA.*reference" "Reads results reference summaries"

# --- Can work on section or full chapter ---
assert_contains "$output" "section\|Section\|chapter\|Chapter" "Can work on a single section or full chapter"

# --- Updates status.md ---
assert_contains "$output" "status.md" "Updates status.md after drafting"

# --- Shorter is better ---
assert_contains "$output" "concise\|shorter\|Shorter\|brief\|academic writing" "Encourages concise academic writing"

echo "=== All tests passed ==="
