---
name: af-session-close
description: End-of-session and daily memory closure protocol for App Factory projects - records today's work with command outputs in docs/journal/, writes numbered ADRs and bug postmortems, updates STATUS.md with open assumptions to verify, syncs GLOSSARY.md and owner-preferences.md, runs privacy checks, and refreshes the Project Brain Board. Use at the end of a working session, before switching models, or when asked to wrap up / save state.
---

# Session close & memory hygiene

Never end a working stretch leaving knowledge only in chat history. Run this checklist before finishing or handing off:

1. **Daily journal (`docs/journal/YYYY-MM-DD.md`):**
   - Append-only (never rewrite or delete earlier entries; strike through `~~old~~` if something turned out wrong).
   - Record: what was worked on, what was tried and dropped, exact commands run and their real outputs, and label every claim **seen**, **tested**, or **read**.
2. **Decisions (`docs/decisions/NNNN-title.md`):**
   - Any meaningful technical, product, or scope choice gets its own numbered ADR (context, options considered, decision, consequences).
   - If an older ADR changed, mark it `Superseded by NNNN` and keep it.
3. **Bugs (`docs/bugs/NNNN-title.md`):**
   - Any non-trivial bug fixed gets a numbered bug file naming the symptom, root cause, fix, and the guarding regression test.
4. **Status & open assumptions (`docs/plan/STATUS.md`):**
   - Update the top `Resume here (YYYY-MM-DD)` block: current phase/gate, baseline (`typecheck / lint / tests / CI`), next 2–3 steps, and **Assumptions to verify** (anything not yet tested on a real run, so the next session verifies it before building on top).
5. **Domain & owner continuity:**
   - Add any newly coined domain terms to `GLOSSARY.md`.
   - Record any standing owner preferences in `docs/plan/owner-preferences.md` and direct requests in `docs/plan/owner-requests.md`.
6. **Privacy & git hygiene:**
   - Run `node scripts/check-private.js` and `git status` — confirm zero leaked private terms, OS usernames, secrets, or chat-shared files.
   - Commit clean themed pieces (never `--no-verify`).
7. **Optional visual refresh & handoff:**
   - If `scripts/project-brain-board.js` is present, regenerate the local board when useful (`node scripts/project-brain-board.js --out .local/project-brain-board.html`).
   - Keep full handoffs in `docs/plan/HANDOFF-YYYY-MM-DD.md` (single source of truth) and append a concise 2–3 line `## Handoff` pointer at the bottom of `docs/journal/YYYY-MM-DD.md` (linking the handoff file and immediate next gate, without duplicating the whole handoff).
