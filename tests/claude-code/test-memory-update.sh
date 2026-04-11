#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
source "$SCRIPT_DIR/test-helpers.sh"

echo "=== Test: memory-update skill ==="

SKILL_FILE="$SCRIPT_DIR/../../skills/memory-update/SKILL.md"

if [ ! -f "$SKILL_FILE" ]; then
    echo "  FAIL: Skill file does not exist at $SKILL_FILE"
    exit 1
fi

output=$(cat "$SKILL_FILE")

# --- Frontmatter ---
assert_contains "$output" "name: superpaper-memory-update" "Has correct skill name"
assert_contains "$output" "description:" "Has description field"

# --- Updates meta/memory.md ---
assert_contains "$output" "meta/memory.md" "Updates meta/memory.md"

# --- Mentions Current Focus ---
assert_contains "$output" "Current Focus" "Mentions Current Focus section"

# --- Mentions Recent Decisions ---
assert_contains "$output" "Recent Decisions" "Mentions Recent Decisions section"

# --- Mentions Next Session ---
assert_contains "$output" "Next Session" "Mentions Next Session section"

# --- Updates status.md files ---
assert_contains "$output" "status.md" "Updates status.md files"

# --- End of session trigger ---
assert_contains "$output" "end.*session\|session.*end\|End of session\|end of every session" "Mentions end-of-session trigger"

echo "=== All tests passed ==="
