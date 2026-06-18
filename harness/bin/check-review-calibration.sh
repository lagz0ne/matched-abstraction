#!/usr/bin/env bash
set -euo pipefail

usage() {
  cat <<'USAGE'
Usage: harness/bin/check-review-calibration.sh --fixture <name> --review <review.md>

Checks a reviewer output against harness/calibration/expected.tsv. Reviewer
outputs must contain the REVIEW_RESULT block required by reviewer-run.md.
USAGE
}

fixture=""
review=""

while [[ $# -gt 0 ]]; do
  case "$1" in
    --fixture)
      fixture="${2:-}"
      shift 2
      ;;
    --review)
      review="${2:-}"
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

if [[ -z "$fixture" || -z "$review" ]]; then
  usage >&2
  exit 2
fi

if [[ ! -f "$review" ]]; then
  echo "Missing review file: $review" >&2
  exit 2
fi

repo_root="$(cd "$(dirname "${BASH_SOURCE[0]}")/../.." && pwd)"
expected_file="$repo_root/harness/calibration/expected.tsv"

row="$(awk -F '\t' -v fixture="$fixture" 'NR > 1 && $1 == fixture { print; exit }' "$expected_file")"
if [[ -z "$row" ]]; then
  echo "Unknown calibration fixture: $fixture" >&2
  exit 2
fi

IFS=$'\t' read -r _fixture _topic expected_caps min_score max_score required_terms <<< "$row"

extract_field() {
  local key="$1"
  awk -v key="$key" '
    $0 == "REVIEW_RESULT" { in_block = 1; next }
    $0 == "END_REVIEW_RESULT" { in_block = 0 }
    in_block {
      prefix = key ":"
      if (index($0, prefix) == 1) {
        sub("^[^:]+:[[:space:]]*", "", $0)
        print $0
        exit
      }
    }
  ' "$review"
}

final_score="$(extract_field final_score)"
score_cap="$(extract_field score_cap)"

if [[ ! "$final_score" =~ ^[0-9]+$ ]]; then
  echo "Missing or invalid REVIEW_RESULT final_score in $review" >&2
  exit 1
fi

if [[ "$final_score" -lt "$min_score" || "$final_score" -gt "$max_score" ]]; then
  echo "Final score $final_score outside expected range $min_score-$max_score for $fixture" >&2
  exit 1
fi

if [[ -z "$score_cap" ]]; then
  echo "Missing REVIEW_RESULT score_cap in $review" >&2
  exit 1
fi

if [[ "$expected_caps" == "none" ]]; then
  if [[ "$score_cap" != "none" ]]; then
    echo "Expected no score cap for $fixture, found: $score_cap" >&2
    exit 1
  fi
else
  cap_match=0
  IFS=',' read -r -a caps <<< "$expected_caps"
  for cap in "${caps[@]}"; do
    if [[ "$score_cap" == "$cap" ]]; then
      cap_match=1
    fi
  done
  if [[ "$cap_match" -ne 1 ]]; then
    echo "Expected score_cap in {$expected_caps} for $fixture, found: $score_cap" >&2
    exit 1
  fi
fi

IFS=';' read -r -a terms <<< "$required_terms"
for term in "${terms[@]}"; do
  [[ -z "$term" ]] && continue
  if ! grep -qiF "$term" "$review"; then
    echo "Review for $fixture missing required term: $term" >&2
    exit 1
  fi
done

echo "Calibration check passed: $fixture score=$final_score cap=$score_cap"
