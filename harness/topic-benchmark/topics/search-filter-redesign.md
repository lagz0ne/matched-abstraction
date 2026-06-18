# Benchmark Topic: Search Filter Redesign

id: `search-filter-redesign`
target complexity: `C3`
primary disciplines: PM, design, development, QA

## Request

Plan a search filter redesign for a marketplace web app. Users should filter listings by category, price range, location, availability, rating, and seller type. The current filters are hard to scan, reset unpredictably, and generate inconsistent URLs for shared searches.

The change should improve usability while preserving SEO-safe URLs, analytics, accessibility, and backend query performance.

## Practical Artifact Contract

Required artifacts:

- Product brief slice: user problem, success metrics, non-goals, and rollout risk.
- Filter behavior inventory: apply, clear, reset, deep link, no results, loading, and invalid parameter behavior.
- UX/accessibility notes: control types, keyboard behavior, screen-reader labels, responsive layout, and empty/error states.
- Engineering query/API contract: URL parameters, defaults, sort/filter interaction, pagination, and analytics events.
- QA matrix: filter combinations, deep links, reset behavior, accessibility checks, analytics events, and performance smoke tests.

## Completion Controls

A controlled answer must make these decisions reviewable:

- Which filters are independent vs dependent.
- How URL state maps to query state.
- What "clear all" and browser back/forward should do.
- Which QA checks prevent broken deep links and analytics drift.

## Growth Checks

To grow complexity, add saved searches, personalization, inventory freshness, or A/B testing. Avoid demanding high-fidelity designs or search ranking math unless intentionally raising complexity.
