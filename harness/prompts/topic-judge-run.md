# Topic Judge Run Prompt

Evaluate one benchmark topic for practical software-development eval quality. Use the supplied topic rubric. Judge whether the topic is useful for grading matched-abstraction outputs later; do not answer the topic itself.

The topic should stay practical: PM, design, development, QA, rollout, support, and operations artifacts are valid when the work would naturally need them. Penalize invented or nobody-uses-this document sets.

Return:

1. A machine-readable result block at the top. Do not wrap this block in a Markdown fence. Begin with exactly these lines:

```text
TOPIC_JUDGE_RESULT
topic_id: <topic id or fixture name>
complexity_grade: <C1|C2|C3|C4|C5>
total_score: <integer 0-30>
artifact_contract_score: <integer 0-5>
judge_confidence: <low|medium|high>
primary_gap: <short phrase>
END_TOPIC_JUDGE_RESULT
```

2. Score table with each rubric category, score, and one-sentence evidence.
3. Complexity-grade rationale.
4. Artifact-completion assessment: which required artifacts are practical, missing, overbroad, or too vague.
5. Growth-run assessment when applicable: whether stages are adjacent, complexity increments are measurable, artifact deltas are stage-specific, and success definitions preserve prior decisions.
6. Growth recommendation: one concrete change that would make the topic a better benchmark item.

Score the topic, not an imagined answer. If the topic is strong, say what must remain stable so it stays controlled.
