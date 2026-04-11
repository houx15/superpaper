#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
source "$SCRIPT_DIR/test-helpers.sh"

echo "=== Test: lint skill ==="

SKILL_FILE="$SCRIPT_DIR/../../skills/lint/SKILL.md"

if [ ! -f "$SKILL_FILE" ]; then
    echo "  FAIL: Skill file does not exist at $SKILL_FILE"
    exit 1
fi

output=$(cat "$SKILL_FILE")

# --- Frontmatter ---
assert_contains "$output" "name: superpaper-lint" "Has correct skill name"
assert_contains "$output" "description:" "Has description field"

# --- Scans writings/ ---
assert_contains "$output" "writings/" "Scans writings/ directory"

# --- Detects unfilled markers ---
assert_contains "$output" "\[TODO\]" "Detects [TODO] markers"
assert_contains "$output" "\[CITE\]" "Detects [CITE] markers"
assert_contains "$output" "\[DATA\]" "Detects [DATA] markers"

# --- Cross-chapter contradictions ---
assert_contains "$output" "contradict\|Contradict\|contradiction\|Contradiction" "Checks cross-chapter contradictions"

# --- Stale references ---
assert_contains "$output" "stale\|Stale" "Checks stale references"

# --- Orphaned citations ---
assert_contains "$output" "orphan\|Orphan" "Checks orphaned citations"

# --- Audit report output ---
assert_contains "$output" "audit report\|Audit Report\|audit\|Audit" "Outputs audit report"

# --- Severity levels ---
assert_contains "$output" "severity\|Severity\|Critical\|Warning\|Info" "Mentions severity levels"

# --- File locations ---
assert_contains "$output" "location\|Location\|file\|File" "Reports file locations for issues"

# --- Does NOT fix ---
assert_contains "$output" "does not fix\|does NOT fix\|not fix\|report\|Report" "Reports issues rather than fixing them"

echo "=== All tests passed ==="
