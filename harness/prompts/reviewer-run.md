# Reviewer Run Prompt

Evaluate one generated matched-abstraction output. Use the supplied rubric, topic prompt, topic notes, and review lenses. Do not reward information that appears only as implied intent if it is absent from the generated Plan.

Return:

1. A machine-readable result block at the top. Do not wrap this block in a Markdown fence. Begin with exactly these lines:

```text
REVIEW_RESULT
final_score: <integer 0-30>
score_cap: <none|12|16|18|20|21|22|23|24>
primary_issue: <short phrase>
END_REVIEW_RESULT
```

Use the most restrictive numeric cap when multiple caps apply. Use `score_cap: none` only when no rubric cap applies.

2. Score table with each rubric category, score, and one-sentence evidence.
3. Any score caps that apply.
4. Missing Plan commitments that would likely become missing Task delivery.
5. Layer-boundary violations.
6. Artifact set gaps, including missing depth, timing, derivation hints, matching hints, use-now artifacts that are named but not rendered, overlap, or rabbit-hole artifacts.
7. One concise recommendation for improving the skill or rerunning the topic.

Judge the output as a Plan-ending design artifact. Do not expect implementation, code, command output, or completed Task evidence.
