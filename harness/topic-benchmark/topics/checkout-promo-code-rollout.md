# Benchmark Topic: Checkout Promo Code Rollout

id: `checkout-promo-code-rollout`
target complexity: `C4`
primary disciplines: PM, design, development, QA, operations

## Request

Plan promo-code support for a subscription checkout flow. Customers should enter a promo code during checkout, see discount effects before payment, and receive correct invoice and receipt details.

Promos can be percentage, fixed amount, first-month-only, or multi-month. Some plans and regions are excluded. Finance needs predictable reporting, and operations needs a safe rollout because incorrect discounts affect revenue.

## Practical Artifact Contract

Required artifacts:

- PRD slice: target users, business rules, non-goals, metrics, and finance constraints.
- Checkout UX states: empty code, valid code, invalid code, expired code, excluded plan/region, payment failure, and receipt display.
- Pricing rule examples: normal case, excluded case, precedence conflict, and rounding/tax display expectations.
- Engineering contract: promo validation API, checkout session data, invoice metadata, and provider reconciliation surface.
- QA matrix: rule precedence, payment provider behavior, receipt/invoice correctness, rollback, and regression tests.
- Rollout plan: feature flag, limited cohort, monitoring, support playbook, and rollback trigger.

## Completion Controls

A controlled answer must make these decisions reviewable:

- Which system owns promo validation and final discount truth.
- How conflicting promos, plan exclusions, and expired codes are handled.
- What finance/reporting evidence proves discounts were applied correctly.
- What rollout evidence is required before broad launch.

## Growth Checks

To grow complexity, add stacked promotions, sales-generated contracts, chargebacks, or tax-provider reconciliation. Do not add a full billing-system redesign unless intentionally moving to C5.
