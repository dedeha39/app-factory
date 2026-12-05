---
name: af-operations
description: Keep a released app healthy - what to watch each day and week, alerts and budgets, switching a feature off without a release, handling an incident, support, backups of server data, dependency and platform updates, store policy changes, and retiring features safely. Use after any release, when something breaks in production, when a bill or an error rate jumps, when planning maintenance, or when the owner asks what needs looking after once the app is live.
---

# Operations after release

Shipping is the middle of the work. A released app with real users is a small service, and a service needs a
caretaker with a routine.

## The routine

Write it as a checklist in `docs/plan/operations.md` and record each pass in the journal in one line.

**Daily for the first two weeks after a release, then weekly:**

- Crash-free rate and the top three crashes.
- Error rate and duration of each backend function; anything new in the error log.
- The usage log: calls per day, cost per call, cache-hit rate. A change in shape matters more than the level.
- Store reviews and support mail.

**Monthly:**

- The cloud bill against the estimate, by service. Find the reason for any line that grew faster than users.
- Records that should expire: spot-check that they do.
- Package audit for the app and the backend; framework and SDK releases; store policy announcements.
- A restore drill: back up, wipe a test device, restore.
- Keys and tokens: anything to rotate? Anyone who should lose access?

## Alerts instead of memory

- A **budget alert** on every cloud project, at a level that would surprise the owner.
- Alerts on function error rate and on crash-free rate dropping below a floor.
- A spending cap or hard quota on anything that calls a paid API.
- Alerts go somewhere the owner actually looks. An alert nobody reads is decoration.

## Switches

Every risky or costly feature can be turned off without shipping a build:

- Server-side features: an environment variable or remote configuration read on each call.
- App-side features: remote configuration with a safe default when it cannot be fetched.
- Limits, model names and prices are configuration (see `af-backend`).
- Test each switch once before it is needed. Document where the switches are in `docs/plan/operations.md`.

## When something breaks

1. **Stop the harm first**: turn the feature off, halt the staged rollout, or roll the backend back. Understanding
   comes second.
2. **Tell the owner** in plain words: what users see, how many, what has been done, what happens next.
3. **Find the cause** with evidence, not a guess. Reproduce it on an emulator or with a test.
4. **Fix with a test** that fails without the fix. Search for the same mistake elsewhere.
5. **Write the bug file**, including how it got past the checks and which gate or test now catches it.
6. If user data was exposed or lost, that is a legal matter with deadlines in many countries: tell the owner at
   once so they can get advice.

Never "fix" production by hand-editing live data without a script that was first run against a copy.

## Environments

- At least two backend projects: one the app in the store uses, one for testing. Test accounts, test payments and
  load never touch the live one.
- Local emulators for everyday development.
- The build that testers get can point at the test project; the store build points at production. The app shows
  which one it is somewhere unobtrusive (a line in settings).
- Deploy to test, verify, then deploy the same commit to production.

## Server data safety

- Scheduled exports or point-in-time recovery for the production database, and one restore of them tried.
- Security rules and indexes are in the repository and deployed from it, never edited only in a console.
- A record of who can deploy, who can read production data, and how access is removed.

## Updates

- **Framework and SDK upgrades** follow the framework's own upgrade guide, on a branch, with the full release
  smoke test. Read the changelog for anything touching storage, navigation, permissions or billing.
- **Stores raise the minimum target platform version every year** and announce policy changes with deadlines:
  put each deadline in `owner-actions.md` when it is announced.
- **Provider changes**: model versions are retired, prices change, APIs deprecate. The model id is configuration;
  keep one alternative provider behind the same interface where it is cheap to do so.
- A dependency that stops being maintained is replaced before it blocks an upgrade, not after.

## Support

- A support address that is read, shown in the app and on the store page.
- A feedback action that fills in app version, platform and device.
- Saved answers for the common questions; each common question is also a design bug to fix.
- A way for a user to export and to delete their data without writing to anyone.

## Retiring something

Removing a feature, a field or an old data format: announce it in the release notes, keep reading the old format
for at least one major version, migrate data forward, and delete server-side records with a script that reports
what it removed. Old app versions keep calling old endpoints for years: version the API and keep the old shape
answering, even if only with a polite "please update".

## Gate (one month after release)

- The routine exists, has been run each week, and its lines are in the journal.
- Budget and error alerts fired at least once in a test and reached the owner.
- Every switch was tried. A restore drill succeeded.
- The test environment is separate from production.
