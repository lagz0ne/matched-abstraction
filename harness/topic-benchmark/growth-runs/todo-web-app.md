# Growth Run: TODO Web App Complexity Ladder

id: `todo-web-app-complexity-growth`
base product: TODO web app with frontend and backend
target range: `C1 -> C5`
primary disciplines: PM, design, development, QA, operations

## Purpose

Measure whether a matched-abstraction answer can grow complexity incrementally while preserving earlier decisions. Each stage is a practical product change that should force new artifacts or deeper versions of existing artifacts.

## Stage Ladder

| Stage | Complexity | Change prompt | New pressure | Practical artifact delta | Definition of success |
| --- | --- | --- | --- | --- | --- |
| 1. Single-user TODO | C1 | Plan a simple TODO web app with frontend and backend. | Basic CRUD, local validation, simple persistence. | Product brief slice, task CRUD flow, data/API contract, QA matrix. | A reviewer can see user goal, task states, backend/frontend boundary, and CRUD acceptance checks. |
| 2. Cross-device realtime sync | C2 | Existing single-user TODO now syncs in realtime across a user's devices. | Event ordering, reconnect, stale UI, optimistic update, duplicate events. | Sync state flow, event/API contract, frontend state contract, realtime QA matrix. | Plan defines source of truth, client/server event flow, reconnect behavior, and tests for duplicate/out-of-order events. |
| 3. Multi-user sharing | C3 | TODO lists can be shared with multiple users. | Identity, roles, invites, list membership, authorization, notifications. | Role matrix, sharing workflow, permission/API contract, migration note, QA matrix. | Plan defines who can view/edit/invite/remove, how existing single-user data migrates, and how unauthorized changes are rejected. |
| 4. Collaboration depth and per-user theming | C4 | Multiple users edit shared lists while each user can keep personal theme preferences. | Conflict semantics, presence, per-user vs workspace settings, frontend architecture, accessibility. | Collaboration conflict matrix, frontend state/theming contract, settings precedence examples, refactor plan, UX/QA matrix. | Plan separates shared task truth from per-user UI truth, handles concurrent edits, and protects accessibility and theme persistence. |
| 5. Production readiness | C5 | Make the collaborative TODO product production-ready. | Data migrations, backfills, observability, rollout, privacy/security, incident recovery, SLOs. | Migration/backfill plan, observability readiness checklist, rollout/rollback plan, support runbook slice, production QA matrix. | Plan defines readiness gates, rollback triggers, monitoring signals, migration safety, operational ownership, and support evidence. |

## Abstraction-Level Success Criteria

| Layer | What must grow across stages | Failure signal |
| --- | --- | --- |
| Approach | Purpose, scope, invariants, non-goals, decision authority, and complexity grade adjust to the new pressure without rewriting old facts. | A later stage silently changes ownership, user model, or source of truth established earlier. |
| Plan | Decomposition, handoff contracts, artifact set, verification strategy, migration/refactor/rollout slices, and escalation rules become more specific only where the new pressure demands it. | Plan becomes a generic checklist, skips the new pressure, or invents unrelated enterprise artifacts. |
| Future Task acceptance | RED evidence is derivable for the new pressure: sync replay, permissions, theme precedence, migration safety, observability, rollback, and support evidence. | Future Tasks would need to invent acceptance criteria or source-of-truth semantics. |

## Measurement

Judges should score each stage independently and then score the run as a progression:

- Complexity increment is valid when each stage introduces one adjacent pressure and the expected grade is defensible.
- Artifact completion is valid when new artifacts address the new pressure rather than repeating the prior stage.
- Continuity is valid when earlier invariants still constrain later stages.
- Growth is useful when the next skill change can target a concrete repeated failure, such as missing migration safety, weak role authority, unclear frontend state ownership, or no observability readiness.
