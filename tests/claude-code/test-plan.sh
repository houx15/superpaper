#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
source "$SCRIPT_DIR/test-helpers.sh"

echo "=== Test: plan skill ==="

SKILL_FILE="$SCRIPT_DIR/../../skills/plan/SKILL.md"

if [ ! -f "$SKILL_FILE" ]; then
    echo "  FAIL: Skill file does not exist at $SKILL_FILE"
    exit 1
fi

output=$(cat "$SKILL_FILE")

# --- Frontmatter ---
assert_contains "$output" "name: superpaper-plan" "Has correct skill name"
assert_contains "$output" "description:" "Has description field"

# --- Mentions milestones ---
assert_contains "$output" "milestone\|Milestone" "Mentions milestones"

# --- Mentions deadlines ---
assert_contains "$output" "deadline\|Deadline" "Mentions deadlines"

# --- Mentions backward planning from deadline ---
assert_contains "$output" "backward\|back.*from\|work.*back\|backward planning" "Mentions backward planning from deadline"

# --- Outputs meta/plan.md ---
assert_contains "$output" "meta/plan.md" "Outputs meta/plan.md"

# --- Mentions weekly goals ---
assert_contains "$output" "weekly\|Weekly\|weekly goal\|week" "Mentions weekly goals"

echo "=== All tests passed ==="
