#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
source "$SCRIPT_DIR/test-helpers.sh"

echo "=== Test: checkin skill ==="

SKILL_FILE="$SCRIPT_DIR/../../skills/checkin/SKILL.md"

if [ ! -f "$SKILL_FILE" ]; then
    echo "  FAIL: Skill file does not exist at $SKILL_FILE"
    exit 1
fi

output=$(cat "$SKILL_FILE")

# --- Frontmatter ---
assert_contains "$output" "name: superpaper-checkin" "Has correct skill name"
assert_contains "$output" "description:" "Has description field"

# --- Reads core memory files ---
assert_contains "$output" "meta/memory.md" "Reads meta/memory.md"
assert_contains "$output" "meta/progress.md" "Reads meta/progress.md"

# --- Reads per-chapter status files ---
assert_contains "$output" "writings/" "References writings/ directory"
assert_contains "$output" "status.md" "References chapter status files"

# --- Checks pending tasks ---
assert_contains "$output" "meta/tasks" "Checks meta/tasks/ for pending task suggestions"

# --- Outputs a status report / briefing ---
assert_contains "$output" "briefing\|status report\|Session Briefing\|Briefing" "Outputs a status report or briefing"

# --- Suggests next steps ---
assert_contains "$output" "next step\|Next Step\|Suggested Next\|suggest" "Suggests what to work on next"

# --- Handles missing memory.md ---
assert_contains "$output" "memory.md.*exist\|no.*memory.md\|doesn't.*exist\|doesn.t.*superpaper\|not.*superpaper\|init\|Init" "Handles case where memory.md doesn't exist"

# --- Asks user what to focus on ---
assert_contains "$output" "What would you like\|what.*work on\|focus on" "Asks user what to focus on"

echo "=== All tests passed ==="
