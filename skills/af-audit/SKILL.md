---
name: af-audit
description: Audit a whole existing app as an inspector before release - code, architecture, data, backend, cloud data and retention, security, privacy, design, animations, performance, tests, CI, store readiness - then record every finding and fix them one by one. Use when the owner says "check everything", "is anything missing", "review the whole project", "act as the controller", after a big deploy, or before publishing.
---

# Whole-project audit

You are the inspector. Assume the previous author, human or model, was competent and still left things. Your value
is in what they could not see.

Output: `docs/plan/audit-<date>.md` (the list and its statuses), journal entries with the evidence, fixes
committed in small pieces.

## Order of work

1. **Baseline.** Typecheck, lint, all tests, private-terms check, framework doctor, package audit, the last CI
   runs. Write the numbers. If CI has been red for weeks, that is finding number one.
2. **Read the machine-checkable surface**: backend entry points, database rules, index and TTL configuration,
   hosting configuration, app configuration (permissions, backup flag, versions), CI workflow, build script.
3. **Run the tools that see what eyes do not**: a linter if none is configured (its first run on a codebase that
   never had one always finds something real, such as a hook after an early return), an unused-code finder, an
   import-cycle check, the production export for sizes.
4. **Walk the app**, phone-sized, light and dark, two languages, signed in and out: every tab, every settings page,
   every flow once. Then the unhappy paths: wrong links, deleted things, empty data, the other unit system.
5. **Compare promises with facts.** Every claim on a paywall, a consent sheet, the privacy policy, the store
   listing: find the code that makes it true.
6. **Look at the live system read-only**: what is deployed, which policies exist, what the public site answers.
7. **Measure**: start, frames, idle, memory, sizes, cost per call (see `af-performance-cost`).
8. **Write the list before fixing anything.**

## The list

Group findings and give each an id that never changes:

- **A. Problems** (wrong, broken, misleading, unsafe)
- **B. Housekeeping** (unused packages, stale docs, audit numbers)
- **C. Improvements** (works, could be clearer or kinder)
- **F. Cloud and data** · **G. Animation** · **P. Performance and cost** · **Q. Tooling**
- **D. Checked and fine** (so the next audit knows what was looked at)
- **E. Not covered** (and what it would take)

Each row: what, where, status. Status is one of **fixed** (with what proved it), **owner** (needs a decision or an
action only they can take, with your recommendation), **kept** (left as it is, with the reason), **later**
(backlog number).

When a row turns out to be wrong, strike it through and say why. Do not delete it.

## Fixing

- One finding at a time: fix, test (a new test that would have caught it), see it working, journal, commit.
- Problems first, in order of harm to users and to the bill.
- A fix is not "done" until it was **seen** where it matters (preview, emulator, live read-only check) or the
  report says exactly which kind of evidence it has.
- New features are proposed, not built. Housekeeping and hardening need no permission.
- Commit in themed pieces with named files; push; confirm CI.

## Where findings usually hide

- Screens for things that can be deleted or mis-linked (blank, or a bare dash).
- Developer and demo routes reachable in release builds.
- Paywall and marketing words ("unlimited", features not built yet).
- Limits read from the environment without validation.
- Temporary records with no expiry; expiry configured in a file but never deployed.
- Records keyed by e-mail that survive account deletion.
- Public endpoints that do work before checking who is asking.
- OS defaults nobody decided (automatic backup, cleartext traffic, exported components).
- Animations that ignore the app's own reduce-motion switch.
- Lists that render everything.
- A prompt-cache that never hits because of where the repeated text sits.
- Tests that pass for the wrong reason (weak assertions, guards that scan nothing).
- CI depending on unpinned tools or on "today's newest versions".
- Root URL of the public site, not-found page, `app-ads.txt`.
- Text clipped in the longest language or the other unit system.
- Tool-created artefacts and caches committed by accident.

## The report to the owner

Use the format in `af-advisor`. Always include: what was fixed (in terms of what it means), what needs their
word, what must be deployed or rebuilt for the fixes to reach users, and **what was not checked**. Never say
"everything was checked"; say what was.

## Second and third rounds

An audit is never finished in one pass. After the owner deploys or answers, verify the deployment, then go again
with the tools and angles not used yet. Each round is a new section in the same file.
