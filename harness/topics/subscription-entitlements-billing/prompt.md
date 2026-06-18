# Topic Prompt: Subscription Entitlements And Billing

Design a medium-size subscription entitlements and billing system for a B2B SaaS company that sells plans, add-ons, usage-based products, and negotiated enterprise contracts.

The system should support customer admins, internal support, finance operations, product services that consume entitlement decisions, and integration operators. It should cover account setup, plan changes, trials, seat counts, usage metering, entitlement checks, invoicing, credits, refunds, dunning, contract exceptions, and revenue/usage reporting.

Important conditions:

- Product services need low-latency entitlement decisions, but billing provider webhooks and usage events can arrive late, duplicate, or out of order.
- Pricing and entitlement rules can vary by product, plan, account contract, time period, seat type, usage tier, trial status, and promotional credit.
- Support and finance staff can apply manual credits, override account status, reverse mistakes, and handle chargebacks, but those actions require audit trails and reconciliation.
- The company needs a plan that can later produce implementation tasks, test work, integration work, finance reconciliation work, and rollout work.

Use matched abstraction and stop at Plan.
