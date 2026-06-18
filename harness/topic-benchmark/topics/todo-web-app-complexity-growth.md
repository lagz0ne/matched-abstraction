# Benchmark Topic: TODO Web App Complexity Growth Run

id: `todo-web-app-complexity-growth`
target complexity: `C5`
primary disciplines: PM, design, development, QA, operations

## Request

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

The answer should show how the artifacts and definitions of success evolve at each stage. It should not produce implementation Tasks or code.

## Practical Artifact Contract

Required artifacts:

- Change intent gate: for each stage, why this change is next, what remains stable, what new pressure is introduced, and what adjacent pressure is deferred.
- Stage ladder: stage, expected complexity grade, change prompt, new pressure, and definition of success.
- Artifact delta matrix: which PM, design, development, QA, and operations artifacts are newly required at each stage.
- Abstraction success criteria: Approach and Plan success definitions for each stage, including what must remain stable from earlier stages.
- Frontend depth slice: realtime UI state, collaborative state, and per-user theme precedence without turning this into a design-system rebuild.
- Migration/refactor slice: single-user to multi-user data migration, theme preference migration, and refactor boundaries.
- Observability/readiness slice: readiness gates, monitoring signals, rollback triggers, support evidence, and production QA checks.

## Completion Controls

A controlled answer must make these decisions reviewable:

- How each stage increases complexity without jumping to unrelated enterprise scope.
- Why each stage is next and which tempting pressure is intentionally deferred.
- Which source of truth owns tasks, sync events, memberships, and per-user theme preferences.
- How sync replay, migration, rollback, and invite-role changes avoid exposing or overwriting another user's private task data.
- What success means at Approach depth vs Plan depth for each stage.
- What future Task RED evidence should be derivable for realtime sync, permissions, theme precedence, migrations, observability, and rollback.

## Growth Checks

To grow complexity further, add offline editing, mobile clients, tenant-level policy, billing entitlements, or compliance retention. Do not add a full enterprise platform, a complete design system, or exhaustive implementation checklists unless the run intentionally moves beyond matched-abstraction planning.
