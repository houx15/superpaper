#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
source "$SCRIPT_DIR/test-helpers.sh"

echo "=== Test: using-superpaper skill ==="

SKILL_FILE="$SCRIPT_DIR/../../skills/using-superpaper/SKILL.md"

if [ ! -f "$SKILL_FILE" ]; then
    echo "  FAIL: Skill file does not exist at $SKILL_FILE"
    exit 1
fi

output=$(cat "$SKILL_FILE")

# Frontmatter
assert_contains "$output" "name: using-superpaper" "Has correct skill name"
assert_contains "$output" "description:" "Has description field"

# All 16 skills referenced
assert_contains "$output" "superpaper-init" "References init skill"
assert_contains "$output" "superpaper-checkin" "References checkin skill"
assert_contains "$output" "superpaper-brainstorm" "References brainstorm skill"
assert_contains "$output" "superpaper-setup-style" "References setup-style skill"
assert_contains "$output" "superpaper-plan" "References plan skill"
assert_contains "$output" "superpaper-outline" "References outline skill"
assert_contains "$output" "superpaper-research" "References research skill"
assert_contains "$output" "superpaper-ingest" "References ingest skill"
assert_contains "$output" "superpaper-data-explore" "References data-explore skill"
assert_contains "$output" "superpaper-analysis" "References analysis skill"
assert_contains "$output" "superpaper-draft" "References draft skill"
assert_contains "$output" "superpaper-review" "References review skill"
assert_contains "$output" "superpaper-memory-update" "References memory-update skill"
assert_contains "$output" "superpaper-lint" "References lint skill"
assert_contains "$output" "superpaper-export" "References export skill"

# Four roles
assert_contains "$output" "Project Manager" "Has Project Manager role"
assert_contains "$output" "Research Facilitator" "Has Research Facilitator role"
assert_contains "$output" "Writing Assistant" "Has Writing Assistant role"
assert_contains "$output" "Quality Assurance" "Has Quality Assurance role"

# Role boundaries
assert_contains "$output" "ready-to-copy prompt" "Mentions delegation via ready-to-copy prompts"
assert_contains "$output" "does NOT" "States what SuperPaper does NOT do"

# Platform references
assert_contains "$output" "codex-tools.md" "References codex tools mapping"
assert_contains "$output" "copilot-tools.md" "References copilot tools mapping"
assert_contains "$output" "gemini-tools.md" "References gemini tools mapping"

echo "=== All tests passed ==="
