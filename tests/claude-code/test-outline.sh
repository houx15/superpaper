#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
source "$SCRIPT_DIR/test-helpers.sh"

echo "=== Test: outline skill ==="

SKILL_FILE="$SCRIPT_DIR/../../skills/outline/SKILL.md"

if [ ! -f "$SKILL_FILE" ]; then
    echo "  FAIL: Skill file does not exist at $SKILL_FILE"
    exit 1
fi

output=$(cat "$SKILL_FILE")

# --- Frontmatter ---
assert_contains "$output" "name: superpaper-outline" "Has correct skill name"
assert_contains "$output" "description:" "Has description field"

# --- Input: reads resources.md ---
assert_contains "$output" "resources.md" "Reads resources.md for available references"

# --- Input: reads reference summaries ---
assert_contains "$output" "summary.md\|references/literature" "Reads reference summaries from references/literature"

# --- Output: outline.md ---
assert_contains "$output" "outline.md" "Outputs outline.md"

# --- Argument chain / thesis ---
assert_contains "$output" "argument chain\|argument\|Argument\|thesis\|Thesis\|main claim\|Main claim" "Mentions argument chain or thesis"

# --- Evidence map ---
assert_contains "$output" "evidence map\|evidence\|Evidence\|evidence map" "Mentions evidence map"

# --- Claim / evidence / source structure ---
assert_contains "$output" "claim\|Claim" "Mentions claim structure"
assert_contains "$output" "evidence\|Evidence" "Mentions evidence structure"
assert_contains "$output" "citekey\|source\|Source\|citation\|Citation" "Mentions source/citekey structure"

# --- [TODO] markers for missing pieces ---
assert_contains "$output" "\[TODO\]" "Uses [TODO] markers for missing evidence"

# --- Logic chain connecting sections ---
assert_contains "$output" "logic chain\|Logic chain\|logic\|Logic\|connect\|Connect\|lead\|Lead\|transition\|Transition" "Mentions logic chain connecting sections"

# --- Grounded in available evidence ---
assert_contains "$output" "available\|Available\|grounded\|Grounded\|support\|Support\|insufficient\|Insufficient" "Grounds outline in available evidence"

echo "=== All tests passed ==="
