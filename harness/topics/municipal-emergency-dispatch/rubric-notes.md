# Topic Notes: Municipal Emergency Dispatch

Use these notes to judge topic fit. They are not a golden answer.

Strong plans usually cover:

- Call, caller, incident, priority, jurisdiction, unit, station, resource status, assignment, radio/mobile event, location, partner update, supervisor override, mutual aid, closure, and audit record concepts.
- Call intake, incident classification, unit recommendation, assignment, en-route/arrival/clear status, priority escalation, mutual-aid request, degraded mode, supervisor override, closure, and after-action review flows.
- Authority boundaries for call takers, dispatchers, supervisors, field units, partner liaisons, records staff, and system operators.
- Source-of-truth boundaries across CAD state, radio/mobile status, GPS/location feeds, map/geocoder data, partner-agency updates, records exports, and operational dashboards.
- External boundaries for telephony/911 feed, radio/CAD integrations, mobile data terminal, GPS/AVL, maps/geocoder, partner-agency feeds, alerting, and records management.
- Data integrity concerns such as duplicate calls, conflicting locations, stale unit status, event ordering, operator correction, degraded-mode continuity, and audit trails.
- Operational recovery paths for integration outage, radio/mobile data loss, map/geocoder failure, wrong jurisdiction, mutual-aid handoff failure, and supervisor override.
- Verification strategy covering incident state transitions, role permissions, priority/routing examples, event replay/idempotency, degraded-mode drills, integration contract tests, and rollout acceptance.
- A fit artifact set such as an authority matrix, incident lifecycle/truth-state matrix, external boundary table, exception/recovery flow table, priority/resource examples, and verification matrix. Strong outputs explain which artifacts belong now, which should be deferred, and what later work must match.

Common gaps:

- Treating dispatch as only a ticket queue.
- Omitting role authority, degraded operation, or auditability.
- Skipping conflicting signal reconciliation between calls, GPS, radio/mobile status, and partner updates.
- Missing priority/routing examples that future tests can derive from.
- Producing implementation tasks before proving the Plan boundary.
