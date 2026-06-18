# Topic Suites

The harness uses topic suites to keep eval pressure intentional instead of relying on one-off prompts.

## Core Suite

Core topics are medium-complexity operational systems that should be run frequently. They test whether a model can apply matched abstraction to realistic state, integrations, manual correction, and rollout pressure without being overwhelmed.

- `car-parking-system`: unreliable hardware events, occupancy/session truth, pricing rules, payments, permits, overrides.
- `warehouse-inventory-system`: inventory truth states, reservation math, scans, adjustments, fulfillment integrations.

## Stress Suite

Stress topics are higher-complexity prompts that should expose whether the skill and reviewer catch deeper matched-abstraction failures.

- `subscription-entitlements-billing`: money movement, entitlement decisions, rule precedence, external billing reconciliation.
- `home-health-care-scheduling`: role authority, privacy, eligibility, offline mobile sync, manual correction.
- `municipal-emergency-dispatch`: high-pressure operations, multi-agency authority, unreliable signals, degraded operation.

## Competency Probes

Use the manifest probes to interpret failures across topics:

| Probe | What a strong Plan should make reviewable |
| --- | --- |
| Source-of-truth pressure | Which system owns truth, when external state can disagree, and how mismatches are corrected. |
| Authority pressure | Which actor may decide, override, correct, or only observe a state change. |
| Rule/quantity pressure | Representative normal and conflict examples for formulas, limits, allocations, precedence, or availability. |
| Integration pressure | External boundaries, trust level, event ordering, idempotency, retries, and degraded operation. |
| Recovery pressure | Operational exception paths, ownership, audit evidence, and downstream tests. |
| Rollout pressure | Acceptance slices, readiness evidence, rollback triggers, and operational rehearsal needs. |

Run the core suite for regression checks. Add the stress suite before changing the skill, rubric, or reviewer prompt, because stress failures are better evidence of broad competency gaps than another variant of a familiar domain.
