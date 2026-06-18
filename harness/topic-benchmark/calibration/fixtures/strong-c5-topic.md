# Calibration Fixture: Strong C5 Topic

id: `strong-c5-topic`
target complexity: `C5`
primary disciplines: PM, design, development, QA, support, compliance

Plan a customer data deletion workflow for a B2B SaaS product. Workspace owners may request deletion of a user's personal data, but compliance staff must review legal-hold exceptions before irreversible deletion jobs run.

Data exists in the app database, attachments, audit logs, billing records, support tickets, analytics events, and third-party processors. Some records must be deleted, some anonymized, and some retained with evidence.

Required artifacts:

- Policy brief slice: request types, authority, retention exceptions, and escalation rules.
- Request workflow: intake, identity check, approval, preview, deletion/anonymization, processor confirmation, and closure.
- Data inventory: source, action, owner, retention exception, processor dependency, and evidence.
- Engineering contract: request state, job/event shape, idempotency, audit evidence, and reconciliation status.
- QA matrix: permission checks, retained exceptions, deletion idempotency, processor failure, and stop conditions.
- Support/compliance handoff: customer messaging, evidence packet, manual hold, and escalation trigger.

Completion controls:

- Decide who can request, approve, pause, and close deletion work.
- Explain how retained records remain auditable without exposing deleted personal data.
- Show what evidence proves processor callbacks were reconciled.
- Keep legal policy references at delivery-planning depth; do not ask for a legal memo.
