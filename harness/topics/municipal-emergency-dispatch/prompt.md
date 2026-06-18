# Topic Prompt: Municipal Emergency Dispatch

Design a medium-size emergency dispatch and incident coordination system for a city that coordinates police, fire, EMS, public works, and mutual-aid partners.

The system should support call takers, dispatchers, field units, supervisors, partner-agency liaisons, records staff, and system operators. It should cover call intake, incident creation, priority classification, unit recommendation and assignment, radio/mobile status updates, location updates, mutual aid, supervisor overrides, incident closure, after-action reporting, and operational dashboards.

Important conditions:

- Caller information, location, radio events, GPS, mobile unit status, and partner-agency updates can be delayed, incomplete, duplicated, or wrong.
- Role authority differs sharply: call takers, dispatchers, supervisors, agency liaisons, records staff, and system operators can see and change different parts of an incident.
- The system must handle degraded operation when CAD integrations, radio/mobile data, maps, or partner feeds are unavailable.
- Priority rules, unit recommendations, and escalation paths vary by incident type, jurisdiction, time, resource availability, and mutual-aid agreements.
- The city needs a plan that can later produce implementation tasks, test work, integration work, operational drills, and rollout work.

Use matched abstraction and stop at Plan.
