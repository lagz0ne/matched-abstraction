# Benchmark Topic: Bulk CSV Import Error Recovery

id: `bulk-csv-import-error-recovery`
target complexity: `C3`
primary disciplines: PM, design, development, QA, support

## Request

Plan a bulk CSV import flow for customer admins importing contacts into a SaaS CRM. The import should validate headers, preview rows, create valid contacts, report row-level errors, and let admins fix or download failures without losing successful imports.

The existing importer is synchronous, fails the whole file on the first bad row, and gives support little evidence for debugging.

The replacement should process imports asynchronously and create contacts through the existing contact-create service so validation, dedupe, and audit behavior stay consistent with single-contact creation.

## Practical Artifact Contract

Required artifacts:

- Product brief slice: user goal, success metric, non-goals, and import limits.
- Import state flow: upload, parse, preview, processing, partial success, failed, retry, and cancel.
- Error UX inventory: row-level validation, downloadable error file, progress state, and support-facing evidence.
- Engineering data contract: import job, row status, idempotency key, validation result, and error export.
- QA matrix: file format, bad headers, duplicate rows, partial success, retry, cancellation, and large-file handling.
- Support handoff: what logs/job IDs/errors support can use without direct database access.
- Release risk note: feature flag or staged enablement, import-job monitoring, alert threshold, and rollback/disable path.

## Completion Controls

A controlled answer must make these decisions reviewable:

- Whether partial success is allowed and how created contacts are identified.
- How retries avoid duplicate contacts.
- Which errors are user-fixable vs support/escalation cases.
- How progress and completion are observable.
- What minimal release evidence proves the importer can be enabled safely.
- How the async import job hands off to the existing contact-create service without bypassing validation or audit behavior.

## Growth Checks

To grow complexity, add tenant-specific validation, background queue failure, permission boundaries, or audit history. Keep the artifact set practical; do not require full database schema, pixel-perfect mocks, or a full operations runbook.
