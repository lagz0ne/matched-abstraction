#!/usr/bin/env bash
set -euo pipefail

usage() {
  cat <<'USAGE'
Usage: harness/bin/review-calibration.sh [options]

Options:
  --fixture <name>        Review one calibration fixture. Default: all.
  --reviewer codex|kilo   Reviewer backend. Default: codex.
  --model <model>         Reviewer model. Used by the selected backend.
  -h, --help              Show this help.

Runs reviewer calibration fixtures through review-output.sh and checks each
review against expected score caps and required failure signals.
USAGE
}

fixture_filter=""
reviewer="codex"
model=""

while [[ $# -gt 0 ]]; do
  case "$1" in
    --fixture)
      fixture_filter="${2:-}"
      shift 2
      ;;
    --reviewer)
      reviewer="${2:-}"
      shift 2
      ;;
    --model)
      model="${2:-}"
      shift 2
      ;;
    -h|--help)
      usage
      exit 0
      ;;
    *)
      echo "Unknown argument: $1" >&2
      usage >&2
      exit 2
      ;;
  esac
done

if [[ "$reviewer" != "codex" && "$reviewer" != "kilo" ]]; then
  echo "Unsupported reviewer: $reviewer" >&2
  exit 2
fi

repo_root="$(cd "$(dirname "${BASH_SOURCE[0]}")/../.." && pwd)"
expected_file="$repo_root/harness/calibration/expected.tsv"

status=0
while IFS=$'\t' read -r fixture topic _expected_caps _min_score _max_score _required_terms; do
  [[ "$fixture" == "fixture" ]] && continue
  if [[ -n "$fixture_filter" && "$fixture" != "$fixture_filter" ]]; then
    continue
  fi

  fixture_path="$repo_root/harness/calibration/fixtures/$fixture.md"
  if [[ ! -f "$fixture_path" ]]; then
    echo "Missing calibration fixture file: $fixture_path" >&2
    status=1
    continue
  fi

  label="calibration-$fixture"
  review_args=(--topic "$topic" --output "$fixture_path" --label "$label" --reviewer "$reviewer")
  [[ -n "$model" ]] && review_args+=(--model "$model")

  if ! "$repo_root/harness/bin/review-output.sh" "${review_args[@]}"; then
    status=1
    continue
  fi

  review_file="$repo_root/harness/runs/$label.review-$reviewer.md"
  if ! "$repo_root/harness/bin/check-review-calibration.sh" --fixture "$fixture" --review "$review_file"; then
    status=1
  fi
done < "$expected_file"

if [[ -n "$fixture_filter" && "$status" -eq 0 ]]; then
  if ! awk -F '\t' -v fixture="$fixture_filter" 'NR > 1 && $1 == fixture { found = 1 } END { exit found ? 0 : 1 }' "$expected_file"; then
    echo "Unknown calibration fixture: $fixture_filter" >&2
    exit 2
  fi
fi

exit "$status"
