# Benchmark Topic: Notification Preferences Center

id: `notification-preferences-center`
target complexity: `C2`
primary disciplines: PM, design, development, QA

## Request

Plan a notification preferences center for a B2B SaaS app. Users should control email and in-app notifications for workspace activity, billing alerts, security alerts, product updates, and weekly summaries.

The current product has scattered unsubscribe links and hardcoded defaults. The new work should let users review current settings, update preferences, and understand which notifications cannot be disabled because of security or legal requirements.

## Practical Artifact Contract

Required artifacts:

- Product brief slice: goal, users, non-goals, and policy constraints.
- Preference workflow or state table: view, edit, save, validation, and required-alert behavior.
- UX behavior inventory: settings groups, disabled controls, confirmation/error states, and empty/loading states.
- Engineering contract: preference data shape, update API, and default/backfill behavior.
- QA matrix: required alerts, optional alerts, save failure, permission edge cases, and regression coverage.

## Completion Controls

A controlled answer must make these decisions reviewable:

- Which notification types are required vs user-controlled.
- Whether preferences are per-user, per-workspace, or both.
- How defaults and existing unsubscribe records are migrated.
- What QA evidence proves required alerts cannot be disabled.

## Growth Checks

To grow complexity, add deliverability failures, admin-managed policies, or analytics instrumentation. Do not add compliance-heavy auditing unless intentionally moving toward C3/C4.
