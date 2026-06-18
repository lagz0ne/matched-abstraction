# Topic Prompt: Home Health Care Scheduling

Design a medium-size home health care scheduling and visit operations system for a regional provider serving patients across several counties.

The system should support intake coordinators, schedulers, clinicians, caregivers, supervisors, billing/compliance staff, patients or family contacts, and integration operators. It should cover referral intake, eligibility checks, care plan scheduling, caregiver assignment, route and travel constraints, visit confirmation, mobile visit notes, missed or late visits, manual corrections, and operational reporting.

Important conditions:

- Caregiver assignments must respect credential, skill, availability, geography, visit-window, patient preference, and continuity-of-care constraints.
- Mobile devices can be offline during visits, and visit start/stop events or notes can sync late or conflict with manual corrections.
- Eligibility, authorization, and care-plan data come from external EHR, payer, and referral sources that can lag or disagree.
- Supervisors can override schedules or visit records in urgent cases, but privacy, auditability, compliance, and downstream billing evidence matter.
- The operator needs a plan that can later produce implementation tasks, test work, integration work, compliance review work, and rollout work.

Use matched abstraction and stop at Plan.
