# Autoresearch Learning: Topic Complexity, Judge Calibration, Skill Feedback

Session: `20260618-topic-complexity-judge-skill`
Branch: `autoresearch/topic-complexity-judge-skill`

## Result

The eval system improved when the work was staged in this order:

1. Grow practical benchmark-topic complexity.
2. Add judge calibration that distinguishes practical complexity from inflated ceremony.
3. Update the matched-abstraction skill only after the topic and judge surfaces can measure the change.

Final deterministic benchmark:

- `primary_score`: `1847 -> 1964`
- `topic_complexity_score`: `275 -> 336`
- `judge_quality_score`: `1572 -> 1580`
- `skill_feedback_score`: `0 -> 48`

## Kept Experiments

- Added `customer-data-export-deletion` as a practical C5 topic covering privacy, irreversible deletion, processor reconciliation, and PM/design/development/QA/support/compliance artifacts.
- Added `strong-c5-topic` as a positive-control calibration fixture so Codex/Claude judges must distinguish practical C5 work from overgrown C5 prompts.
- Added concise double-V benchmark/judge guidance to both skill copies.

## Live Judge Checks

- Codex passed `strong-c5-topic`: complexity `C5`, score `29`, artifact contract `5`.
- Claude passed `strong-c5-topic`: complexity `C5`, score `30`, artifact contract `5`.

## Reusable Lesson

Complexity should follow practical software risk and artifact-control needs, not document count. A small change with bizarre artifacts should stay low complexity and score poorly. A high-risk practical topic should earn high complexity only when the artifact contract names answerable, team-used outputs and completion controls.

Growth-run complexity should move slowly. Each stage should introduce one primary pressure, say why that pressure is next, preserve prior invariants, and explicitly defer tempting adjacent pressures. The TODO app run became stronger after splitting "realtime + multi-user + production" into smaller steps: same-user sync, reconnect/replay, user ownership, shared membership, concurrent edits, per-user theming, migration/refactor, observability, then rollout/recovery.

## Eval Loop: TODO Growth Topic

The first Kilo generation for `todo-web-app-complexity-growth` scored `29/30` from both Codex and Claude, with the same actionable gap: Plan handoff contracts needed explicit inputs and outputs. Adding a Plan-depth handoff rule fixed that category in later reviews.

Subsequent reruns exposed the next surfaces in order:

- Realtime/collaborative frontend state needs its own compact Plan-depth interaction-state contract; backend reconciliation tables are not enough.
- Growth runs need assumption-break evidence at the stage where an old assumption breaks, including compatibility path, backfill/check gate, and rollback evidence.
- Production readiness needs an observability/readiness signal matrix with representative signals, correlation or evidence keys, redaction expectations, readiness or rollback triggers, and downstream RED evidence.

The loop reached a clear diminishing-return point: targeted changes closed the named gap each time, but model variance and newly exposed minor gaps kept total scores around `28-30`. Durable changes should therefore focus on the repeated surfaces above, not chase every final point with broader prompt pressure.
