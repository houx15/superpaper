#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
source "$SCRIPT_DIR/test-helpers.sh"

echo "=== Test: research skill ==="

SKILL_FILE="$SCRIPT_DIR/../../skills/research/SKILL.md"

if [ ! -f "$SKILL_FILE" ]; then
    echo "  FAIL: Skill file does not exist at $SKILL_FILE"
    exit 1
fi

output=$(cat "$SKILL_FILE")

# --- Frontmatter ---
assert_contains "$output" "name: superpaper-research" "Has correct skill name"
assert_contains "$output" "description:" "Has description field"

# --- Two paths ---
assert_contains "$output" "Path A\|Path B\|delegated\|Delegated\|manual\|Manual" "Has two paths (delegated + manual)"

# --- Path A: Delegated Deep Research ---
assert_contains "$output" "Gemini\|GPT" "Mentions Gemini or GPT Deep Research"
assert_contains "$output" "ready-to-copy\|copy.*prompt\|copyable" "Mentions ready-to-copy prompt"

# --- Path B: Manual Search Kit ---
assert_contains "$output" "CSSCI\|Web of Science\|CNKI\|JSTOR\|Google Scholar" "Mentions academic databases"

# --- Keywords in both languages ---
assert_contains "$output" "English\|EN\|english" "Mentions English keywords"
assert_contains "$output" "Chinese\|ZH\|chinese" "Mentions Chinese keywords"

# --- Filter criteria ---
assert_contains "$output" "peer-reviewed\|peer reviewed" "Mentions peer-reviewed filter"
assert_contains "$output" "citation count\|Citation count\|citation" "Mentions citation count"

# --- Citekey ---
assert_contains "$output" "citekey\|Citekey\|CiteKey\|cite key" "Mentions citekey format"

# --- Ends at ingest ---
assert_contains "$output" "ingest\|Ingest" "Ends at ingest step"

echo "=== All tests passed ==="
