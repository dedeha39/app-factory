---
name: af-backend
description: Build and review server-side code for an app - callable functions and endpoints with caller checks, input limits, quotas, idempotency, refunds on failure, secrets, safe logging, cost ceilings and emulator tests. Use when adding or reviewing any backend function, webhook, scheduled job or API, when asked "is the backend / Firebase use correct", or when a feature needs a server.
---

# Backend and API

First question, every time: **does this need a server at all?** If the phone can do it, it should. A server adds
cost, latency, an attack surface and a thing that can be down.

## Every endpoint, without exception

1. **Who is calling?** Verify the identity on the server (token), and whatever else the feature assumes (verified
   e-mail, entitlement). Never trust an id sent in the body.
2. **Validate the input with a schema and hard limits**: types, lengths, array sizes, enum values, total size,
   MIME type, and provider configuration. Reject before spending anything or deducting quota. Unknown fields are refused.
3. **Quota before work.** Count the use in a transaction, refuse when the allowance is gone, and return what is
   left so the app can show it. Key the quota by a stable identity (see `af-data`), not only by account id.
4. **Give the use back only when transport failed**: refund spent quota strictly on transport/5xx errors or provider
   outages so failures do not eat a week's allowance. For paid AI/LLM proxies, do **not** refund after receiving model
   output on `422` content, PII, or arithmetic rejections — otherwise attackers can drain API spend indefinitely.
5. **Idempotency for anything triggered from outside** (payment and ad callbacks, webhooks): record the event id in
   the same transaction that grants the benefit; a repeat is a no-op. Verify the caller's signature first.
6. **Errors are typed and small.** The app maps a code to a translated sentence; the server never sends a stack
   trace or a provider's raw message to the client.
7. **Logs carry no user content.** Log the kind of event, counts, durations, error names. Never the question, the
   answer, the photo, the e-mail address, or a token. Assume logs are read by more people than the database.
8. **Timeouts and retries are deliberate.** Set the function's timeout; retry only what is safe to repeat; when an
   answer fails validation, at most one more attempt, counted as one use.

## Accounts and sign-in

- Offer the app without an account wherever possible; an account is for backup, sync and paid features.
- Use the platform's authentication service; never store or handle passwords yourself.
- E-mail sign-up verifies the address before anything valuable is unlocked, with a working "resend" and a clear
  "wrong address?" path. Password reset does not reveal whether an address is registered.
- Third-party sign-in: one account per person, linked across providers by verified e-mail, tested for "signed up
  with one, came back with another".
- Sessions survive an app restart and expire sensibly; signing out clears local caches of server data.
- Deleting the account is in the app, asks once, says what goes, and really removes it (see `af-data`). Enforce
  recent auth (`auth_time`), revoke active web sessions and pending QR challenges first, treat 404 or transient
  billing API errors as non-fatal warnings so Auth and DB erasure always finish, store database TTL `expireAt` fields
  as native Timestamp/`Date`, and keep hashed e-mail quota counters until natural expiry.
- The sender name and texts of system e-mails carry the product's name and the user's language.

## Environments

A test backend project that is separate from production, plus local emulators. Test users, test payments and
experiments live there. The production project is touched only by deploys of commits that passed on test, and by
read-only checks. Rules, indexes and function configuration are deployed from the repository, never edited only
in a console, so the two environments cannot drift apart unnoticed.

## Cost ceilings

- **Cap instances** per function. A platform default of a hundred copies is a blank cheque.
- A public endpoint must not be steerable into doing expensive work per request (for example fetching a remote key
  set for every made-up key id). Cache with a refresh interval that an attacker cannot shorten.
- Every limit and model name is configuration, changeable without a release, parsed defensively.
- Put a budget alert on the cloud project the day billing is switched on.
- **Log usage numbers** for anything metered (tokens in, cached, out; duration; outcome) as one structured line
  per call. You cannot reduce a cost you cannot see. Read the first real numbers; they will surprise you.

## Secrets

- Secrets live in the platform's secret store, never in the repository, the app bundle, or chat.
- A local test key sits in a git-ignored file read only by the emulator launcher; the agent never prints it.
- Declare only secrets that exist: a declared secret that is missing blocks every deploy.
- Keys are scoped (restricted by app signature, API, or referrer) and rotated when someone who had them leaves.

## Testing and deploying

- Pure logic (validation, limits, parsing, prompt building, answer checking) is in plain functions with unit tests.
- The whole flow runs against the **local emulator suite**: auth, database with its real rules, functions. Create
  test users with a script that refuses any host but localhost.
- Never create test accounts or test data on the live project.
- After a deploy, verify from outside, read-only: list what is deployed, check headers, check the policies that
  were supposed to be created. "The command said complete" is not verification.
- A partial deploy can leave one function half-configured (for example without its public invoker). Name every
  option that matters in code so an update re-applies it.

## Public web surface

The site that hosts the privacy policy is part of the product: security headers (`nosniff`, frame denial, a short
referrer, a permissions policy), a real first page (stores and ad networks open the root), a not-found page, the
account-deletion page the stores ask for, and `app-ads.txt` if the app shows ads.

## Hardening patterns

- **App Check monitor-first:** deploy with `APP_CHECK_ENFORCE=0` logging `{ fn, state, enforced }` (zero PII), and
  switch to `1` only once telemetry shows ~100% `ok`. Exclude external webhooks that cannot carry app attestation.
- **Ad SSV & external webhooks:** reject test ad units outside the emulator, require reward amount >= 1, deduplicate
  outbound verifier-key fetches, preserve last-known-good keys on empty or failed refreshes, add negative-cache
  backoff on cold remote-config failures, and return `200` + a structured alert log on permanent 4xx lookups vs `500`
  on transient failures.
- **Atomic backup & UTF-8 chunks:** write the new payload blob first, swap the metadata pointer transactionally
  (rolling back the orphan blob on failure), and delete the old blob last. Measure DB/document chunk sizes strictly
  in UTF-8 bytes, never UTF-16 `.length` code units.

## Gate

- Each endpoint has: caller check, schema with limits, quota, refund path, typed errors, safe logs, instance cap.
- Emulator tests cover the happy path, the quota edge, a bad input, a provider failure and a repeated callback.
- The monthly cost at 1,000 and at 100,000 monthly users is written down, with the assumption behind each number.
