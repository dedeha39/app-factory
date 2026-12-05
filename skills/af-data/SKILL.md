---
name: af-data
description: Design and protect the app's data - schema, migrations, units and locale, sync and backup, cloud storage rules, retention and deletion, cost of reads and writes. Use when designing tables or documents, writing a migration, adding sync or backup, reviewing what is stored in the cloud and for how long, or when asked whether the data handling is correct.
---

# Data and database

Losing or corrupting a user's data is the one failure an app does not recover from. Everything here serves that.

Output: schema and migrations in code, a **data map** (`docs/spec/DATA.md`), and tests for upgrade, backup and restore.

## Local schema

- **Ids** are generated on the device (UUID or similar), never auto-increment: rows must be mergeable across
  devices and restorable.
- Every table that syncs has `created_at`, `updated_at`, and `deleted_at` (soft delete). Hard deletes make sync
  impossible to reason about.
- **Store values in the unit the user entered**, with the unit beside the value; convert for display. Converting on
  write loses precision and history.
- Store times as ISO-8601 UTC strings or integers, and render in the user's zone. Test a daylight-saving change and
  a clock set backwards.
- Money as integer minor units with a currency code. Never floating point.
- Free text the user typed is the most private data in the app: decide per field whether it may ever leave the phone.

## Migrations

- Numbered, forward-only, in code, each in a transaction. The schema version is stored in the database.
- **Test the upgrade from every released version** to the current one, with realistic data in the old shape. A
  migration that only works from the previous version will meet a user who skipped three updates.
- A migration never deletes user data to "clean up". Add, backfill, and leave the old column until a later release.
- After a migration is released it is frozen. Fixes are new migrations.
- Test that an **update install keeps the data**: install the old build, create data, install the new build over
  it, look. Do this on an emulator before every release.

## Settings

Key–value settings are convenient and become a junk drawer. For each key decide: does it sync, or is it per
device (chat history, consent choices, developer switches)? Keep the per-device list in code and test it.
Read every setting through a parser that tolerates garbage: a stored value that cannot be read must behave as
"not stored", not crash and not hide a feature forever.

## Sync and backup

- Prefer **row-level sync with an outbox**: each local change is queued; pushes are incremental; a full read
  happens only on restore or first backup. Whole-database uploads do not scale and cost a full write every time.
- Conflict rule: last writer wins on `updated_at` is acceptable for single-user data; write it down as an ADR.
- **Test restore, not just backup.** A backup that has never been restored is a hope. The test: back up, wipe,
  restore, compare every table.
- Run sync tests against the local emulator of the backend, including the security rules.
- Keep the old backup format readable for at least one major version after changing it.

## Cloud data (when there is any)

Write the **data map** before the first cloud write: for every collection or table — what it holds, who writes it,
who may read it, how long it lives, what deletes it.

- **Security rules are an allow-list.** Deny by default; allow a signed-in user only their own documents, in named
  collections, with shape checks (field count, required fields, id format, size). Counters and entitlements are
  written only by the server; the app may read its own.
- **Everything temporary gets an expiry.** Counters, tokens, idempotency records, logs with ids: a TTL field and a
  TTL policy. Then check on the **live** project that the policy exists; a policy in a config file that was never
  deployed deletes nothing.
- **Account deletion deletes everything**, including records keyed by e-mail or other identifiers outside the
  user's own subtree. Write the list of places; test it on the emulator.
- **Abuse-relevant counters survive account deletion** (kept under a one-way code of the identifier, with an
  expiry), otherwise deleting and re-creating the account resets every free quota.
- **Indexes:** managed databases index every field by default. That is right for queried collections and waste for
  collections only ever read whole. Note it; fix it when the bill says so.
- **Cost model:** estimate reads, writes and storage per active user per month, for a normal and a heavy user, and
  the cost of one full restore. Put a budget alert on the project.

## The data map must match the privacy policy

For each item the policy claims ("photos never leave the phone", "we keep X for two weeks"), find the code and the
configuration that make it true, on every platform. Check the operating system's own behaviour too: Android's
automatic backup copies an app's files to the user's cloud account unless it is switched off, and can bring back
data the user deleted. Decide it on purpose and say it in the policy.

## Gate

- Upgrade tests from every schema version pass; backup → wipe → restore round-trips; rules tests pass on the emulator.
- `docs/spec/DATA.md` lists every stored thing with its lifetime and its deleter, local and cloud.
- A long list is never rendered whole: screens that show "everything ever" page their data.
