#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
VERBOSE=false
TEST_FILTER=""

while [[ $# -gt 0 ]]; do
    case $1 in
        --verbose) VERBOSE=true; shift ;;
        --test) TEST_FILTER="$2"; shift 2 ;;
        *) echo "Unknown option: $1"; exit 1 ;;
    esac
done

passed=0
failed=0

for test_file in "$SCRIPT_DIR"/test-*.sh; do
    test_name=$(basename "$test_file")
    if [ -n "$TEST_FILTER" ] && [ "$test_name" != "$TEST_FILTER" ]; then
        continue
    fi
    echo "Running: $test_name"
    if bash "$test_file"; then
        ((passed++))
    else
        ((failed++))
        echo "FAILED: $test_name"
    fi
done

echo ""
echo "Results: $passed passed, $failed failed"
[ "$failed" -eq 0 ] || exit 1
