# Harness Runbook

Use this harness to compare real agent outputs from Codex and Claude against the matched-abstraction skill. The generation run stops at Plan. Task work must be derivable from the Plan, but no Task documents, code, or execution steps should be produced during the generation run.

## Generate

Prefer the blindbox runner so the agent sees only the prompt packet and an empty home:

```bash
harness/bin/run-blindbox.sh --agent codex --topic car-parking-system --auth session
harness/bin/run-blindbox.sh --agent claude --topic car-parking-system --auth session
harness/bin/run-blindbox.sh --agent both --topic warehouse-inventory-system --auth session --dry-run
```

The runner uses `bwrap`, does not mount the repository root, and sets `HOME`, `CODEX_HOME`, and Claude config paths to sandbox directories. By default, auth comes from whitelisted environment variables such as `OPENAI_API_KEY` and `ANTHROPIC_API_KEY`. With `--auth session`, the runner copies only the known session credential file for the selected agent into a temporary directory, mounts that temporary copy into the sandbox, and deletes it after the run. Codex session auth stages `~/.codex/auth.json`. Claude session auth stages `~/.claude/.credentials.json`.

It prevents project and global instruction files such as `AGENTS.md`, `CLAUDE.md`, global skills, plugins, hooks, memories, and host config files from being read. Claude runs through normal Claude Code print mode while keeping `--safe-mode`, disabled slash commands, empty setting sources, no session persistence, and no tools. It does not remove the vendor's built-in model or CLI system prompt.

The only persistent writable mount is `harness/runs/`. The prompt packet is mounted read-only as `/prompt.md`; the local Node/Codex runtime and Claude binary are mounted read-only under `/opt`.

For each agent and topic, provide only:

- `SKILL.md`
- `references/layer-contract.md`
- `references/layer-prompts.md`
- `harness/prompts/agent-run.md`
- One topic prompt from `harness/topics/<topic>/prompt.md`

Do not provide the rubric, topic notes, or review lenses to the generating agent. Those are evaluator inputs.

Save each agent output outside the prompt packet with a stable name such as:

```text
harness/runs/2026-06-17-codex-car-parking-system.md
harness/runs/2026-06-17-claude-car-parking-system.md
```

## Review

For each output, provide the reviewer:

- The agent output.
- The original topic prompt.
- `harness/rubric.md`
- `harness/review-lenses.md`
- The matching `harness/topics/<topic>/rubric-notes.md`

Use `harness/prompts/reviewer-run.md` when asking an agent to review. Human review can use the same packet.

## Compare

Compare Codex and Claude on:

- Total score and any score caps.
- Missing Plan content that would prevent downstream Task delivery.
- Places where the agent descended into task execution despite the Plan-only boundary.
- Places where the agent should have returned upward because Plan details broke an Approach assumption.
- Differences in artifact hypotheses, especially diagrams, matrices, and verification plans.

When a failure appears in both agents, revise the skill. When a failure appears in one agent only, keep the output as evidence but avoid overfitting the skill unless the failure repeats on another topic.

## Release

The Claude Code plugin version lives in `.claude-plugin/plugin.json`. Keep the root Codex skill files and the Claude plugin skill copy in sync before release:

```bash
diff -u SKILL.md skills/matched-abstraction/SKILL.md
diff -u references/layer-contract.md skills/matched-abstraction/references/layer-contract.md
diff -u references/layer-prompts.md skills/matched-abstraction/references/layer-prompts.md
```

Validate both skill surfaces and the Claude plugin:

```bash
python3 /home/lagz0ne/.codex/skills/.system/skill-creator/scripts/quick_validate.py .
python3 /home/lagz0ne/.codex/skills/.system/skill-creator/scripts/quick_validate.py skills/matched-abstraction
claude plugin validate --strict .
claude --plugin-dir "$PWD" plugin details matched-abstraction@inline
```

After committing the release, create the Claude plugin release tag:

```bash
claude plugin tag --dry-run .
claude plugin tag .
```
