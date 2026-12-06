---
name: af-performance-cost
description: Measure and improve an app's speed, smoothness, memory, battery, size and running cost - start time, dropped frames, idle work, long lists, bundle size, database queries, backend instances, AI tokens and cache hits. Use when the app feels slow or heavy, before release, when a bill surprises, when asked to optimise, or to check RAM / CPU concerns.
---

# Performance and cost

Rule one: **measure, then change, then measure again.** An optimisation without a before and an after number is a
guess with side effects.

## Measure under honest conditions

- Use a **release build**. Development builds are several times slower and say nothing about users.
- Quiet machine: a build, an emulator and a bundler running at once will fake a performance problem. If a number
  looks terrible, re-measure with the machine idle before believing it, and record both.
- Separate the app from its surroundings: a slow PC is not a slow app. Check which process owns the CPU.
- A low-end device or a throttled emulator tells you more than a flagship.
- Realistic data: years of history, not a demo's two weeks. If the demo generator cannot make it, say the
  measurement was not possible instead of inventing a conclusion.

## What to measure, and how (Android examples)

| What | How | Healthy sign |
|---|---|---|
| Cold start | `adb shell am start -W -n <package>/.MainActivity` → TotalTime | Under about a second to first frame on a mid device |
| Smoothness | `adb shell dumpsys gfxinfo <package> reset`, do the action, read percentiles and janky frames | 90th and 99th percentile near the frame time |
| Idle work | Same, with the screen untouched for 5 s | Almost no frames drawn; nothing animates off-screen or after it finished |
| Memory | `adb shell dumpsys meminfo <package>` → TOTAL PSS | Stable across screens; no growth when opening and closing the same screen ten times |
| App size | The release artefact; the web export's JS total and gzip | Known, with the biggest contributors named |
| Query time | Time the data layer's slowest calls with realistic rows | No query on the main path over a few milliseconds; indexes for what is filtered or sorted |
| Web bundle | Production export, per-file sizes | Languages and heavy screens loaded on demand if the web matters |

iOS: Instruments (Time Profiler, Allocations, Animation Hitches). Web: the browser's performance panel,
`performance.getEntriesByType`, and the Core Web Vitals (loading, responsiveness, layout stability) measured on a
throttled phone profile. Pipelines and APIs: duration and cost per run or per request, at the 50th and 99th percentile.

## The usual causes

- **Rendering everything**: a list that draws every row ever recorded. Page it or virtualise it.
- **Work that never stops**: looping animations, intervals that keep ticking after their purpose ended, a timer
  re-rendering a whole screen twice a second. Stop at the end; tick only the smallest component.
- **Re-rendering the world**: one piece of state at the top re-rendering every row. Keep state near its use;
  memoise rows; let the compiler optimise by fixing what makes it skip a component.
- **Synchronous work on the UI thread**: big JSON parsing, image decoding, a slow query in a render path.
- **Third-party views**: ad and web views are heavy while loading. Load them where a pause is natural (a rest
  screen), never in the middle of an input flow, and measure with and without.
- **Start-up weight**: every language file, every screen and every font loaded before the first frame.

## Database and query discipline

- **Full-history SQL aggregates vs truncated display windows:** never derive lifetime account balances, net worth, or
  counters from `LIMIT 200` UI feed queries — compute aggregates directly in SQL.
- **Scoped cycle rollups:** bound monthly or periodic budgets strictly to the active cycle and descendant category
  subtree.
- **No N+1 loops or correlated subqueries:** replace per-row queries and correlated subqueries with batched `IN (...)`
  queries, and index all foreign-key join columns.
- **Chronological FTS rebuilds:** on backup restore, rebuild full-text search indexes chronologically
  (`ORDER BY occurred_at ASC`) so bounded recency fallbacks keep the newest items searchable.

## Battery

A screen left open should cost almost nothing. Check idle frames, wake locks (keep-awake only while a workout or
timer runs), location and sensors (off unless in use), and background work (scheduled by the OS, not polled).

## Running cost

- **Per call**: log usage (see `af-backend`, `af-ai-features`). For AI: input, cached input, output tokens.
  Multiply by current prices; write cost per feature use.
- **Per user per month**: normal and heavy user, free and paid. A free user must have a ceiling.
- **Cache hits are money**: verify them with two identical-prefix calls; restructure the request until the second
  call shows cached tokens.
- **Database**: reads on restore, writes per session, storage growth, automatic indexes on collections never
  queried. Temporary records expire.
- **Functions**: instance caps, memory size, timeouts, cold starts where users wait.
- **Budget alert** on the cloud project, and a monthly look at the bill against the estimate.

## Reporting

For each finding: the number before, the change, the number after, the conditions. When nothing needs fixing, say
so with the numbers. When something could not be measured, say what would be needed to measure it and put it in
the backlog.

## Gate

Start time, frames on the core flow, idle frames, memory and artefact size are written down from a release build
on a quiet machine. The monthly cost estimate exists for two user counts. Every list that can grow is bounded.
