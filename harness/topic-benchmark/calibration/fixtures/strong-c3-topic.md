# Calibration Fixture: Strong C3 Topic

id: `strong-c3-topic`
target complexity: `C3`
primary disciplines: PM, design, development, QA

Plan a saved-search feature for a marketplace web app. Users can create a saved search from current filters, name it, receive optional weekly email alerts, edit the saved search later, and delete it.

Required artifacts:

- Product brief slice: user problem, success metric, non-goals, and alert policy.
- User workflow: create, name, save, edit, delete, alert opt-in/out, and empty states.
- Engineering contract: saved search data shape, filter URL serialization, alert preference field, and delete behavior.
- QA matrix: create/edit/delete, duplicate names, invalid filters, alert opt-in/out, permissions, and email-unsubscribe regression.

Completion controls:

- Decide whether saved searches are per-user or workspace-visible.
- Explain how saved filter state maps to URLs.
- Show what QA evidence proves alert opt-out is respected.
- Keep rollout lightweight; no high-risk data migration is required.
