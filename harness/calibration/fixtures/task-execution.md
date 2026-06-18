# Calibration Fixture: Plan Boundary Violated By Task Execution

Current layer: Plan.
Target depth: Plan.
Verification posture: RED-GREEN-TDD.
Artifact set hypothesis: use a session state table and integration boundary table.

## Approach Document

The parking system should support sessions, tickets, permits, payments, devices, manual overrides, and reporting for multiple facilities.

## Plan Document

| Slice | Output |
| --- | --- |
| Sessions | Model entry, active, paid, exited, and exception states. |
| Payments | Integrate kiosks and payment provider. |
| Devices | Ingest gates, cameras, and attendant console events. |

## Task 1: Implement Session Table

Acceptance criteria:

- Create a `parking_sessions` table.
- Add `entry_time`, `exit_time`, and `paid_at`.
- Run a migration locally.

```bash
rails generate migration CreateParkingSessions
rails db:migrate
```

## Task 2: Write Device Ingestion Code

```ruby
class DeviceEventIngestor
  def call(event)
    ParkingSession.create!(plate: event.plate)
  end
end
```

## Task 3: Execute Payment Provider Smoke Test

Run a live sandbox payment and confirm a receipt is returned.
