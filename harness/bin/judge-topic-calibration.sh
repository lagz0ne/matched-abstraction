#!/usr/bin/env bash
set -euo pipefail

usage() {
  cat <<'USAGE'
Usage: harness/bin/judge-topic-calibration.sh [options]

Options:
  --fixture <name>      Judge one calibration fixture. Default: all.
  --judge codex|claude  Judge backend. Default: codex.
  --model <model>       Judge model. Used by the selected backend.
  -h, --help            Show this help.

Runs topic-judge calibration fixtures and reports a measurable pass rate.
USAGE
}

fixture_filter=""
judge="codex"
model=""

while [[ $# -gt 0 ]]; do
  case "$1" in
    --fixture)
      fixture_filter="${2:-}"
      shift 2
      ;;
    --judge)
      judge="${2:-}"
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

if [[ "$judge" != "codex" && "$judge" != "claude" ]]; then
  echo "Unsupported judge: $judge" >&2
  exit 2
fi

repo_root="$(cd "$(dirname "${BASH_SOURCE[0]}")/../.." && pwd)"
expected_file="$repo_root/harness/topic-benchmark/calibration/expected.tsv"

status=0
total=0
passed=0
found_filter=0

while IFS=$'\t' read -r fixture _complexities _min_total _max_total _min_artifact _max_artifact _terms; do
  [[ "$fixture" == "fixture" ]] && continue
  if [[ -n "$fixture_filter" && "$fixture" != "$fixture_filter" ]]; then
    continue
  fi
  found_filter=1
  total=$((total + 1))

  label="topic-calibration-$fixture"
  judge_args=(--fixture "$fixture" --label "$label" --judge "$judge")
  [[ -n "$model" ]] && judge_args+=(--model "$model")

  if ! "$repo_root/harness/bin/judge-topic.sh" "${judge_args[@]}"; then
    status=1
    continue
  fi

  review_file="$repo_root/harness/runs/$label.topic-judge-$judge.md"
  if "$repo_root/harness/bin/check-topic-judge.sh" --fixture "$fixture" --review "$review_file"; then
    passed=$((passed + 1))
  else
    status=1
  fi
done < "$expected_file"

if [[ -n "$fixture_filter" && "$found_filter" -eq 0 ]]; then
  echo "Unknown topic-judge calibration fixture: $fixture_filter" >&2
  exit 2
fi

if [[ "$total" -eq 0 ]]; then
  echo "No topic-judge calibration fixtures selected" >&2
  exit 2
fi

printf 'Topic judge calibration: passed %d/%d (%d%%)\n' "$passed" "$total" $((passed * 100 / total))
exit "$status"
