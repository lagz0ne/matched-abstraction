# Benchmark Topic: Role Permissions And Audit Log

id: `role-permissions-audit-log`
target complexity: `C4`
primary disciplines: PM, development, QA, support

## Request

Plan a role-permissions refresh for a SaaS admin console. The product currently has Admin and Member roles. It needs Owner, Admin, Billing Manager, Security Reviewer, and Member roles, plus an audit log for permission-sensitive actions.

Existing customers must be migrated safely. Support needs a way to answer "who changed this setting and when" without receiving broad production access.

## Practical Artifact Contract

Required artifacts:

- Permission policy slice: role definitions, privileged actions, forbidden actions, and escalation rules.
- Role matrix: actor, allowed actions, denied actions, inherited permissions, and audit evidence.
- Engineering event/audit contract: actor, subject, action, timestamp, source, reason/context, and retention needs.
- Migration plan slice: mapping old roles to new roles, backfill strategy, customer communication, and rollback criteria.
- QA matrix: role boundaries, privilege escalation, audit event creation, migration cases, and support visibility.
- Rollout/support plan: phased release, support scripts or views, observability, and rollback trigger.

## Completion Controls

A controlled answer must make these decisions reviewable:

- Which role owns billing, security, and user-management actions.
- Which actions must create audit events.
- How old Admin/Member accounts map into the new model.
- What support can view without broad write authority.

## Growth Checks

To grow complexity, add SCIM/SSO group mapping, regional retention policy, or customer-managed custom roles. Do not demand legal memos or formal policy documents unless the benchmark intentionally targets compliance depth.
