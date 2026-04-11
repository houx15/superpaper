#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
source "$SCRIPT_DIR/test-helpers.sh"

echo "=== Test: export skill ==="

SKILL_FILE="$SCRIPT_DIR/../../skills/export/SKILL.md"

if [ ! -f "$SKILL_FILE" ]; then
    echo "  FAIL: Skill file does not exist at $SKILL_FILE"
    exit 1
fi

output=$(cat "$SKILL_FILE")

# --- Frontmatter ---
assert_contains "$output" "name: superpaper-export" "Has correct skill name"
assert_contains "$output" "description:" "Has description field"

# --- Merges chapters in order ---
assert_contains "$output" "ch01\|ch0[0-9]\|chapter order\|chapter.*order\|order.*chapter" "Merges chapters in order"
assert_contains "$output" "merge\|Merge" "Merges chapter drafts"

# --- Citation formatting ---
assert_contains "$output" "citation\|Citation\|citekey\|Citekey" "Handles citation formatting"

# --- GB/T 7714 ---
assert_contains "$output" "GB/T 7714" "Mentions GB/T 7714 citation style"

# --- Front matter ---
assert_contains "$output" "front matter\|Front Matter\|front-matter\|title page\|Title page\|Title Page" "Mentions front matter / title page"
assert_contains "$output" "abstract\|Abstract" "Mentions abstract"
assert_contains "$output" "table of contents\|Table of Contents\|TOC\|toc" "Mentions table of contents"

# --- Output options ---
assert_contains "$output" "markdown\|Markdown" "Mentions markdown output option"
assert_contains "$output" "LaTeX\|latex" "Mentions LaTeX output option"
assert_contains "$output" "Word\|word\|\.docx\|docx" "Mentions Word output option"

# --- Warns about remaining markers before export ---
assert_contains "$output" "\[TODO\]\|\[CITE\]\|\[DATA\]\|unfilled\|remaining marker\|warning" "Flags remaining markers as warnings before export"

echo "=== All tests passed ==="
