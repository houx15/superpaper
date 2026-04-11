#!/usr/bin/env bash
# Test helpers for superpaper skill tests

assert_contains() {
    local output="$1" pattern="$2" name="$3"
    if echo "$output" | grep -q "$pattern"; then
        echo "  PASS: $name"
    else
        echo "  FAIL: $name — expected to find '$pattern'"
        exit 1
    fi
}

assert_not_contains() {
    local output="$1" pattern="$2" name="$3"
    if echo "$output" | grep -q "$pattern"; then
        echo "  FAIL: $name — expected NOT to find '$pattern'"
        exit 1
    else
        echo "  PASS: $name"
    fi
}

assert_count() {
    local output="$1" pattern="$2" expected="$3" name="$4"
    local actual
    actual=$(echo "$output" | grep -c "$pattern" || true)
    if [ "$actual" -eq "$expected" ]; then
        echo "  PASS: $name (count: $actual)"
    else
        echo "  FAIL: $name — expected $expected occurrences of '$pattern', got $actual"
        exit 1
    fi
}

run_claude() {
    local prompt="$1"
    local timeout="${2:-300}"
    timeout "$timeout" claude -p "$prompt" 2>/dev/null || true
}

create_test_project() {
    local dir
    dir=$(mktemp -d)
    cd "$dir"
    git init
    echo "# Test Project" > README.md
    git add . && git commit -m "init"
    echo "$dir"
}
