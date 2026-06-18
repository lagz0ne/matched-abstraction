#!/usr/bin/env bash
set -euo pipefail

usage() {
  cat <<'USAGE'
Usage: harness/bin/list-topics.sh [options]

Options:
  --suite core|stress|all  Filter by suite. Default: all.
  --names-only             Print only topic names, one per line.
  --validate               Validate manifest rows and topic files.
  -h, --help               Show this help.
USAGE
}

suite="all"
names_only=0
validate=0

while [[ $# -gt 0 ]]; do
  case "$1" in
    --suite)
      suite="${2:-}"
      shift 2
      ;;
    --names-only)
      names_only=1
      shift
      ;;
    --validate)
      validate=1
      shift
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

if [[ "$suite" != "core" && "$suite" != "stress" && "$suite" != "all" ]]; then
  echo "Unsupported suite: $suite" >&2
  exit 2
fi

repo_root="$(cd "$(dirname "${BASH_SOURCE[0]}")/../.." && pwd)"
manifest="$repo_root/harness/topics/manifest.tsv"

if [[ ! -f "$manifest" ]]; then
  echo "Missing topic manifest: $manifest" >&2
  exit 2
fi

validate_manifest() {
  local status=0

  if ! awk -F '\t' '
    NR == 1 {
      if ($0 != "topic\tsuite\tcomplexity\tprobes\tnotes") {
        printf "Invalid manifest header: %s\n", $0 > "/dev/stderr"
        exit 1
      }
      next
    }
    NF != 5 {
      printf "Invalid manifest row %d: expected 5 tab-separated columns\n", NR > "/dev/stderr"
      exit 1
    }
    seen[$1]++ {
      printf "Duplicate topic in manifest: %s\n", $1 > "/dev/stderr"
      exit 1
    }
    $2 != "core" && $2 != "stress" {
      printf "Invalid suite for %s: %s\n", $1, $2 > "/dev/stderr"
      exit 1
    }
  ' "$manifest"; then
    status=1
  fi

  while IFS=$'\t' read -r topic _suite _complexity _probes _notes; do
    [[ "$topic" == "topic" ]] && continue
    [[ -f "$repo_root/harness/topics/$topic/prompt.md" ]] || {
      echo "Missing prompt for topic: $topic" >&2
      status=1
    }
    [[ -f "$repo_root/harness/topics/$topic/rubric-notes.md" ]] || {
      echo "Missing rubric notes for topic: $topic" >&2
      status=1
    }
  done < "$manifest"

  return "$status"
}

if [[ "$validate" -eq 1 ]]; then
  validate_manifest
fi

if [[ "$names_only" -eq 1 ]]; then
  awk -F '\t' -v suite="$suite" 'NR > 1 && (suite == "all" || $2 == suite) { print $1 }' "$manifest"
else
  awk -F '\t' -v suite="$suite" '
    NR == 1 {
      printf "%-38s %-8s %-10s %s\n", "topic", "suite", "complexity", "probes"
      next
    }
    suite == "all" || $2 == suite {
      printf "%-38s %-8s %-10s %s\n", $1, $2, $3, $4
    }
  ' "$manifest"
fi
