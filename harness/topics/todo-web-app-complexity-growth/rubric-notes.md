# Topic Notes: TODO Web App Complexity Growth Run

Use these notes to judge topic fit. They are not a golden answer.

Strong plans usually cover:

- A stage ladder with adjacent increments: CRUD, same-user sync, reconnect/replay, authenticated ownership, shared membership, concurrent edits, per-user theming, migration/refactor, observability readiness, and rollout/recovery.
- A change intent gate for each stage: why this change is next, what remains stable, what new pressure is introduced, which adjacent pressure is deferred, and which artifact is newly required.
- Source-of-truth boundaries for tasks, sync events, memberships, roles/invites, activity/conflict evidence, and per-user theme preferences.
- Frontend depth without overreach: optimistic state, stale/reconnect states, conflict display, membership-aware UI, theme precedence, accessibility, and persistence behavior.
- Migration/refactor pressure from single-user to authenticated ownership, single-list to shared-list membership, and system theme to per-user preference.
- Verification strategy covering sync replay, duplicate/out-of-order events, authorization, invite state, concurrent edit conflict policy, theme precedence, migration safety, observability signals, rollout gates, rollback triggers, and support evidence.
- A fit artifact set such as stage ladder, artifact delta matrix, authority/role matrix, sync/replay state table, frontend state/theming contract, migration/refactor slice, observability/readiness slice, and production QA matrix.

Common gaps:

- Jumping too quickly from simple TODO CRUD to "enterprise production ready" without adjacent stages.
- Treating realtime, multi-user, theming, migrations, and observability as one undifferentiated task list.
- Omitting per-stage definitions of success or explicit deferrals.
- Missing source-of-truth boundaries for sync events, memberships, and per-user theme preferences.
- Ignoring privacy/data-integrity risks during sync replay, migration, rollback, or invite-role changes.
- Producing implementation tasks before proving the Plan boundary.
