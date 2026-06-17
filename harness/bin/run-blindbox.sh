#!/usr/bin/env bash
set -euo pipefail

usage() {
  cat <<'USAGE'
Usage: harness/bin/run-blindbox.sh --agent codex|claude|both --topic <topic> [options]

Options:
  --auth env|session  Auth source. env uses whitelisted environment variables only.
                      session copies known host auth files into a temporary sandbox
                      auth directory for the run. Default: env.
  --model <model>      Pass a model name to the selected agent.
  --label <label>      Use a stable output label. With --agent both, this is a prefix.
  --dry-run            Print the bwrap command and isolation summary without calling the agent.
  -h, --help           Show this help.

The runner intentionally mounts no repository root and uses an empty HOME. Auth
comes from whitelisted environment variables or a temporary copy of known CLI
session auth files.
USAGE
}

agent=""
topic=""
auth_mode="env"
model=""
label=""
dry_run=0

while [[ $# -gt 0 ]]; do
  case "$1" in
    --agent)
      agent="${2:-}"
      shift 2
      ;;
    --topic)
      topic="${2:-}"
      shift 2
      ;;
    --auth)
      auth_mode="${2:-}"
      shift 2
      ;;
    --model)
      model="${2:-}"
      shift 2
      ;;
    --label)
      label="${2:-}"
      shift 2
      ;;
    --dry-run)
      dry_run=1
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

if [[ -z "$agent" || -z "$topic" ]]; then
  usage >&2
  exit 2
fi

if [[ "$agent" == "both" ]]; then
  args=(--topic "$topic" --auth "$auth_mode")
  [[ -n "$model" ]] && args+=(--model "$model")
  [[ "$dry_run" -eq 1 ]] && args+=(--dry-run)
  if [[ -n "$label" ]]; then
    "$0" --agent codex "${args[@]}" --label "$label-codex"
    "$0" --agent claude "${args[@]}" --label "$label-claude"
  else
    "$0" --agent codex "${args[@]}"
    "$0" --agent claude "${args[@]}"
  fi
  exit 0
fi

if [[ "$agent" != "codex" && "$agent" != "claude" ]]; then
  echo "Unsupported agent: $agent" >&2
  exit 2
fi

if [[ "$auth_mode" != "env" && "$auth_mode" != "session" ]]; then
  echo "Unsupported auth mode: $auth_mode" >&2
  exit 2
fi

need() {
  if ! command -v "$1" >/dev/null 2>&1; then
    echo "Missing required command: $1" >&2
    exit 127
  fi
}

quote_cmd() {
  printf '%q ' "$@"
  printf '\n'
}

quote_cmd_redacted() {
  local state="normal"
  local name=""

  for arg in "$@"; do
    case "$state" in
      normal)
        printf '%q ' "$arg"
        if [[ "$arg" == "--setenv" ]]; then
          state="setenv_name"
        fi
        ;;
      setenv_name)
        name="$arg"
        printf '%q ' "$arg"
        state="setenv_value"
        ;;
      setenv_value)
        if [[ "$name" =~ (KEY|TOKEN|SECRET|AUTH|PASSWORD|CREDENTIAL) ]]; then
          printf '%q ' "<redacted>"
        else
          printf '%q ' "$arg"
        fi
        state="normal"
        ;;
    esac
  done
  printf '\n'
}

repo_root="$(cd "$(dirname "${BASH_SOURCE[0]}")/../.." && pwd)"
run_dir="$repo_root/harness/runs"
mkdir -p "$run_dir"

need bwrap

prompt_file="$(mktemp)"
auth_root=""
trap 'rm -f "$prompt_file"; [[ -z "$auth_root" ]] || rm -rf "$auth_root"' EXIT
"$repo_root/harness/bin/build-agent-prompt.sh" "$topic" > "$prompt_file"

timestamp="${HARNESS_RUN_ID:-$(date -u +%Y%m%dT%H%M%SZ)}"
if [[ -z "$label" ]]; then
  label="$timestamp-$agent-$topic"
fi

final_file="$run_dir/$label.md"
stdout_file="$run_dir/$label.stdout.txt"
stderr_file="$run_dir/$label.stderr.txt"
meta_file="$run_dir/$label.meta.txt"

bwrap_args=(
  bwrap
  --die-with-parent
  --unshare-pid
  --unshare-ipc
  --new-session
  --clearenv
  --proc /proc
  --dev /dev
  --tmpfs /tmp
  --dir /run
  --dir /run/systemd
  --dir /work
  --dir /work/home
  --dir /work/home/.cache
  --dir /work/home/.config
  --dir /work/home/.local
  --dir /work/home/.local/share
  --bind "$run_dir" /runs
  --ro-bind "$prompt_file" /prompt.md
  --chdir /work
  --setenv HOME /work/home
  --setenv USER blindbox
  --setenv LOGNAME blindbox
  --setenv XDG_CACHE_HOME /work/home/.cache
  --setenv XDG_CONFIG_HOME /work/home/.config
  --setenv XDG_DATA_HOME /work/home/.local/share
  --setenv CODEX_HOME /work/home/.codex
  --setenv CLAUDE_CONFIG_DIR /work/home/.claude
  --setenv CLAUDE_CODE_SAFE_MODE 1
  --setenv PATH /opt/node/bin:/opt/claude:/usr/local/bin:/usr/bin:/bin
)

auth_source="whitelisted_environment"

if [[ -d /run/systemd/resolve ]]; then
  bwrap_args+=(--ro-bind /run/systemd/resolve /run/systemd/resolve)
fi

stage_session_auth() {
  auth_root="$(mktemp -d)"
  chmod 700 "$auth_root"

  case "$agent" in
    codex)
      local codex_src="${CODEX_HOST_AUTH:-$HOME/.codex/auth.json}"
      if [[ ! -f "$codex_src" ]]; then
        echo "Missing Codex session auth file: $codex_src" >&2
        exit 2
      fi
      mkdir -p "$auth_root/codex"
      chmod 700 "$auth_root/codex"
      install -m 600 "$codex_src" "$auth_root/codex/auth.json"
      bwrap_args+=(--bind "$auth_root/codex" /work/home/.codex)
      bwrap_args+=(--dir /work/home/.claude)
      auth_source="temporary_session_copy:codex_auth_json"
      ;;
    claude)
      local claude_src="${CLAUDE_HOST_CREDENTIALS:-$HOME/.claude/.credentials.json}"
      if [[ ! -f "$claude_src" ]]; then
        echo "Missing Claude session auth file: $claude_src" >&2
        exit 2
      fi
      mkdir -p "$auth_root/claude"
      chmod 700 "$auth_root/claude"
      install -m 600 "$claude_src" "$auth_root/claude/.credentials.json"
      bwrap_args+=(--dir /work/home/.codex)
      bwrap_args+=(--bind "$auth_root/claude" /work/home/.claude)
      auth_source="temporary_session_copy:claude_credentials_json"
      ;;
  esac
}

if [[ "$auth_mode" == "session" ]]; then
  stage_session_auth
else
  bwrap_args+=(--dir /work/home/.codex)
  bwrap_args+=(--dir /work/home/.claude)
fi

for path in /usr /bin /lib /lib64 /etc; do
  if [[ -e "$path" ]]; then
    bwrap_args+=(--ro-bind "$path" "$path")
  fi
done

for name in \
  OPENAI_API_KEY OPENAI_BASE_URL OPENAI_ORG_ID OPENAI_PROJECT \
  ANTHROPIC_API_KEY ANTHROPIC_AUTH_TOKEN ANTHROPIC_BASE_URL \
  AWS_ACCESS_KEY_ID AWS_SECRET_ACCESS_KEY AWS_SESSION_TOKEN AWS_REGION AWS_PROFILE \
  HTTPS_PROXY HTTP_PROXY NO_PROXY SSL_CERT_FILE REQUESTS_CA_BUNDLE; do
  if [[ -n "${!name:-}" ]]; then
    bwrap_args+=(--setenv "$name" "${!name}")
  fi
done

case "$agent" in
  codex)
    need codex
    need node
    codex_js="$(readlink -f "$(command -v codex)")"
    node_bin="$(readlink -f "$(command -v node)")"
    node_root="$(cd "$(dirname "$node_bin")/.." && pwd)"
    codex_js_sandbox="/opt/node/${codex_js#"$node_root"/}"

    bwrap_args+=(--ro-bind "$node_root" /opt/node)
    agent_cmd=(/opt/node/bin/node "$codex_js_sandbox"
      --ask-for-approval never
      exec
      --skip-git-repo-check
      --ephemeral
      --ignore-user-config
      --ignore-rules
      --sandbox read-only
      --cd /work
      --output-last-message "/runs/$label.md"
    )
    [[ -n "$model" ]] && agent_cmd+=(--model "$model")
    agent_cmd+=(-)
    ;;
  claude)
    need claude
    claude_bin="$(readlink -f "$(command -v claude)")"

    bwrap_args+=(--dir /opt/claude --ro-bind "$claude_bin" /opt/claude/claude)
    agent_cmd=(/opt/claude/claude
      --print
      --safe-mode
      --disable-slash-commands
      --setting-sources ""
      --no-session-persistence
      --permission-mode dontAsk
      --tools ""
      --output-format text
    )
    [[ -n "$model" ]] && agent_cmd+=(--model "$model")
    ;;
esac

{
  printf 'agent=%s\n' "$agent"
  printf 'topic=%s\n' "$topic"
  printf 'auth_mode=%s\n' "$auth_mode"
  printf 'model=%s\n' "${model:-default}"
  printf 'label=%s\n' "$label"
  printf 'home=/work/home\n'
  printf 'cwd=/work\n'
  printf 'prompt=/prompt.md\n'
  printf 'final=%s\n' "$final_file"
  printf 'stdout=%s\n' "$stdout_file"
  printf 'stderr=%s\n' "$stderr_file"
  printf 'mounted_repo_root=no\n'
  printf 'mounted_global_home=no\n'
  printf 'auth_source=%s\n' "$auth_source"
} > "$meta_file"

if [[ "$dry_run" -eq 1 ]]; then
  echo "Blindbox metadata:"
  sed -n '1,$p' "$meta_file"
  echo
  echo "Command:"
  quote_cmd_redacted "${bwrap_args[@]}" "${agent_cmd[@]}"
  rm -f "$meta_file"
  exit 0
fi

if [[ "$agent" == "codex" ]]; then
  "${bwrap_args[@]}" "${agent_cmd[@]}" < "$prompt_file" > "$stdout_file" 2> "$stderr_file"
  if [[ ! -s "$final_file" ]]; then
    cp "$stdout_file" "$final_file"
  fi
else
  "${bwrap_args[@]}" "${agent_cmd[@]}" < "$prompt_file" > "$final_file" 2> "$stderr_file"
  cp "$final_file" "$stdout_file"
fi

echo "Wrote $final_file"
