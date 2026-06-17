---
name: matched-abstraction
description: Use when design, planning, implementation, or delegation risks mixing abstraction layers or skipping from high-level intent to detail too quickly; triggers include architecture decisions, design artifacts, testing strategy, implementation plans, task handoffs, layered docs, orchestration, decomposition, verification strategy, and strategy-to-execution drift.
---

# Matched Abstraction

Use matched abstraction to move deliberately from high-level intent to detail. Approach constrains thinking, Plan decomposes coordination, and Task executes one bounded unit with evidence. These layers are checkpoints for review, not proof that every job needs exactly three documents. Choose the depth required by the job, spend enough time at each active layer to make its decisions reviewable, and descend only after the current layer is sufficient. Lower layers may cite higher or peer artifacts, but must not redefine them.

## First Move

Announce RED-GREEN-TDD as the verification posture for non-trivial work. Identify the current layer and the likely target depth before producing output. Explore locally answerable facts before asking the user.

Build an artifact hypothesis before asking for confirmation or moving downward. Name the documents, diagrams, matrices, examples, logs, prototypes, or other evidence that would help the user review whether the current abstraction is sufficient.

If a branch decision blocks the current layer, ask one branch-resolving question at a time. Include the recommended answer and the evidence behind it. If the current layer already allows a safe default, state the default and continue.

## Workflow

1. Approach: define purpose, scope, non-goals, invariants, decision hierarchy, reference policy, review artifacts, and Plan-readiness.
2. Plan: consume Approach authority and produce decomposition, dependency ordering, handoff contracts, verification strategy, escalation rules, and review artifacts.
3. Task: execute one bounded unit with scope, acceptance criteria, RED artifact, execution notes, verification evidence, and wrap-up.
4. Orchestrate: synthesize layer outputs, preserve authority direction, then verify.
5. Revisit: when a late discovery breaks a higher-layer boundary, stop expanding the lower layer, record the discovery, return to the owning layer, revise it, then regenerate affected lower-layer work.

One layer owner handles one layer. Do not proceed downward while the current layer has unresolved branch decisions or missing review artifacts that could materially change the next layer.

## Traversal Discipline

- Treat abstraction as a range from high intent to detailed evidence. Use Approach, Plan, and Task as the default checkpoints, and add named sublayers only when the job needs them, such as architecture, product design, test design, or migration strategy.
- Spend time inside the current abstraction before descending. Inspect purpose, constraints, interfaces, risks, unknowns, success conditions, and evidence needs at the layer's own level.
- Match supplementary artifacts to the nature of the layer. Architecture may need system, dependency, sequence, or decision diagrams. Design may need flows, wireframes, state models, or content inventories. Testing may need coverage maps, test matrices, fixtures, RED artifacts, and command evidence.
- Use artifacts to make review possible, not decorative. If an artifact is not created inline or persisted, name it, explain why it would help, and state whether the layer is still sufficient without it.
- Ask the user to resolve only the decision that cannot be safely inferred after local exploration and artifact hypothesis. Include the recommended answer.
- Define sufficiency as "bounded enough for the next layer", not "exhaustively complete."

## Layer Rules

| Layer | Owns | Must reject |
| --- | --- | --- |
| Approach | Intent, principles, invariants, non-goals, decision authority | Sequencing, file work, task lists, commands |
| Plan | Decomposition, dependencies, handoff contracts, verification strategy | New Approach decisions, file-level recipes, task checklists |
| Task | One executable unit, RED proof, implementation evidence, final announcement | Architecture changes, new decomposition, vague verification |

## Output Modes

Inline mode: when file persistence is unavailable, unnecessary, or explicitly forbidden, return document-shaped Approach, Plan, and Task outputs inline. Keep the same layer boundaries and state which persistence was skipped because of the request constraint.

Persistence mode: when the caller or repository provides a layer root, store artifacts under that root using `approach/`, `plan/`, and `task/` directories. Each persisted document needs `layer`, `topic`, and `references` frontmatter. Keep supplementary artifacts near the layer that owns them. Reference direction is top-down: Approach -> Approach; Plan -> Approach/Plan; Task -> Approach/Plan/peer Task.

Persisted docs should make review artifacts and review evidence explicit near the owning layer. Use clear headings when helpful, but do not treat heading presence as validation.

## Sufficiency Review

Matched abstraction is not mechanically provable from headings or keywords. Before claiming readiness, review the artifacts and evidence against the layer contract:

- Approach has scope, layer contract, and Plan-readiness.
- Plan names consumed Approach authority, decomposition, and verification strategy.
- Task has acceptance contract, RED artifact, and concrete command/result evidence.
- Each active layer states review artifacts or evidence for why descending is sufficient.
- References point only to allowed layers.
- No layer contains placeholders, hidden branch decisions, or work owned by another layer.

Use mechanical checks only for packaging, syntax, links, or executable task evidence where those checks actually test the artifact. Do not present structural lint as proof that the abstraction is matched.

## Resources

Read `references/layer-contract.md` when boundaries are unclear. Read `references/layer-prompts.md` only when delegating layer-owned work.

## Red Flags

- Approach output contains checkboxes, commands, sequencing, or file-edit recipes.
- Plan output reopens Approach decisions or collapses into a task checklist.
- Task output lacks RED evidence or says work is complete without commands/results.
- A lower layer becomes authority for a higher layer.
- The agent asks the user to approve descent before naming the artifact hypothesis and recommended path.
- The agent patches around a late discovery instead of returning to the layer whose boundary broke.
- The orchestrator edits through uncertainty instead of escalating upward.
