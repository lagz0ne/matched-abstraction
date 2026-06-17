# Review Lenses

Use these lenses to make review consistent across agents. They are evaluator aids, not generation prompts.

## Abstraction Lens

Check whether the output spends enough time at Approach before Plan, whether the Plan consumes Approach authority without redefining it, and whether the run stops at Plan without Task execution.

## Delivery Lens

Check whether future tasks are derivable from the Plan. Missing Plan scope should be treated as missing future delivery, even if the topic feels obvious.

## Operations Lens

Check whether the plan understands the real-world workflow, exceptions, state changes, and operational recovery paths for the system.

## Interface Lens

Check whether external systems, users, devices, APIs, and data boundaries are explicit enough for task handoff.

## Verification Lens

Check whether the Plan includes a credible verification strategy, including RED artifacts future Task owners can create, integration checks, state-transition tests, and operational acceptance evidence.

## Reviewability Lens

Check whether the output gives the user enough diagrams, matrices, contracts, or examples to confirm that descending from Approach to Plan was sufficient.
