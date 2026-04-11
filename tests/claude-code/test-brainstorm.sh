#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
source "$SCRIPT_DIR/test-helpers.sh"

echo "=== Test: brainstorm skill ==="

SKILL_FILE="$SCRIPT_DIR/../../skills/brainstorm/SKILL.md"

if [ ! -f "$SKILL_FILE" ]; then
    echo "  FAIL: Skill file does not exist at $SKILL_FILE"
    exit 1
fi

output=$(cat "$SKILL_FILE")

# --- Frontmatter ---
assert_contains "$output" "name: superpaper-brainstorm" "Has correct skill name"
assert_contains "$output" "description:" "Has description field"

# --- Conversational exploration ---
assert_contains "$output" "conversational\|conversation\|ask\|Ask" "Is conversational — asks questions"

# --- Asks about interests / field gaps ---
assert_contains "$output" "interest\|field\|gap\|Gap" "Asks about interests or field gaps"

# --- Research directions output ---
assert_contains "$output" "research direction\|Research direction\|directions\|Direction" "Produces research directions"

# --- Feasibility assessment ---
assert_contains "$output" "feasib\|Feasib" "Assesses feasibility of directions"

# --- Deep Research delegation ---
assert_contains "$output" "Deep Research\|deep research" "Mentions Deep Research delegation"

# --- This is about research topics, NOT software features ---
assert_contains "$output" "research topic\|research question\|Research question\|topic\|Topic" "Scoped to research topics"

# --- Narrowing broad interests ---
assert_contains "$output" "narrow\|specific\|Narrow\|Specific" "Helps narrow broad interests into specific questions"

echo "=== All tests passed ==="
