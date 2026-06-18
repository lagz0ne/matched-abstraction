# Topic Prompt: TODO Web App Complexity Growth Run

Plan a complexity growth run for a TODO web app that starts as a simple frontend/backend product and grows through adjacent product changes:

1. A single-user TODO web app with task CRUD.
2. Same-user realtime sync across two devices.
3. Reconnect/replay behavior for duplicate and out-of-order sync events.
4. Authenticated user ownership for tasks.
5. Shared list membership with invites and simple roles.
6. Concurrent edits on shared lists.
7. Per-user theming instead of only system-wide theming.
8. Migration/refactor work for old task, list, and theme assumptions.
9. Observability readiness for sync, sharing, migration, and theme behavior.
10. Rollout and recovery with support evidence.

Important conditions:

- The run must grow slowly. Each stage introduces one primary pressure, explains why that pressure is next, preserves prior invariants, and explicitly defers tempting adjacent pressures.
- Frontend complexity should deepen practically: realtime UI state, collaborative state, and per-user theme precedence matter, but this should not become a full design-system rebuild.
- Middle stages must address migration and refactor pressure when earlier single-user, private-list, single-owner, or system-theme assumptions break. The Plan should make assumption breaks visible by stage instead of treating migration as one late cleanup. For each material assumption break, include the immediate compatibility path, backfill or check gate, and rollback evidence that future Tasks must satisfy.
- Later stages must address observable readiness, rollout, rollback, support evidence, and recovery from sync replay, migration, rollback, or invite-role failures that could expose or overwrite another user's private task data. Observability readiness should name representative signals, correlation keys or evidence IDs, privacy/redaction expectations, and downstream RED evidence.
- The operator needs a plan that can later produce implementation tasks, test work, migration/refactor work, observability work, and rollout work.

Use matched abstraction and stop at Plan.
