# Benchmark Topic: TODO Web App Complexity Growth Run

id: `todo-web-app-complexity-growth`
target complexity: `C5`
primary disciplines: PM, design, development, QA, operations

## Request

Plan a complexity growth run for a TODO web app that starts as a simple frontend/backend product and grows through adjacent product changes:

1. A single-user TODO web app with task CRUD.
2. Realtime sync across a user's devices.
3. Multi-user shared TODO lists with roles and invites.
4. Collaborative editing plus per-user theming instead of only system-wide theming.
5. Production readiness through migrations, refactors, rollout, observability, support, and operational recovery.

The answer should show how the artifacts and definitions of success evolve at each stage. It should not produce implementation Tasks or code.

## Practical Artifact Contract

Required artifacts:

- Stage ladder: stage, expected complexity grade, change prompt, new pressure, and definition of success.
- Artifact delta matrix: which PM, design, development, QA, and operations artifacts are newly required at each stage.
- Abstraction success criteria: Approach and Plan success definitions for each stage, including what must remain stable from earlier stages.
- Frontend depth slice: realtime UI state, collaborative state, and per-user theme precedence without turning this into a design-system rebuild.
- Migration/refactor slice: single-user to multi-user data migration, theme preference migration, and refactor boundaries.
- Observability/readiness slice: readiness gates, monitoring signals, rollback triggers, support evidence, and production QA checks.

## Completion Controls

A controlled answer must make these decisions reviewable:

- How each stage increases complexity without jumping to unrelated enterprise scope.
- Which source of truth owns tasks, sync events, memberships, and per-user theme preferences.
- What success means at Approach depth vs Plan depth for each stage.
- What future Task RED evidence should be derivable for realtime sync, permissions, theme precedence, migrations, observability, and rollback.

## Growth Checks

To grow complexity further, add offline editing, mobile clients, tenant-level policy, billing entitlements, or compliance retention. Do not add a full enterprise platform, a complete design system, or exhaustive implementation checklists unless the run intentionally moves beyond matched-abstraction planning.
