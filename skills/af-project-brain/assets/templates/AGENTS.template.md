# <App name>: agent entry point

This file is the first thing any session reads (Antigravity, Codex, OpenCode, Cursor, etc.). It points at the project's written memory in `docs/`.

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

## Hard lines (binding, never relaxed)

1. **Zero guessing — run it and look.** Every claim needs a command, test, or measurement recorded in `docs/journal/`. Label claims **seen**, **tested**, or **read**. Any unverified assumption must be flagged in `docs/plan/STATUS.md` and verified at the earliest step.
2. **Everything non-trivial gets a test** (edge cases, bad input, empty data, locale/unit changes). Every fixed bug gets a guarding regression test before closing.
3. **Document as you go.** Log daily work, commands, real outputs, and decisions in `docs/journal/YYYY-MM-DD.md` and `docs/decisions/NNNN-*.md`.
4. **Never erase a mistake.** Strike through (`~~old~~`) what turned out wrong and add what is true now with the date.
5. **Claims must be sourced** (scientific, medical, financial, legal). No verifiable source -> does not ship.
6. **Two independent reviews** (fresh cold reviewer lenses/agents) before release or major security/architecture milestones.
7. **Chat in the owner's language; code, comments, commits, and repository docs in English.** Explain technical choices plainly with one recommended option.
8. **Owner boundary:** Never spend money, create accounts, deploy to production, submit to stores, delete live data, or build unapproved features without the owner's explicit yes.

## Creative & adaptive freedom

- Rules protect quality, safety, and honesty — **never** let process checkboxes kill better engineering, cleaner UX, or genuine visual originality.
- If this host offers stronger native tools (`browser`, `image-generator`, `invoke_subagent`, `run_workflow`, `/swarm`) or a simpler Ponytail solution solves the job cleanly without violating Hard Lines, use them and record why.

## Privacy guard

- No personal names, no OS usernames or absolute user paths (use `%USERPROFILE%` or repo-relative paths), no keys or secrets.
- Files the owner shares in chat are private working context: never commit them or name them in the repo.
- New clone: `git config core.hooksPath .githooks`, create a git-ignored `.private-terms.local` from `.private-terms.local.example`.
- Run `node scripts/check-private.js` before commits. Never bypass hooks (`--no-verify`).

## Accounts and production

- Never create test accounts or test data on the live backend. Test credentials run only on local emulators.
- Never print or paste a secret. Local test keys live in git-ignored files.

## Commands

- Typecheck: `<typecheck command, e.g. npm run typecheck | mypy .>`
- Lint: `<lint command, e.g. npm run lint | ruff check .>`
- Tests: `<test command, e.g. npm test | pytest>`
- Privacy guard: `node scripts/check-private.js`
- Design canvas preview: `node scripts/design-render.js <screen.dc.html> <out.html> [dark] [theme]`
- Run locally: `<how to start the app locally in one or two lines>`

## Skills

This project uses the App Factory skills (`app-factory`, `af-*`) alongside `ponytail`, `grill-me`, `tdd`, `prototype`, `diagnosing-bugs`, `code-review`, and `handoff` under `.agents/skills/` (or `.claude/skills/`). Load `af-advisor` and `af-project-brain` at session start, and the phase skill for the work at hand.
