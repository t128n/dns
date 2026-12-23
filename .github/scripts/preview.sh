#!/usr/bin/env bash
# Previews the live zone and reports `corrections` and `deletions` as step outputs.
# Fails when the preview itself fails, so an API error is never mistaken for drift.
set -euo pipefail

output="${RUNNER_TEMP:?}/preview.txt"
bun run preview 2>&1 | sed -u 's/\x1b\[[0-9;]*m//g' | tee "$output"

corrections=$(sed -nE 's/^Done\. ([0-9]+) corrections\.$/\1/p' "$output")
if [[ -z "$corrections" ]]; then
  echo "::error::Could not find the correction count in the DNSControl output."
  exit 1
fi
deletions=$(grep -c -- '- DELETE ' "$output" || true)

{
  echo "corrections=$corrections"
  echo "deletions=$deletions"
  echo "file=$output"
} >> "$GITHUB_OUTPUT"

{
  echo "### DNS preview: $corrections corrections, $deletions deletions"
  echo '```'
  cat "$output"
  echo '```'
} >> "$GITHUB_STEP_SUMMARY"
