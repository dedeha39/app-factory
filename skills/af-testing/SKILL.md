---
name: af-testing
description: Test an app so that it stays correct - unit and property tests for logic, guard tests that read the source, architecture tests, emulator tests for backend and rules, scenario runs on a device, release smoke tests, and a test for every bug. Use when writing tests for a feature, deciding what to test, when a bug is fixed, when CI is red, or when asked "is this tested".
---

# Testing strategy

Rule: **everything gets a test**, including cases that do not fail today. The test is how the next change, by a
person or a model, finds out it broke something.

## The kinds of test, and what each is for

| Kind | Tests | Notes |
|---|---|---|
| Unit | Pure logic: calculations, parsing, limits, formatters | Fast, many. Move logic out of screens so it can be tested here |
| Property | Rules that must hold for any input | Random inputs via a property-testing library: "never negative", "round-trips", "order does not matter" |
| Data | Migrations, queries, backup and restore | Against a real in-memory database, migrated like the app migrates |
| Guard | The source itself | Read files and assert a rule: no `return null` in a screen, every animation asks for reduce motion, config value equals server value, CI pins its tools |
| Architecture | Imports | Layer rules and no cycles |
| Translation | Every key exists in every language with the same placeholders | Also: no hard-coded strings in screens |
| Emulator / RLS | Backend functions, security rules, Postgres RLS, sync | Local emulator or local Postgres suite (test non-owner & anon denials); never the live project |
| End-to-end (web) | Real pages in a real browser | A browser-automation runner for the three or four flows that earn or lose money; keep them few, they are slow |
| Contract (API) | The request and response shapes | Generated from the API description; a breaking change fails the build |
| Data quality (pipelines) | Row counts, nulls, ranges, uniqueness, freshness | As code, run with the pipeline; a failed check stops the load |
| Scenario | A person using the app | Written steps in `docs/plan/test-scenarios.md`, run on an emulator or device, with date and result |
| Real-model | AI answers on realistic data | Before shipping an AI change; answers recorded in the journal |
| Release smoke | The signed release build | Install over the previous version; data intact; starts; core flow; wrong links; a deliberate test crash |

## What to test for any function

- The normal case, and each boundary: zero, one, the limit, the limit plus one.
- Bad input: empty, `null`, `NaN`, negative, wrong type, a string where a number belongs, absurdly large.
- Time: clock set backwards, daylight-saving change, far future, unreadable stored date.
- Locale and units: decimal comma, the other unit system, the longest language.
- Idempotence: doing it twice.
- The promise in the name: if it is called `refund`, a test proves the count goes back.

## Guard tests (cheap, and they catch what reviewers forget)

A guard test reads source text and asserts a project rule. Write one whenever a class of mistake was found once:

- Every screen that can be opened with an id shows the missing view (no top-level `return null`).
- Every developer route is gated for release builds.
- Root `ErrorBoundary` guard: renders a localized retry view and never exposes raw `error.message`.
- Translation key parity across all locales, plus zero hardcoded raw color literals (`#HEX`/`rgb()`) or secrets in UI screens.
- Cross-boundary config/constant parity: client constants equal server defaults.
- Dependency & permission manifest creep guard: no server Admin SDKs or banned trackers in mobile bundles,
  `allowBackup: false`, and unapproved OS permissions are blocked.
- A sentence that carries a safety limit is present in the prompt.
- A screen never starts a paid call from an effect.
- Early **2-year scale CPU & RAM benchmark** (`two-years.perf.test`) before schema and queries lock in.

Include a self-check so the guard cannot rot silently: assert it scanned at least N files or found at least N
matches. A guard that scans nothing passes forever.

## Honest assertions

- Assert the value, not that "something" came back. `expect(x).not.toBeUndefined()` proves nothing.
- A test that cannot fail is worse than no test. When you write a guard, break the rule once and watch it go red.
- When a change makes old tests fail, read why before editing them. Update the test only when the behaviour change
  is intended, and leave a comment with the date and the reason.
- Fix the time zone and the clock for the whole run in a global setup, before the runtime starts. Changing `TZ`
  inside a test is not reliable across platforms: a test that depends on it passes on one machine and fails in CI.

## Vertical-slice TDD & bug diagnosis

- For non-trivial business logic, parsers, rules, and vertical slices: prefer the **`tdd`** skill loop (one failing test at a public seam → minimal code to pass → refactor during review).
- For stubborn bugs or performance regressions: use the **`diagnosing-bugs`** loop (build a reliable red reproducer → minimize → hypothesize → instrument → fix → regression test).

## Bugs

Every bug gets: a file in `docs/bugs/` (symptom, root cause, fix), and a test that fails without the fix. The file
names the test. The same class of bug is then searched for across the codebase; one occurrence found usually means
five exist.

## Scenarios

Write scenarios as a table: id, steps, expected, result, date, build. Group by area. Include the unhappy paths: a
photo that is not what the feature expects, the quota running out mid-flow, deleting the thing a screen is showing,
switching language or units mid-session, updating over an old install.

## Running

- Before every commit: typecheck, lint, full tests. A pre-commit hook runs them; never bypass it.
- CI runs the same, plus the private-terms check and the framework doctor, with pinned tool versions.
- Emulator tests have one command that sets up its own Java and ports.
- When a long suite passes the tool's time limit, let it finish in the background and read the result; do not
  assume.

## Gate

Each slice: tests for its logic and its edges, guards for anything found, scenarios run and dated. Before release:
the full suite green in CI and the release smoke test done on a device or emulator, written in the journal.
