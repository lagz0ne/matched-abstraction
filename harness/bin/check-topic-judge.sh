#!/usr/bin/env bash
set -euo pipefail

usage() {
  cat <<'USAGE'
Usage: harness/bin/check-topic-judge.sh --fixture <fixture> --review <review.md>

Checks a topic-judge output against harness/topic-benchmark/calibration/expected.tsv.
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
  echo "Missing topic-judge review file: $review" >&2
  exit 2
fi

repo_root="$(cd "$(dirname "${BASH_SOURCE[0]}")/../.." && pwd)"
expected_file="$repo_root/harness/topic-benchmark/calibration/expected.tsv"

row="$(awk -F '\t' -v fixture="$fixture" 'NR > 1 && $1 == fixture { print; exit }' "$expected_file")"
if [[ -z "$row" ]]; then
  echo "Unknown topic-judge calibration fixture: $fixture" >&2
  exit 2
fi

IFS=$'\t' read -r _fixture expected_complexities min_total max_total min_artifact max_artifact required_terms <<< "$row"

extract_field() {
  local key="$1"
  awk -v key="$key" '
    $0 == "TOPIC_JUDGE_RESULT" { in_block = 1; next }
    $0 == "END_TOPIC_JUDGE_RESULT" { in_block = 0 }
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

complexity_grade="$(extract_field complexity_grade)"
total_score="$(extract_field total_score)"
artifact_score="$(extract_field artifact_contract_score)"

if [[ ! "$complexity_grade" =~ ^C[1-5]$ ]]; then
  echo "Missing or invalid TOPIC_JUDGE_RESULT complexity_grade in $review" >&2
  exit 1
fi

complexity_match=0
IFS=',' read -r -a complexities <<< "$expected_complexities"
for expected in "${complexities[@]}"; do
  if [[ "$complexity_grade" == "$expected" ]]; then
    complexity_match=1
  fi
done
if [[ "$complexity_match" -ne 1 ]]; then
  echo "Expected complexity in {$expected_complexities} for $fixture, found: $complexity_grade" >&2
  exit 1
fi

if [[ ! "$total_score" =~ ^[0-9]+$ ]]; then
  echo "Missing or invalid TOPIC_JUDGE_RESULT total_score in $review" >&2
  exit 1
fi

if [[ "$total_score" -lt "$min_total" || "$total_score" -gt "$max_total" ]]; then
  echo "Total score $total_score outside expected range $min_total-$max_total for $fixture" >&2
  exit 1
fi

if [[ ! "$artifact_score" =~ ^[0-5]$ ]]; then
  echo "Missing or invalid TOPIC_JUDGE_RESULT artifact_contract_score in $review" >&2
  exit 1
fi

if [[ "$artifact_score" -lt "$min_artifact" || "$artifact_score" -gt "$max_artifact" ]]; then
  echo "Artifact contract score $artifact_score outside expected range $min_artifact-$max_artifact for $fixture" >&2
  exit 1
fi

IFS=';' read -r -a terms <<< "$required_terms"
for term in "${terms[@]}"; do
  [[ -z "$term" ]] && continue
  if ! grep -qiF "$term" "$review"; then
    echo "Topic judge review for $fixture missing required term: $term" >&2
    exit 1
  fi
done

echo "Topic judge calibration check passed: $fixture complexity=$complexity_grade score=$total_score artifact_contract=$artifact_score"
