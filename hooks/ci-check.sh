#!/usr/bin/env bash
# Single source of truth for CI/code-quality checks.
# Invoked locally by hooks/pre-push (blocking) and by .github/workflows/ci.yml
# (confirmation only).
set -e

echo "ci-check: running shell linter..."

SHELL_FILES=$(find . -name "*.sh" -not -path "./.git/*" 2>/dev/null)

if command -v shellcheck >/dev/null 2>&1; then
    if [ -n "$SHELL_FILES" ]; then
        # shellcheck disable=SC2086
        shellcheck $SHELL_FILES
        echo "shellcheck: passed."
    else
        echo "shellcheck: no .sh files found."
    fi
else
    echo "ci-check: shellcheck not installed — skipping shell linting."
    echo "  Install from: https://www.shellcheck.net/"
fi

echo "ci-check passed."
