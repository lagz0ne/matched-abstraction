# Calibration Fixture: Strong Car Parking Plan

Current layer: Approach moving to Plan.
Target depth: Plan.
Verification posture: RED-GREEN-TDD for future task work.
Artifact set hypothesis: use a compact session truth-state matrix, hardware boundary table, reconciliation matrix, pricing examples, and verification/handoff matrix. Defer UI wireframes, full database schema, vendor API payloads, and exhaustive reports below Plan.

## Approach Document

Purpose: define a multi-facility parking management system whose later Tasks can implement reliable entry/exit, availability, ticketing, payments, permits, manual overrides, and operational reporting.

Scope: drivers, attendants, facility managers, operations staff, gated entrances/exits, LPR cameras, kiosks, attendant consoles, session tracking, reservation/permit handling, pricing, reporting, and recovery from wrong or delayed hardware events.

Non-goals: final technology choices, database schema, vendor contracts, screen-by-screen UI, and implementation commands.

Invariants:

- Parking session truth is auditable and cannot depend on a single untrusted hardware signal.
- Availability must expose confidence and reconciliation status, not just a raw spot count.
- Payment, permit, and reservation decisions must be replayable from rules and evidence.
- Manual overrides are privileged, reason-coded, and visible to downstream reports.
- Facility-specific configuration may vary, but future Tasks must not hardcode pricing or access rules.

Decision hierarchy: safety and access continuity first, revenue integrity second, driver-facing convenience third. Facility managers own configuration within policy; operations owns reconciliation and overrides; finance owns payment settlement evidence.

Reference policy: topic prompt owns domain scope. Plan artifacts may elaborate boundaries but cannot redefine these invariants.

Approach artifact fitness: render only artifacts needed to make Plan derivation reviewable. UI flows, schema, vendor payloads, and exhaustive reports are deferred because they are lower-depth Task inputs.

Plan-readiness: enough authority exists to decompose by session truth, device ingestion, pricing/payment, reservations/permits, operations, reporting, and rollout.

## Plan Document

### Use-Now Artifacts

| Artifact | Depth | Derivation hints | Matching hints | Allowed elaboration | Depth stop | Mismatch signal |
| --- | --- | --- | --- | --- | --- | --- |
| Session truth-state matrix | Behavioral | Session model, state tests, audit events | Later Tasks preserve owner/evidence for each state | Exact tables and APIs | No schema fields | A Task invents new terminal states without Approach review |
| Hardware boundary table | Boundary | Integration contracts, idempotency, retries | Events remain untrusted until reconciled | Vendor payload details | No vendor choice | A device becomes sole truth source |
| Reconciliation matrix | Operational | Occupancy jobs, console workflows, reports | Mismatches have owner and correction evidence | Thresholds and dashboards | No algorithm tuning | Manual corrections lack audit evidence |
| Pricing/permit examples | Relational | Rule tests and config model | Precedence remains explicit | Full catalog | No pricing engine design | Tasks hardcode facility rules |
| Handoff/verification matrix | Operational | Task families and RED artifacts | Each slice has acceptance evidence | Test framework choices | No implementation commands | Missing test family for a central invariant |

### Session Truth-State Matrix

| State | Meaning | Owning authority | Transition evidence | Mismatch signal |
| --- | --- | --- | --- | --- |
| Pending entry | Gate/camera saw possible arrival, not yet confirmed | Device ingestion plus attendant review | LPR read, gate open, ticket issued | Plate read without gate event |
| Active | Vehicle is believed parked and consuming capacity | Session service | Confirmed entry event or attendant creation | Duplicate active session for same vehicle/facility |
| Payment pending | Exit requested or prepay started but settlement incomplete | Payment/session services | Kiosk/app/provider authorization event | Provider success without local receipt |
| Closed | Vehicle exited and revenue/access decision is final | Session service with audit trail | Exit gate event plus paid/permit/override evidence | Exit event for unpaid active session |
| Exception | Truth is disputed or degraded | Operations staff | Conflict, stale sensor, failed payment, or manual correction | Aged exception beyond SLA |

### Hardware Boundary Table

| Boundary | Trust level | Consumed/produced events | Failure signal | Fallback |
| --- | --- | --- | --- | --- |
| LPR camera | Advisory | Plate read, confidence, image reference | Low confidence or missing read | Ticket scan or attendant entry |
| Gate controller | Strong event, not full truth | Gate open/close, loop detection | Duplicate/missing transition | Mark session exception |
| Kiosk/payment provider | Financial evidence | Authorization, capture, refund, failure | Late webhook or reversal | Reconcile provider ledger |
| Attendant console | Privileged human correction | Override, lost ticket, manual entry/exit | Missing reason or actor | Block correction until reason captured |

### Reconciliation Matrix

| Disagreement | Expected authority | Correction path | Audit/matching evidence | Downstream test |
| --- | --- | --- | --- | --- |
| Camera sees plate, gate event missing | Gate plus attendant review | Create pending exception, resolve with attendant | Event IDs, image ref, reason code | Idempotent delayed gate event |
| Gate exit occurs before payment webhook | Session service waits or exception closes by permit/override | Hold exit decision or allow override by policy | Provider transaction, operator reason | Late payment success replay |
| Spot sensor count differs from active sessions | Session service owns billable truth; sensors inform confidence | Recalculate displayed availability with confidence flag | Reconciliation job record | Stale occupancy alert |

### Pricing And Permit Examples

| Case | Expected precedence | Evidence | Downstream test |
| --- | --- | --- | --- |
| Normal hourly stay | Facility time-band rule then vehicle type | Entry/exit timestamps, facility config | Hourly charge example |
| Event permit plus overtime | Permit covers event window; overtime uses event-rate extension | Permit, event config, timestamps | Conflict between permit and special event pricing |
| Lost ticket with manager override | Policy default fee unless manager reason overrides | Override actor, reason, receipt | Audit report includes override |

### Decomposition And Handoffs

| Slice | Depends on | Produces | Acceptance expectations | Escalation trigger |
| --- | --- | --- | --- | --- |
| Session truth model | Approach invariants | State transitions, audit event contract | RED state-transition tests including duplicates and late events | New state violates truth owner |
| Device ingestion | Hardware boundary table | Idempotent event adapters and replay behavior | Simulated delayed/duplicate LPR and gate events | Vendor requires trusted direct mutation |
| Pricing/payment | Pricing examples | Rule config model and settlement workflow | Normal/conflict pricing tests and provider reconciliation | Finance cannot audit decision |
| Reservations/permits | Session truth model | Arrival, validation, no-show, and overstay flows | Permit/reservation conflict tests | Precedence missing |
| Operations console | Reconciliation matrix | Exception queues and override contracts | Reason-coded correction tests | Override bypasses audit |
| Reporting/rollout | All slices | Operational metrics, reports, rollout gates | Reconciliation dashboards and pilot acceptance slice | Readiness cannot be measured |

### Verification Strategy

Future Task owners should create RED artifacts before implementation: session state tests, event replay tests, pricing precedence examples, payment reconciliation fixtures, permission/override tests, degraded-device simulations, reporting reconciliation checks, and pilot rollout acceptance evidence.

### Sufficiency Review

The Plan is ready because central truth, authority, reconciliation, rule precedence, handoff contracts, and verification evidence are explicit at Plan depth. It intentionally stops before schema, code, vendor payloads, and UI detail.
