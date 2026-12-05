---
name: af-project-brain
description: Set up and maintain the project's written memory - CLAUDE.md, journal, decision records, bug records, status, backlog, owner actions - so any session can resume without the chat. Use when starting a project, when resuming one ("where were we"), after every piece of work to record it, and when a decision, a bug or a mistake needs writing down.
---

# The project brain

A chat is lost; a repository is not. Everything a future session needs must be on disk, in English, in a place
that is easy to find. Start from the files in `assets/templates/` in this skill's folder: copy them into the new
project (never over a file that already exists) and fill them in. `AGENTS.template.md` becomes `AGENTS.md` and
`CLAUDE.template.md` becomes `CLAUDE.md`; they carry `.template.` in the kit so agents don't load them as live
rules while working inside the kit itself.

## Layout

```
AGENTS.md / CLAUDE.md          entry point: where things are, binding rules, commands
GLOSSARY.md                    shared domain terms (when domain terms matter; see domain-modeling)
docs/plan/STATUS.md            read first when resuming: current state, assumptions to verify, next steps, gaps
docs/plan/BACKLOG.md           everything open, numbered (B1, B2 …), never renumbered
docs/plan/owner-actions.md     what only the owner can do (accounts, keys, money, legal), numbered
docs/plan/owner-requests.md    direct owner requests (R1, R2 …), never deleted
docs/plan/owner-preferences.md standing owner preferences portable across chats and models (P1, P2 …)
docs/plan/test-scenarios.md    scenarios run by hand or on an emulator, with pass / fail and date
docs/journal/YYYY-MM-DD.md     one file per working day, append-only
docs/decisions/NNNN-title.md   Architecture Decision Records, one decision each
docs/bugs/NNNN-title.md        one file per bug: symptom, root cause, fix, the test that guards it
docs/plan/operations.md        the weekly routine after release, where the switches are
docs/plan/release-checklist.md one filled copy per release
docs/reviews/<date>-<kind>.md  findings of independent reviews or reviewer agents
docs/spec/PRODUCT.md           what the product is and is not
docs/spec/DATA.md              every stored thing: where, how long, who deletes it
docs/spec/METRICS.md           the few numbers that say whether it works, defined exactly
docs/legal/                    privacy policy, terms, and open legal questions (`questions.md`)
docs/research/                 sourced research (DOI / PMID / URL) and `assets.md` (licences & rights)
docs/store/                    store listing copy and screenshot generators
docs/ops/                      billing, RevenueCat, store console operational notes
docs/marketing/                launch channels, landing copy, outreach notes
docs/screenshots/              approved visual proofs (light, dark, longest language)
docs/design-package/           `.dc.html` design specs and design tokens
```

For creative/visual iterations (e.g. animations or illustrations on a dedicated branch), keep `FEEDBACK.md` (each owner review round), `PROGRESS.md` (iteration log), `TEMPLATE.md` (learned visual rules), and `history/` (versioned renders/videos).

## Rules

1. **Document as you go.** A journal entry is written when the work is done, not at the end of the week.
2. **The journal holds evidence.** For each piece of work: what was asked, what was done, the commands and their
   real output (numbers, pass counts, timings), what was tried and dropped, what is still unverified.
3. **Never erase a mistake.** When something written was wrong, strike it through (`~~old text~~`) and add what is
   true now, with the date. Superseded ADRs stay, marked "Superseded by NNNN". The history is the lesson.
4. **One decision, one ADR.** Context, the options considered, the decision, the consequences. Three short
   paragraphs are enough. Write one whenever a choice would surprise a new reader of the code.
5. **Every fixed bug gets a file and a test.** The file names the test. A bug without a guarding test will return.
6. **STATUS is short.** "Resume here (date)" blocks, newest on top, five to ten lines each, pointing at the journal.
7. **Backlog numbers are permanent.** Done items are struck through with the date, not deleted.
8. **Private things stay out.** No personal names, no absolute paths with a user name, no keys. Use
   `%USERPROFILE%` or repo-relative paths. Keep a git-ignored list of private terms and a pre-commit check that
   refuses a commit containing one.
9. **Files the owner shares in chat are private working context** unless they say otherwise: never commit them,
   never describe them in the repository.

## Git

- Small commits, each one thing, with a message that says what changed for a user or for the system and why.
- Stage named files, never "everything": tool caches, local configuration and private files stay out.
- Typecheck, lint and tests run before every commit through a hook. A hook is never bypassed; a failing check is
  fixed at its cause.
- Push after each finished piece and confirm CI. Work that is not pushed does not exist yet.
- Never rewrite history that was pushed. Branch before a risky change; one branch per builder in team mode.
- Generated folders (native projects, build output, hosting output) are ignored unless there is a reason to track them.

## Resuming a project

1. Read `AGENTS.md` (or `CLAUDE.md`), then `docs/plan/STATUS.md`, then the newest journal file.
2. Run the baseline: typecheck, lint, tests, `node scripts/check-private.js`, and `git status`. Write the result at the top of today's journal.
3. Check "Assumptions to verify" in `STATUS.md` — verify any open item before building on top of it.
4. Only then start new work. If the baseline is red, that is the first task.
5. Before ending a session or switching models/threads, run **`af-session-close`** (and `handoff` when helpful) and optionally refresh the visual dashboard (`node scripts/project-brain-board.js`).

## What a good journal entry looks like

```
## Coach quota: counter keyed by address (owner asked: "can people reset it by deleting the account?")
- Was: counter under users/{uid}; deleting the account and signing up again gave a fresh week.
- Now: a second counter under a one-way code of the cleaned address; the higher count wins.
- Seen: emulator, account deleted and recreated, fourth call refused (`resource-exhausted`).
- Tested: quota.test.ts "a new account with the same address keeps the count" (6 cases).
- Not checked: providers other than Gmail that ignore dots.
```
