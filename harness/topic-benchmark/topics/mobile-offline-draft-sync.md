# Benchmark Topic: Mobile Offline Draft Sync

id: `mobile-offline-draft-sync`
target complexity: `C4`
primary disciplines: PM, design, development, QA, support

## Request

Plan offline draft support for a field-service mobile app. Technicians can create and edit job notes, photos, checklist answers, and customer signatures while offline. When connectivity returns, drafts should sync without silently losing work.

The existing app only works online and support receives tickets about lost notes in low-connectivity sites.

## Practical Artifact Contract

Required artifacts:

- User workflow: create offline draft, edit draft, reconnect, sync success, sync conflict, and failed upload.
- Offline state model: local-only, queued, syncing, synced, conflict, failed, and abandoned states.
- Sync conflict contract: server-changed job, duplicate attachment, deleted job, stale checklist, and manual resolution behavior.
- Engineering contract: local draft identity, sync API/event shape, retry/idempotency behavior, and telemetry.
- QA matrix: offline creation, reconnect, duplicate retry, conflict handling, attachment failure, and no-data-loss regression.
- Support runbook slice: evidence support can request, user recovery steps, and escalation triggers.

## Completion Controls

A controlled answer must make these decisions reviewable:

- Which data can be edited offline and which cannot.
- How conflicts are detected and surfaced to technicians.
- What evidence proves a draft was synced or failed.
- What support can do when a user reports missing work.

## Growth Checks

To grow complexity, add multi-device editing, regulated signatures, background sync limits, or attachment compression. Avoid requiring a full mobile architecture document unless the benchmark is testing engineering depth.
