#!/bin/bash
# validate-bash.sh — PreToolUse hook for the bash tool.
# Blocks any dbt command that targets production (--target prod).

INPUT=$(cat)

# Only the tool input matters; jq is not guaranteed on Windows, so match the raw JSON.
if echo "$INPUT" | grep -qiE 'dbt[^"]*--target[ =]+prod\b'; then
  echo "Blocked: direct production dbt runs (--target prod) are not allowed. Use the CI/CD pipeline to deploy to production." >&2
  exit 2
fi

exit 0
