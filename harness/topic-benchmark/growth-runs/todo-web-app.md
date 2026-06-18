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
| 2. Same-user device sync | C2 | Sync the same user's TODOs across two devices. | Server-owned task truth, subscription channel, optimistic UI. | Change intent gate, sync flow, event/API contract, frontend state contract. | Plan defines source of truth, event flow, and what stale clients should display. |
| 3. Reconnect and replay | C2 | Make sync survive reconnects and duplicate/out-of-order events. | Idempotency, event cursor, replay, retry visibility. | Replay/reconnect state table, duplicate-event QA matrix. | Plan proves a client can recover without duplicating or losing tasks. |
| 4. User ownership | C3 | Add authenticated users and make TODOs owned by a user. | Identity, user-owned data, access denial, account lifecycle. | Ownership model, auth/API contract, migration note. | Existing single-user data has an owner, and unauthorized access is rejected. |
| 5. Shared list membership | C3 | Let a user invite another user to a list. | Membership, invite states, owner/editor/viewer roles. | Role matrix, invite workflow, permission QA matrix. | Plan defines who can view, edit, invite, remove, and audit membership changes. |
| 6. Concurrent shared edits | C4 | Multiple members edit the same list near-simultaneously. | Conflict semantics, activity history, notification ordering. | Conflict matrix, collaboration state flow, event ordering tests. | Plan names the accepted conflict policy and the evidence future Tasks must test. |
| 7. Per-user theming | C4 | Add personal theme preferences without changing shared task truth. | Per-user UI state, theme precedence, accessibility, frontend refactor. | Theme precedence examples, frontend state/theming contract, accessibility QA slice. | Plan separates shared list data from personal UI preference and preserves accessibility. |
| 8. Migration and refactor | C4 | Migrate from earlier single-user/single-theme assumptions. | Backfill, compatibility, data shape changes, refactor boundary. | Migration/backfill plan, refactor boundary map, rollback criteria. | Plan shows how old task/list/theme data moves safely and how regressions are detected. |
| 9. Observability readiness | C4 | Make sync, sharing, and migrations observable before rollout. | Metrics, logs, traces, alert thresholds, support evidence. | Observability checklist, operational dashboard slice, support evidence contract. | Plan defines signals for sync lag, permission denials, migration errors, and theme failures. |
| 10. Rollout and recovery | C5 | Launch the collaborative TODO product with rollback and recovery. | Readiness gates, staged rollout, incident recovery, customer support. | Rollout/rollback plan, incident recovery slice, production QA matrix. | Plan defines launch gates, rollback triggers, recovery owner, support evidence, and proof that sync replay, migration, or rollback cannot expose or overwrite another user's private task data. |

## Change Intent Gate

Before each stage, the answer should state:

- Why this change is next.
- Which earlier invariant must remain true.
- Which new pressure is intentionally introduced.
- Which tempting adjacent pressure is explicitly deferred.
- What new artifact is required because of this change.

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
