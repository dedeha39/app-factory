# <App name>: Claude Code entry point

This file mirrors `AGENTS.md` for Claude Code sessions. Keep rules and pointers aligned with `AGENTS.md`.

**Resuming? Read `docs/plan/STATUS.md` first** (current state, open assumptions to verify, next steps, known gaps), then the newest file in `docs/journal/`.

## Where things are

- `docs/spec/PRODUCT.md`: what the product is and is not. `docs/spec/DATA.md`: every stored thing and its lifetime.
- `docs/spec/METRICS.md`: exact metric definitions and allowed analytics events.
- `GLOSSARY.md` (if used): shared domain terms so chat, specs, and code use identical names.
- `docs/journal/`: one file per working day (`YYYY-MM-DD.md`), append-only. What was done, tried, measured, and failed.
- `docs/decisions/`: Architecture Decision Records (`NNNN-title.md`), numbered. Superseded ones stay.
- `docs/bugs/`: one file per serious bug (`NNNN-title.md`): symptom, root cause, fix, guarding test.
- `docs/research/`: sourced domain, scientific, design, and rights research (`assets.md`, DOI/PMID/URL citations).
- `docs/plan/`: `STATUS.md`, `BACKLOG.md`, `owner-actions.md`, `owner-requests.md`, `test-scenarios.md`, `release-checklist.md`, `operations.md`, audits.
- `docs/legal/`, `docs/store/`, `docs/ops/`, `docs/marketing/`, `docs/reviews/`, `docs/screenshots/`, `docs/design-package/`: lifecycle records, independent reviews, visual proofs.
- Code layers and allowed imports: ADR 0001, enforced by an architecture test.

## Working rules (binding)

1. **Zero guessing — run it and look.** Every claim needs a command, test, or measurement recorded in `docs/journal/`. Say whether a thing was **seen**, **tested**, or only **read**. Flag any unverified assumption in `docs/plan/STATUS.md` and verify it at the earliest step.
2. **Everything non-trivial gets a test** (edge cases, bad input, empty data, unit and locale changes). Every fixed bug gets a guarding regression test.
3. **Document as you go.** The journal must let a fresh session continue without the chat.
4. **Never erase a mistake.** Strike through (`~~old~~`) what was wrong and add what is true now with the date.
5. **Claims the app makes must be sourced** (scientific, medical, financial, legal). No source, it does not ship.
6. **Two independent reviews** before release or major milestones.
7. **Chat in the owner's language; code, comments, commits, and repository documents in English.** Explain decisions plainly and recommend one option.
8. **Creative & adaptive freedom:** Rules protect quality, safety, and honesty — never let process checkboxes suppress better engineering or visual originality.
9. **Owner boundary:** New features, accounts, spending, production deploys, public posts, and store submissions wait for the owner's yes. Fixes, tests, and hardening need no permission.

## Privacy guard

- No personal names, no OS usernames or absolute user paths (use `%USERPROFILE%` or repo-relative paths), no keys.
- Files the owner shares in chat are private working context: never commit them or describe them in the repository.
- New clone: `git config core.hooksPath .githooks`, create `.private-terms.local` from `.private-terms.local.example`.
- Check: `node scripts/check-private.js`. Never bypass hooks (`--no-verify`).

## Accounts and production

- Never create accounts or test data on the live backend. Test credentials only on local emulators.
- Never print or paste a secret. Local test keys live in git-ignored files.

## Commands

- Typecheck: `<typecheck command>`
- Lint: `<lint command>`
- Tests: `<test command>`
- Privacy guard: `node scripts/check-private.js`
- Design canvas preview: `node scripts/design-render.js <screen.dc.html> <out.html> [dark] [theme]`
- Run locally: `<how to run the app locally, in one or two lines>`

## Skills

This project follows the App Factory skills (`app-factory`, `af-*`) alongside `ponytail`, `grill-me`, `tdd`, `prototype`, `diagnosing-bugs`, `code-review`, and `handoff`. Load `af-advisor` and `af-project-brain` at session start, and the phase skill for the work at hand.
