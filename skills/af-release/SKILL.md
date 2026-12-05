---
name: af-release
description: Take an app through release - versioning, signing, reproducible build script, pinned CI, release-build smoke test, crash reporting proof, store listing and forms, required web pages, testing-track requirements, staged rollout and what to watch afterwards. Use when preparing a build for testers or the store, when deploying backend or site changes, when CI breaks, or when asked "is it ready to publish".
---

# Release

A release is a checklist, not a mood. Copy `docs/plan/release-checklist.md` (its template is in the
`af-project-brain` skill's `assets/templates/` folder) and fill one for every release.

## Long-lead items (start on day one, they cannot be rushed)

These go into `owner-actions.md` the first week, because each has a waiting time outside your control:

- Developer accounts for each store (identity checks; organisation accounts need company documents).
- **Testing-track requirements for new accounts**: Google Play asks new personal accounts to run a closed test with
  a minimum number of opted-in testers for a continuous period before production access. Read the current rule on
  the Play Console help page; recruit testers early.
- Trader / business declarations required in some regions, with deadlines.
- Ad network account, real ad unit ids, payment profile, `app-ads.txt` on the developer website.
- In-app purchase products and tax forms.
- Brand verification for third-party sign-in (name, logo, privacy URL on a verified domain).
- Privacy policy and account-deletion pages on a public URL.
- A lawyer's answers to the open legal questions, if the app touches health, money, children or cross-border data.

## The build

- One script builds the release artefact from a clean state, with the signing key from outside the repository, a
  version code that always grows, and private local files moved aside for the build and restored after, even when
  the build is interrupted.
- The script verifies its own output: signed with the right certificate (never the debug key), shrinker enabled
  with the keep rules that are known to be needed, expected size.
- Package updates happen **once, deliberately, right before a release build**, followed by the full smoke test.
  Chasing every patch version daily is noise; shipping months-old patches is risk.
- A local patch to a dependency must be re-ported when that dependency is updated.

## CI

Typecheck (app and backend), lint with the dangerous rules as errors, all tests, private-terms check, framework
doctor. Tools pinned. Checks that compare against "today's newest versions" are informational. A red CI is fixed
before anything else; if the cause is outside the code (a broken tool release), pin around it and write it down.

## Release smoke test (on an emulator or device, with the signed release build)

1. Install **over the previous release** with data in it; open; all data present.
2. Fresh install: first launch, onboarding, the core flow end to end.
3. Wrong and old deep links land on the app's own not-found view; developer routes are closed.
4. Start time, frames on the core flow, memory: measured and written down.
5. Offline: the local features work.
6. Rotate language and theme once; check the longest language on the densest screen.
7. Ads show test ads from test units (never tap real ads); purchases with test accounts.
8. **A deliberate test crash** reaches the crash reporter (a hidden action in settings, asked for and confirmed),
   and appears in the console. An externally induced crash may not be recorded; use the SDK's own crash call.
9. OS-level flags are what was decided (for example automatic backup on or off).

## Deploying server and site changes

- Deploy in an order that never leaves the live app calling something that does not exist yet: backend first when
  it only adds; app first when the backend removes.
- After each deploy, verify from outside, read-only: what is listed as deployed, the headers, the policies that
  should now exist, a 200 on the public pages.
- Record in the journal who deployed what and when.

## Store listing

- Name, short and full description, screenshots, icon: every claim and number true of the shipped build.
- Data-safety and privacy forms filled from the data map; content rating; target audience; ads declaration.
- The privacy policy URL and the account-deletion URL open and say what the app does.
- A support e-mail that is read.

## iPhone and iPad specifics

- Review is by people and can take days; a rejection names a guideline. Read the current App Review Guidelines for
  the app's category before designing the paywall and the sign-in.
- If the app offers third-party sign-in, check the current rule on also offering Apple's.
- A privacy manifest and "required reason" declarations for certain system APIs; privacy labels on the store page.
- Tracking across apps needs the system permission prompt; an app that does not track should not show it.
- Subscriptions and digital goods go through the store's billing; link-outs are regulated per region.
- TestFlight for testers; builds expire. A paid developer membership is needed even to test on other people's devices.
- Building needs a Mac or a cloud build service: decide which on day one and put it in `owner-actions.md`.

## Web releases

A web app has no store, so its gate is its own: a production build served from the real domain with HTTPS, security
headers, a custom not-found page, working deep links on refresh, correct titles and social previews, a size budget
for the first load, and a rollback that is one command. Test in the two or three browsers the users actually have,
at phone width first.

## Rollout and after

- Internal → closed test → staged production (a small percentage first).
- Watch for 48 hours: crash-free rate, the usage log's cost per call, error rates of each backend function, store
  reviews. Know how to halt the rollout and how to switch a feature off without a release.
- Keep the previous artefact; know how to ship a fix build quickly.
- After the release: tag the commit, add a "Resume here" block to STATUS, move what was learned into the backlog.

## Gate

The checklist is filled and dated; the smoke test is in the journal with its numbers; nothing in
`owner-actions.md` that blocks publishing is still open; the owner has said "publish".
