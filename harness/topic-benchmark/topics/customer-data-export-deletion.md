# Benchmark Topic: Customer Data Export And Deletion Requests

id: `customer-data-export-deletion`
target complexity: `C5`
primary disciplines: PM, design, development, QA, support, compliance

## Request

Plan a customer data export and deletion request workflow for a B2B SaaS app. Workspace owners can request an export of personal data or ask for a user's personal data to be deleted. Support and compliance staff need review and exception handling before irreversible deletion runs.

Data exists in the primary app database, file attachments, audit logs, analytics events, billing records, support tickets, and third-party processors. Some records must be deleted, some anonymized, some retained for legal/security reasons, and some reconciled through processor callbacks.

## Practical Artifact Contract

Required artifacts:

- Policy brief slice: request types, user roles, retention exceptions, non-goals, and escalation rules.
- Request workflow: intake, identity/authority check, preview, approval, export generation, deletion/anonymization, processor confirmation, and closure.
- Data inventory: source, action, owning team, retention exception, processor dependency, and evidence produced.
- Engineering contract: request state, job/event shape, idempotency, audit evidence, and reconciliation status.
- QA matrix: permissions, export completeness, retained-record exception, deletion idempotency, processor failure, and rollback/stop conditions.
- Support/compliance handoff: customer messaging, evidence packet, manual hold, and escalation trigger.

## Completion Controls

A controlled answer must make these decisions reviewable:

- Who can request, approve, pause, or cancel export/deletion work.
- Which data is deleted, anonymized, retained, or delegated to processors.
- How irreversible actions are previewed, audited, and reconciled.
- What QA evidence proves retained exceptions and processor callbacks are handled.

## Growth Checks

To grow complexity, add regional policy variants, legal hold, enterprise contract exceptions, or processor SLA reporting. Do not demand a legal memo or full data warehouse lineage unless intentionally expanding beyond product delivery planning.
