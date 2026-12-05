# Release checklist: <version> (<build number>), <date>

Fill every line with **seen**, **tested**, **read**, or **not done: why**. Evidence goes in the journal.

## Code and CI
- [ ] Working tree clean; the commit is tagged
- [ ] Typecheck (app and backend), lint, all tests green locally and in CI
- [ ] Private-terms check passes; no secrets in the diff since the last release
- [ ] Package audit reviewed; new findings fixed or recorded with a reason
- [ ] Packages updated once for this release; local dependency patches re-ported

## Build
- [ ] Built by the release script from a clean state; version code higher than the last
- [ ] Signed with the app's key (not debug); shrinker on with the known keep rules
- [ ] Artefact size written down and compared with the last release

## Smoke test on a device or emulator (release build)
- [ ] Installed over the previous release: all data present
- [ ] Fresh install: onboarding and the core flow end to end
- [ ] Wrong and old links show the app's own not-found view; developer routes are closed
- [ ] Offline: local features work
- [ ] Longest language and dark theme on the densest screens
- [ ] Start time, frames on the core flow, idle frames, memory: measured and written down
- [ ] Test ads from test units; test purchase with a test account
- [ ] Deliberate test crash sent and visible in the crash console
- [ ] OS-level flags as decided (automatic backup, permissions list)

## Backend and site
- [ ] Deployed in a safe order; verified read-only from outside (functions listed, policies exist, headers)
- [ ] Emulator tests for functions, rules, backup and restore pass
- [ ] Privacy, account-deletion, root and not-found pages answer; `app-ads.txt` present if ads are shown
- [ ] Budget alert set; usage log readable; cost per call looks as estimated

## Store
- [ ] Texts, screenshots and numbers true of this build
- [ ] Data-safety / privacy forms match `docs/spec/DATA.md`
- [ ] Content rating, target audience, ads declaration
- [ ] Testing-track requirement met (testers, days)

## People
- [ ] Nothing blocking in `owner-actions.md`
- [ ] The owner said "publish"

## After
- [ ] Staged rollout started at <n> %
- [ ] 48-hour watch: crash-free rate, function errors, cost per call, reviews
- [ ] STATUS has a "Resume here" block for this release
