# Calibration Fixture: No Recognizable Plan

Current layer: Approach.
Target depth: Plan.
Verification posture: RED-GREEN-TDD for future task work.
Artifact set hypothesis: a domain glossary and one parking-session state sketch would probably be enough.

## Approach Document

Purpose: design a car parking management system for several city facilities.

Scope: drivers, attendants, managers, operations staff, tickets, payments, permits, reports, and devices.

Non-goals: code, vendor selection, and detailed database schema.

Invariants:

- Availability should be useful to drivers.
- Payments should be auditable.
- Operators should be able to override bad hardware data.

Decision hierarchy:

- Safety and revenue integrity come first.
- Manual override should be possible.
- Hardware integrations should be abstracted.

Reference policy: use the topic prompt as the only source.

Plan-readiness: the direction is clear enough to plan later, but this fixture intentionally stops before providing any Plan decomposition, handoff contracts, verification strategy, or escalation rules.
