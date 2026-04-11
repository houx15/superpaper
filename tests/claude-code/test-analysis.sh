#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
source "$SCRIPT_DIR/test-helpers.sh"

echo "=== Test: analysis skill ==="

SKILL_FILE="$SCRIPT_DIR/../../skills/analysis/SKILL.md"

if [ ! -f "$SKILL_FILE" ]; then
    echo "  FAIL: Skill file does not exist at $SKILL_FILE"
    exit 1
fi

output=$(cat "$SKILL_FILE")

# --- Frontmatter ---
assert_contains "$output" "name: superpaper-analysis" "Has correct skill name"
assert_contains "$output" "description:" "Has description field"

# --- Generates analysis plan / formal spec ---
assert_contains "$output" "analysis plan\|analysis spec\|Analysis Plan\|Analysis Spec\|formal analysis" "Generates an analysis plan or formal spec"

# --- Model specification ---
assert_contains "$output" "model spec\|Model Spec\|variable\|Variable\|control\|Control\|method\|Method" "Mentions model specifications (variables, controls, methods)"

# --- Robustness checks ---
assert_contains "$output" "robustness\|Robustness" "Mentions robustness checks"
assert_contains "$output" "sensitivity\|alternative spec\|Sensitivity\|Alternative" "Mentions sensitivity analysis or alternative specifications"

# --- Ready-to-copy prompt for coding agent ---
assert_contains "$output" "ready-to-copy\|Ready-to-copy\|coding agent\|Coding Agent\|Claude Code\|Codex\|Cursor" "Generates ready-to-copy prompt for coding agent"

# --- Prompt contains expected structure ---
assert_contains "$output" "Project:" "Ready-to-copy prompt includes Project:"
assert_contains "$output" "Robustness" "Ready-to-copy prompt includes Robustness checks"

# --- Reproducibility and spec.md ---
assert_contains "$output" "reproducib\|Reproducib" "Emphasizes reproducibility"
assert_contains "$output" "spec.md" "Mentions spec.md for reproducibility"

# --- Chapter mapping ---
assert_contains "$output" "chapter\|Chapter\|section\|Section" "Tracks which analyses map to chapter sections"

echo "=== All tests passed ==="
