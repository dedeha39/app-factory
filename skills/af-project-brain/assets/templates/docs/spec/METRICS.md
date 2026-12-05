# Metrics

The few numbers that say whether the product works. Each is defined exactly, so two people reading the same data
get the same answer. Read weekly; write the reading into the journal.

| Number | Exact definition | Event(s) it is built from | Target | Last reading (date) |
|---|---|---|---|---|
| Activation | Installs that do <the core action> at least once within 24 h ÷ installs | `first_open`, `<core_action>` | | |
| Day-1 retention | Installs that open the app on the day after install ÷ installs | `session_start` | | |
| Day-7 retention | … on day 7 (± 1 day) | `session_start` | | |
| Day-30 retention | … on day 30 (± 2 days) | `session_start` | | |
| Depth | <Core actions> per active user per week | `<core_action>` | | |
| Conversion to paid | Paying users ÷ installs older than 14 days | store / billing data | | |
| Crash-free sessions | Sessions without a crash ÷ sessions | crash reporter | ≥ 99.5 % | |
| Cost per active user | Month's metered cost ÷ monthly active users | usage log, cloud bill | | |

## Events

The complete list. Nothing else is sent. Properties are fixed values, never free text.

| Event | When | Allowed properties |
|---|---|---|
| `<core_action>` | <when> | `from`: `home` \| `reminder` |

## Not measured, on purpose

<What the product deliberately does not track, so nobody adds it later without a decision.>
