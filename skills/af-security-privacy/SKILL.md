---
name: af-security-privacy
description: Check an app for leaks, abuse and privacy gaps - secrets, access rules, quotas that can be reset, public endpoints, dependencies, logs, consent, what the privacy policy promises versus what the code does, account deletion, OS backups, developer screens in release builds. Use before any release, when adding an account, a backend, analytics, ads or AI, and when asked about security, leakage or privacy.
---

# Security and privacy

Think like two people: someone who wants the service for free or wants another user's data, and a regulator
reading your privacy policy next to your code.

## Secrets and private material

- Search the repository and its history for keys, tokens, passwords, e-mail addresses, personal names and
  absolute paths with a user name. Keep a git-ignored list of private terms and a pre-commit hook that refuses a
  commit containing one; CI runs the same check.
- No secret is ever in the app bundle. Anything the app ships with is public.
- Client-side API keys (maps, the backend's public config) are restricted to the app's signature or bundle id.
- The signing key is backed up in two places the owner controls; losing it means never updating the app again.
- A public copy of a private repository is only ever a scrubbed export.

## Access

- **Database / RLS rules:** deny by default; each allowed path names the owner check and the shape of what may be written.
  Test on the emulator or local Postgres: own data allowed, another user's refused, anonymous refused, unknown collection refused, oversized
  document refused, server-only fields refused.
- **Web security (when shipping web/PWA):** enforce strict Content-Security-Policy (CSP), explicit CORS origin allowlist (never `*` with credentials), CSRF protection / `SameSite=Lax|Strict` `HttpOnly` cookies, and sanitized HTML rendering.
- **Cross-device QR / browser handoff:** store only `sha256` digests of poll secrets and session tokens, enforce
  atomic `pending -> approved -> consumed` transitions without writing to the database on read polls, authenticate
  browser sessions via `HttpOnly; Secure; SameSite=Strict` cookies with a dedicated cookie sign-out route (never
  reuse App-Check-gated mobile callables), and reject weak `Math.random()` token fallbacks.
- **Indirect prompt injection (AI apps reading external files/URLs):** treat OCR text, PDFs, receipts, and web pages as untrusted input; verify the app-side schema/citation gate rejects injected instructions.
- Server functions re-check everything; rules protect the database, not the functions.
- App attestation (Play Integrity / App Attest via the platform's app-check feature) on callable functions and the
  database once the store signing fingerprints exist; until then note the gap: a signed-in user can script writes.
- Entitlements (paid plan, free uses) are written only by the server or the owner's console.
- **BaaS direct-write lock:** when backend endpoints enforce server-side invariants (quotas, entitlements, backup
  revisions, shared-space ownership, roles, or split sums), lock client database rules to read-only on those paths so
  users cannot bypass server checks via raw client SDK writes.

## Abuse

For every free or limited thing ask: **how would I get it twice?**

- Delete the account and sign up again → quota keyed by a one-way code of the normalised identifier, kept past
  deletion with an expiry.
- Address tricks (dots and `+tags` in mailboxes that ignore them) → normalise before hashing.
- Replay a reward or payment callback → verify the signature, record the transaction id, grant once.
- Call an expensive endpoint in a loop → quota, instance cap, input size limits, no work before auth.
- Make the server do unbounded work per request → caches with refresh intervals the caller cannot shorten.
- An environment variable set to nonsense → parse defensively; a limit that becomes `NaN` is no limit.

## Reachable things that should not be

- Developer and demo screens: gated in the route for release builds, not merely unlinked.
- The framework's automatic route list or debug menu: replaced or removed in release.
- Source maps, debug flags, verbose logging: off in release.
- Deep links: every route can be opened by anyone with the scheme; each must be safe with any parameter.
- Sensitive auth values (e.g. e-mail carried between Sign-In and Password Reset screens): pass via a single-use
  in-memory handoff, never URL route params that leak into navigation history or logs.

## Dependencies

- Run the package audit for app and backend. For each finding: is the vulnerable code reachable from user input in
  what ships? Fix what has a non-breaking fix; pin and record the rest in a test with the reason, and re-check the
  count so new findings are noticed.
- Tools fetched at build time are pinned to a version.
- Remove unused packages; each one is attack surface and build time.

## Privacy

- **Data map first** (see `af-data`): what is collected, why, where it lives, how long, who can see it.
- **Collect less.** The safest data is data never sent. Prefer on-device; prefer aggregates to events; prefer a
  random app id to an account id in analytics; no advertising id unless ads truly need it and the user agreed.
- **Consent where the law asks for it** before analytics or personalised ads, decided by region, off until yes;
  elsewhere on with an obvious switch. Crash reporting follows the same switch. Ask at a sensible moment, once.
- **The policy is a specification.** For each sentence, find the code that makes it true, per platform. Common
  misses: the OS's automatic device backup (Android copies app files to the user's cloud account unless disabled);
  third-party SDKs that collect by default; a "never sent" claim next to an AI feature that sends it.
- **Deletion:** in-app "delete all my data" and "delete my account", plus the public web page the stores require
  for deleting an account without the app. Test that server-side records keyed by e-mail go too.
- **Logs and analytics events never contain user content.** A fixed list of event names and allowed properties,
  enforced by a function that drops anything else, with a test.
- **Sensitive categories** (health, body data, children, precise location, contacts) raise the bar: explicit
  consent per category, extra store forms, sometimes a legal review. Flag them on day one.
- **AI:** name the provider in the consent, state that it can be wrong, and keep a setting that turns it all off.
- Store forms (data safety, privacy labels) are filled from the data map and updated when it changes.

## Rights: licences and content

Shipping someone else's work without the right to is a legal problem that a takedown makes public.

- **Code:** list every dependency's licence (a script can). Permissive licences need their notices included; a
  copyleft licence in a shipped app needs a decision, not a shrug. An "open-source licences" screen or file ships
  with the app.
- **Fonts, icons, images, sounds, animations:** each has a licence that covers commercial use in an app, recorded
  with its source in `docs/research/assets.md`. "Found on the web" is not a licence.
- **Data and content** (exercise lists, food tables, question banks, maps): check the licence and the attribution
  it requires; prefer sources that state commercial reuse is allowed.
- **Generated content:** text and images made with a model are checked for accuracy and for resemblance to a
  known brand, person or artwork before they ship.
- **Names and marks:** search the stores and trademark registers for the app's name before designing the icon.
- **Other people's sites:** reading prices or content from a website by script may break its terms of use even
  when the data is public; prefer an official API, feed or affiliate programme, and raise it with the owner.
- **Claims:** anything scientific, medical or financial the app states has a source it can show.

## What to hand a lawyer

A one-page list of open legal questions with the facts each needs: regions where consent is asked, data sent
abroad, age limits, health or scientific claims and their sources, trader status, terms of use. Do not guess the
law; prepare the question well.

## Gate

- Private-terms check and rules tests pass; the audit findings are fixed or recorded with a reason.
- Every "how would I get it twice?" has an answer and a test.
- The data map, the privacy policy and the store forms say the same thing, and the code agrees on each platform.
- A list of what was not verified (usually: anything needing a real payment, a real ad, or a legal opinion).
