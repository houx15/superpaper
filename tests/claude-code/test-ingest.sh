#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
source "$SCRIPT_DIR/test-helpers.sh"

echo "=== Test: ingest skill ==="

SKILL_FILE="$SCRIPT_DIR/../../skills/ingest/SKILL.md"

if [ ! -f "$SKILL_FILE" ]; then
    echo "  FAIL: Skill file does not exist at $SKILL_FILE"
    exit 1
fi

output=$(cat "$SKILL_FILE")

# --- Frontmatter ---
assert_contains "$output" "name: superpaper-ingest" "Has correct skill name"
assert_contains "$output" "description:" "Has description field"

# --- Handles Zotero / CSL-JSON ---
assert_contains "$output" "Zotero\|CSL.JSON\|BetterBibTeX\|csl-json\|CSL" "Handles Zotero/CSL-JSON input"

# --- Creates references/literature/<citekey>/ ---
assert_contains "$output" "references/literature" "Creates references/literature/<citekey>/ directory"

# --- Creates notes.md ---
assert_contains "$output" "notes.md" "Creates notes.md"

# --- Creates summary.md ---
assert_contains "$output" "summary.md" "Creates summary.md"

# --- Creates citations.md ---
assert_contains "$output" "citations.md" "Creates citations.md"

# --- Handles results ---
assert_contains "$output" "results\|result\|figure\|Figure" "Handles results/figures"

# --- Updates resources.md ---
assert_contains "$output" "resources.md" "Updates resources.md"

echo "=== All tests passed ==="
