# Topic Judge Rubric

Use this rubric to judge whether a benchmark topic is practical, gradeable, and useful for growing matched-abstraction skill quality.

Return the machine-readable result block required by `harness/prompts/topic-judge-run.md`, then give evidence.

## Complexity Grade

Assign exactly one grade:

| Grade | Meaning |
| --- | --- |
| C1 | Single-role or single-surface change with limited state and no meaningful integration. |
| C2 | One normal product workflow, two to three roles or states, straightforward validation and QA. |
| C3 | Multi-state feature with PM/design/dev/QA artifacts, permissions or analytics, and at least one integration or migration concern. |
| C4 | Cross-functional release with data migration, operational exceptions, rollout evidence, and support or compliance needs. |
| C5 | Business-critical change involving money, entitlement, privacy, reliability, conflicting truth sources, or high-risk rollback/recovery. |

## Score Categories

Score each category from 0 to 5.

| Category | What to reward |
| --- | --- |
| Practicality | Common software-development work with artifacts teams would actually produce. |
| Role coverage | Meaningful PM, design, development, and QA surfaces without forcing every role into every topic. |
| Artifact contract | Required artifacts are named, bounded, and have completion checks. |
| Complexity clarity | The topic's complexity grade is inferable from constraints, risk, state, integrations, and rollout needs. |
| Control and answerability | The prompt is neither vague nor overconstrained; strong and weak answers would be distinguishable. |
| Skill-improvement value | The topic can expose matched-abstraction failures in layer traversal, derive/match continuity, handoffs, or verification strategy. |

Maximum score: 30.

## Growth-Run Guidance

For a growth run, judge the progression as well as the final stage. Reward adjacent stage changes, explicit complexity increments, artifact deltas tied to each stage, and success definitions that preserve prior decisions. Penalize growth runs that jump from a toy problem to an unrelated enterprise platform, repeat the same artifact set at every stage, or lack per-stage success criteria.

## Score Caps

- Cap at 12 if the topic lacks a concrete software-development problem.
- Cap at 16 if the artifact set is mostly bizarre, theatrical, or not used by ordinary product/design/dev/QA teams.
- Cap at 18 if there is no artifact-completion contract.
- Cap at 20 if complexity cannot be graded from the topic.
- Cap at 22 if fewer than two practical disciplines have meaningful work.
- Cap at 24 if the topic is answerable but has no useful growth path.
- Cap at 23 if a growth run lacks adjacent stage changes, per-stage artifact deltas, or definitions of success for complexity increments.

Apply caps after category scoring. Do not reward keyword lists unless the topic gives enough context for controlled answers.
