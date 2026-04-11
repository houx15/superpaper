#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
source "$SCRIPT_DIR/test-helpers.sh"

echo "=== Test: init skill ==="

SKILL_FILE="$SCRIPT_DIR/../../skills/init/SKILL.md"

if [ ! -f "$SKILL_FILE" ]; then
    echo "  FAIL: Skill file does not exist at $SKILL_FILE"
    exit 1
fi

output=$(cat "$SKILL_FILE")

# Frontmatter
assert_contains "$output" "name: superpaper-init" "Has correct skill name"
assert_contains "$output" "description:" "Has description field"

# Two modes
assert_contains "$output" "init new" "Mentions init new mode"
assert_contains "$output" "init adopt" "Mentions init adopt mode"

# Interactive setup questions
assert_contains "$output" "language" "Asks about paper language"
assert_contains "$output" "title" "Asks about paper title"
assert_contains "$output" "citation" "Asks about citation style"
assert_contains "$output" "chapter" "Asks about chapter structure"

# Citation style options
assert_contains "$output" "GB/T 7714" "Mentions GB/T 7714 citation style"

# meta/ files
assert_contains "$output" "memory.md" "Mentions memory.md"
assert_contains "$output" "progress.md" "Mentions progress.md"
assert_contains "$output" "milestones.md" "Mentions milestones.md"

# Project structure directories
assert_contains "$output" "writings/" "Mentions writings/ directory"
assert_contains "$output" "references/literature/" "Mentions references/literature/ directory"
assert_contains "$output" "references/results/" "Mentions references/results/ directory"

# Generated agent instruction files
assert_contains "$output" "CLAUDE.md" "Mentions CLAUDE.md generation"
assert_contains "$output" "AGENTS.md" "Mentions AGENTS.md generation"
assert_contains "$output" "GEMINI.md" "Mentions GEMINI.md generation"

# Git operations
assert_contains "$output" "git init" "Mentions git init"
assert_contains "$output" "git commit" "Mentions git commit"

# Adopt mode safety principle
assert_contains "$output" "never" "Adopt mode mentions never moving/deleting files"
assert_contains "$output" "confirmation" "Adopt mode requires confirmation before changes"

echo "=== All tests passed ==="
