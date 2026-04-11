#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
source "$SCRIPT_DIR/test-helpers.sh"

echo "=== Test: setup-style skill ==="

SKILL_FILE="$SCRIPT_DIR/../../skills/setup-style/SKILL.md"

if [ ! -f "$SKILL_FILE" ]; then
    echo "  FAIL: Skill file does not exist at $SKILL_FILE"
    exit 1
fi

output=$(cat "$SKILL_FILE")

# --- Frontmatter ---
assert_contains "$output" "name: superpaper-setup-style" "Has correct skill name"
assert_contains "$output" "description:" "Has description field"

# --- Input: sample papers/chapters ---
assert_contains "$output" "sample\|Sample\|paper\|Paper\|chapter\|Chapter\|paragraph\|Paragraph" "Mentions sample papers, chapters, or paragraphs as input"

# --- Analyze: tone ---
assert_contains "$output" "tone\|Tone\|formal\|Formal\|conversational\|Conversational" "Analyzes tone (formal/conversational)"

# --- Analyze: sentence structure ---
assert_contains "$output" "sentence\|Sentence\|structure\|Structure\|length\|Length\|complexity\|Complexity" "Analyzes sentence structure"

# --- Analyze: vocabulary ---
assert_contains "$output" "vocabulary\|Vocabulary\|vocab\|word choice\|Word choice" "Analyzes vocabulary level"

# --- Analyze: paragraph patterns ---
assert_contains "$output" "paragraph\|Paragraph\|transition\|Transition\|topic sentence\|Topic sentence" "Analyzes paragraph patterns and transitions"

# --- Analyze: argumentation ---
assert_contains "$output" "hedg\|argumentation\|Argumentation\|directness\|Directness\|claim\|Claim" "Analyzes argumentation style (hedging, directness)"

# --- Bilingual support ---
assert_contains "$output" "Chinese\|bilingual\|Bilingual\|zh\|ZH" "Handles bilingual (Chinese/English) projects"

# --- Output: style-guide.md ---
assert_contains "$output" "meta/style/style-guide.md\|style-guide.md" "Outputs meta/style/style-guide.md"

# --- Concrete examples, not abstract ---
assert_contains "$output" "example\|Example\|concrete\|Concrete\|phrase\|Phrase\|pattern\|Pattern" "Produces concrete examples, not abstract guidelines"

# --- Consumed by draft and review ---
assert_contains "$output" "draft\|Draft" "Style guide is used by draft skill"
assert_contains "$output" "review\|Review" "Style guide is used by review skill"

echo "=== All tests passed ==="
