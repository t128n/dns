#!/usr/bin/env bash
# Keeps one "DNS Drift Detected" issue: opened or updated on drift, closed when resolved.
set -euo pipefail

title="DNS Drift Detected"
run_url="$GITHUB_SERVER_URL/$GH_REPO/actions/runs/$GITHUB_RUN_ID"
issue=$(gh issue list --state open --limit 100 --json number,title \
  --jq "map(select(.title == \"$title\"))[0].number // empty")

if [[ "$CORRECTIONS" == "0" ]]; then
  if [[ -n "$issue" ]]; then
    gh issue close "$issue" --comment "No drift in the latest check: $run_url"
  fi
  exit 0
fi

body="${RUNNER_TEMP:?}/issue.md"
{
  echo "The live zone differs from \`main\` by $CORRECTIONS corrections. [Workflow run]($run_url)"
  echo
  echo '```'
  cat "$PREVIEW_FILE"
  echo '```'
} > "$body"

if [[ -n "$issue" ]]; then
  gh issue comment "$issue" --body-file "$body"
else
  gh issue create --title "$title" --assignee "$GITHUB_REPOSITORY_OWNER" --body-file "$body"
fi
