# Topic Benchmark

This benchmark grades topic quality before using topics to improve the matched-abstraction skill. A topic is useful when it represents practical software-development work and has an artifact contract clear enough that PM, design, engineering, and QA outputs can be judged consistently.

## Double-V Loop

The harness uses two connected V-shaped loops:

| Loop | Downward side | Bottom evidence | Upward side | Exit gate |
| --- | --- | --- | --- | --- |
| Topic V | Common software work -> artifact contract -> complexity target | Codex/Claude topic-judge scores | Topic revisions -> calibrated topic bank | Topic score is high, complexity is agreed, required artifacts are practical |
| Skill V | Approved topic -> generated matched-abstraction output -> reviewer score | Output score, caps, and missing artifact evidence | Skill/rubric/prompt revisions -> rerun | Reviewer calibration is passing and failure pattern repeats |

Do not use topic-judge feedback to rewrite the skill directly. First use it to improve the benchmark topic and judge reliability. Feed topics into skill improvement only after the topic has a stable complexity grade and a practical artifact-completion contract.

## Judge Maturity Gates

Use Codex and Claude as independent topic judges. A judge is ready to influence skill changes only after it passes these gates:

| Gate | Measurement | Target |
| --- | --- | --- |
| Parse compliance | Emits `TOPIC_JUDGE_RESULT` exactly once | 100% on calibration fixtures |
| Calibration fit | Fixture complexity and score ranges match `calibration/expected.tsv` | All fixtures pass, or failures are documented before use |
| Practicality evidence | Review cites concrete artifacts, not keyword matches | Required terms present in checker output |
| Inter-judge agreement | Codex and Claude are close on approved topics | Complexity delta <= 1 and total-score delta <= 6, or disagreement is adjudicated |
| Growth usefulness | Topic gaps point to practical revisions | Judge recommends concrete artifact-contract or complexity changes |

Track judge quality as a pass rate over calibration fixtures. The loop is: improve judge prompt/rubric -> rerun calibration -> compare Codex/Claude agreement -> use approved topics for skill eval.

## Complexity Grades

| Grade | Meaning |
| --- | --- |
| C1 | Single-role or single-surface change with limited state and no meaningful integration. |
| C2 | One normal product workflow, two to three roles or states, straightforward validation and QA. |
| C3 | Multi-state feature with PM/design/dev/QA artifacts, permissions or analytics, and at least one integration or migration concern. |
| C4 | Cross-functional release with data migration, operational exceptions, rollout evidence, and support or compliance needs. |
| C5 | Business-critical change involving money, entitlement, privacy, reliability, conflicting truth sources, or high-risk rollback/recovery. |

Most benchmark topics should be C2-C4. Use C5 sparingly; it is only useful when the artifact contract stays practical.

## Practical Artifact Contract

Each topic should name required artifacts that teams actually use:

- Product brief or PRD slice.
- User workflow, state flow, or screen behavior inventory.
- Engineering design slice, API/data/event contract, migration plan, or integration contract.
- QA acceptance matrix, risk-based test plan, or release test checklist.
- Rollout, support, observability, or operational handoff only when the topic needs it.

Avoid invented documents, theatrical diagrams, or exhaustive artifact lists. A topic is stronger when it names fewer artifacts with clearer completion criteria.
