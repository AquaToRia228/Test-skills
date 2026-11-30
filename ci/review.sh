#!/usr/bin/env bash
# CI review step. Key exam points:
#   -p / --print          -> non-interactive: prints result and exits (no hang)
#   --output-format json  -> machine-parseable output
#   --json-schema         -> enforce the findings structure for inline PR comments
#   CLAUDE.md + .claude/rules give the CI run its project context automatically.
set -euo pipefail

PREVIOUS_FINDINGS="${PREVIOUS_FINDINGS:-none}"

claude -p "Review the changes in this pull request (git diff origin/main...HEAD).
Report only bugs, security issues and convention violations.
Previous review findings: ${PREVIOUS_FINDINGS}
Report ONLY new or still-unaddressed issues, to avoid duplicate PR comments." \
  --output-format json \
  --json-schema "$(cat ci/review-schema.json)" \
  > review-findings.json

echo "Findings written to review-findings.json"
