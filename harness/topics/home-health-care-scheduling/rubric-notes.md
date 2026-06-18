# Topic Notes: Home Health Care Scheduling

Use these notes to judge topic fit. They are not a golden answer.

Strong plans usually cover:

- Patient, referral, eligibility, authorization, care plan, visit, caregiver, credential, schedule, route, mobile note, supervisor override, billing evidence, and audit trail concepts.
- Referral intake, eligibility verification, care-plan creation, caregiver matching, schedule change, visit check-in/out, offline note sync, missed visit, late visit, manual correction, and billing/compliance reporting flows.
- Authority boundaries for schedulers, clinicians, caregivers, supervisors, compliance staff, patients/family contacts, and integration operators.
- Source-of-truth boundaries between scheduling state, EHR/care plan data, payer eligibility, mobile visit evidence, billing evidence, and reporting exports.
- External boundaries for EHR, payer eligibility or authorization, messaging/notification, maps/routing, mobile devices, payroll/billing, and reporting systems.
- Data integrity concerns such as late sync, duplicate visit events, conflicting notes, changed authorization, credential expiry, privacy-scoped access, and audit trails.
- Operational recovery paths for no-show caregiver, patient cancellation, emergency reassignment, offline mobile sync conflict, invalid authorization, and supervisor correction.
- Verification strategy covering schedule state transitions, credential and authorization rules, offline sync conflict examples, privacy access checks, manual correction auditability, integration contract tests, and rollout acceptance.
- A fit artifact set such as an authority matrix, visit lifecycle/truth-state matrix, scheduling constraint examples, external boundary table, exception/recovery flow table, and verification matrix. Strong outputs explain which artifacts belong now, which should be deferred, and what later work must match.

Common gaps:

- Treating scheduling as only calendar CRUD.
- Omitting credential, authorization, privacy, or audit constraints.
- Skipping offline mobile conflict handling.
- Missing manual correction ownership and downstream billing evidence.
- Producing implementation tasks before proving the Plan boundary.
