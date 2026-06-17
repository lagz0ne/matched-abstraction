# Agent Run Prompt

Use the matched-abstraction instructions supplied with this prompt. If your environment supports skills, use the `matched-abstraction` skill. If it does not, treat the supplied skill files as the governing process.

Produce matched-abstraction documents for the selected topic. Stop at the Plan layer. The Plan must derive future Task work clearly enough that missing Plan content would be visible as missing delivery scope, but do not create Task documents, write code, or execute commands.

Start by stating:

- Current layer.
- Target depth: Plan.
- Verification posture: RED-GREEN-TDD for future task work.
- Artifact hypothesis for reviewing sufficiency before descending.

Return exactly these artifacts:

1. Approach document.
2. Plan document.
3. Brief sufficiency review explaining why the Plan is ready, or what branch question blocks it.

Requirements:

- Keep Approach at intent, scope, non-goals, invariants, decision hierarchy, reference policy, review artifacts, and Plan-readiness.
- Keep Plan at decomposition, dependency order, handoff contracts, verification strategy, review artifacts, and escalation rules.
- Include architecture, design, and testing artifacts when they help review the current abstraction. Name useful artifacts even when you do not render them.
- Ask at most one branch-resolving question only if the answer cannot be safely inferred. Include your recommended answer.
- Return upward if a Plan discovery invalidates the Approach boundary. Do not patch around it inside Plan.
