#!/usr/bin/env bash
set -euo pipefail

usage() {
  cat <<'USAGE'
Usage: harness/bin/list-benchmark-topics.sh [options]

Options:
  --names-only  Print only topic IDs, one per line.
  --validate    Validate manifest rows and topic files.
  -h, --help    Show this help.
USAGE
}

names_only=0
validate=0

while [[ $# -gt 0 ]]; do
  case "$1" in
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

repo_root="$(cd "$(dirname "${BASH_SOURCE[0]}")/../.." && pwd)"
manifest="$repo_root/harness/topic-benchmark/topics/manifest.tsv"

if [[ ! -f "$manifest" ]]; then
  echo "Missing benchmark topic manifest: $manifest" >&2
  exit 2
fi

validate_manifest() {
  local status=0

  if ! awk -F '\t' '
    NR == 1 {
      if ($0 != "topic_id\tfocus\ttarget_complexity\trequired_artifacts\tgrowth_axis") {
        printf "Invalid benchmark manifest header: %s\n", $0 > "/dev/stderr"
        exit 1
      }
      next
    }
    NF != 5 {
      printf "Invalid benchmark manifest row %d: expected 5 tab-separated columns\n", NR > "/dev/stderr"
      exit 1
    }
    seen[$1]++ {
      printf "Duplicate benchmark topic in manifest: %s\n", $1 > "/dev/stderr"
      exit 1
    }
    $3 !~ /^C[1-5]$/ {
      printf "Invalid target complexity for %s: %s\n", $1, $3 > "/dev/stderr"
      exit 1
    }
  ' "$manifest"; then
    status=1
  fi

  while IFS=$'\t' read -r topic_id _focus _complexity _artifacts _growth; do
    [[ "$topic_id" == "topic_id" ]] && continue
    [[ -f "$repo_root/harness/topic-benchmark/topics/$topic_id.md" ]] || {
      echo "Missing benchmark topic file: $topic_id" >&2
      status=1
    }
  done < "$manifest"

  return "$status"
}

if [[ "$validate" -eq 1 ]]; then
  validate_manifest
fi

if [[ "$names_only" -eq 1 ]]; then
  awk -F '\t' 'NR > 1 { print $1 }' "$manifest"
else
  awk -F '\t' '
    NR == 1 {
      printf "%-36s %-42s %-10s %s\n", "topic_id", "focus", "complexity", "growth_axis"
      next
    }
    {
      printf "%-36s %-42s %-10s %s\n", $1, $2, $3, $5
    }
  ' "$manifest"
fi
