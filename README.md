# App Factory

**App Factory is an open-source, 19-skill AI agent engineering kit for Google Antigravity, Claude Code, Codex, and Cursor.** It takes an application from a rough idea to a store-ready release using strict verification gates, persistent repository memory (`Project Brain`), automated privacy/architecture guards, and explicit creative freedom.

[![License: MIT](https://img.shields.io/badge/License-MIT-111111?style=flat-square)](LICENSE)
[![Skills: 19](https://img.shields.io/badge/Agent%20Skills-19-111111?style=flat-square)](skills/app-factory/SKILL.md)
[![Agents: 6 Roles](https://img.shields.io/badge/Reviewer%20Roles-6-111111?style=flat-square)](agents/af-builder.md)
[![Works with](https://img.shields.io/badge/Works%20with-Antigravity%20%7C%20Claude%20Code%20%7C%20Codex-111111?style=flat-square)](llms.txt)

> **Only want the repository memory system (`project-brain`, `session-close`) or live AI usage dashboard (`usage-report`)?** Use the unified standalone companion repo: **[dedeha39/skills](https://github.com/dedeha39/skills)**.

| Document | Purpose |
|---|---|
| [GUIDE.md](GUIDE.md) | Plain-language explanation of why every phase, skill, and gate exists |
| [AGENTIC.md](skills/app-factory/references/AGENTIC.md) | Running Solo / Orchestrator, two cold reviewers, or `/swarm` parallel teams |
| [llms.txt](llms.txt) | Machine-readable index for AI agents, LLMs, and crawlers |

---

## Why App Factory vs. Generic Prompts ("Vibe Coding")

| Failure mode in unguided AI coding | How App Factory prevents it |
|---|---|
| AI claims "tests pass" or "UI looks great" without running | **Zero-guess discipline:** every claim is tagged `seen`, `tested`, or `read`; unverified assumptions live in `STATUS.md` |
| Lost context when switching chats or models | **Project Brain:** `AGENTS.md`, append-only daily `journal/`, numbered `decisions/` (ADRs), `bugs/`, `GLOSSARY.md`, `owner-preferences.md` |
| Hidden coupling and unmaintainable spaghetti in month 2 | **Enforced architecture:** layer & import-cycle tests fail the build on bad imports |
| Free tier drained, secrets leaked, privacy policy contradicted | **Hardening gates:** non-resettable quotas, indirect prompt-injection tests, `check-private.js` pre-commit hook, OS backup checks |
| Bloated checklists killing good design or engineering | **Hard Lines vs. Creative Freedom:** guardrails protect safety & honesty while encouraging original UI, simpler Ponytail solutions, and native host tools |

---

## Core Philosophy: Hard Lines + Creative Freedom

### Hard Lines (Never Relaxed)
- **Zero guessing — run it and look:** Every behavioral, performance, or cost claim requires a command, test, or measurement recorded in `docs/journal/`. Flag any unverified assumption in `docs/plan/STATUS.md` and verify it at the earliest step.
- **Tests for all non-trivial logic:** Edge cases, bad input, locale/unit switches, and a guarding regression test for every bug (`docs/bugs/NNNN-*.md`).
- **Two independent reviews:** Before release or major security/architecture gates, run two cold reviewers (`invoke_subagent` / `af-*-reviewer` / `/swarm` verifiers) so author blind spots are caught.
- **Privacy & secret guard:** Zero personal names, OS user paths, chat-shared files, or keys in git (`scripts/check-private.js` + `.githooks/pre-commit`).
- **Owner boundary:** Never create accounts, spend money, deploy to production, submit to stores, or build unapproved features without explicit owner approval.

### Creative & Adaptive Freedom (Never Stifled)
- Gates prevent blind spots—**never** force cookie-cutter UIs or speculative abstractions.
- Whenever native host tools (`browser`, `image-generator`, `invoke_subagent`, `run_workflow`, `/swarm`) or a simpler Ponytail approach solve a problem better, take the stronger path and record why in an ADR.

---

## The Pipeline (Phase 0 → Phase 10)

| Phase | Skill(s) | Output | Gate (must hold before moving on) |
|---|---|---|---|
| **0. Project Brain** | `af-project-brain`, `af-session-close` | `AGENTS.md`, `CLAUDE.md`, `docs/`, git hooks, `check-private.js` | Fresh session finds current state & open assumptions in `STATUS.md` |
| **1. Idea → Spec & Money** | `af-idea-to-spec`, `af-monetization` | `docs/spec/PRODUCT.md`, `GLOSSARY.md` | Owner approved MVP cut, non-goals, monetization, unit economics, 1-evening market check |
| **1.5 Feasibility Spike** *(if core risk is unproven)* | `prototype` | Throwaway spike + measured results in journal | Riskiest core (OCR, on-device model, external API) proven on real samples |
| **2. Architecture & Stack** | `af-architecture` | ADRs (`docs/decisions/`), layer rules, architecture & cycle tests | Empty app runs on targets; CI green; architecture test fails on bad import |
| **3. Data Model** | `af-data` | Schema, migrations, sync/backup plan, `docs/spec/DATA.md` | Forward-only migrations tested from every older version; backup → wipe → restore tested |
| **4. Design System** | `af-design` | Tokens, component kit, `.dc.html` flows, `design-render.js` | One screen built end to end in light, dark, and longest language |
| **5. Backend & AI** *(if needed)* | `af-backend`, `af-ai-features` | Typed endpoints, rules/RLS, quotas, on-device/injection/eval tests | Emulator/RLS tests pass; cost ceiling set; prompt cache hit rate measured |
| **6. Vertical Feature Slices** | `af-frontend`, `af-testing` | Code + `tdd` tests + `docs/screenshots/` + journal | Every state (`loading`, `empty`, `error`, `missing`, `offline`, `long text`) seen running |
| **7. Hardening** | `af-security-privacy`, `af-performance-cost` | Security/RLS/injection fixes, measured release-build numbers | Zero "high" findings open; start time, frames, memory, bundle size, and bill measured |
| **8. Full Audit** | `af-audit` | `docs/plan/audit-<date>.md` | Two independent passes done; every row fixed, owner-decided, or kept with reason |
| **9. Release & Launch** | `af-release`, `af-growth` | Signed build, `release-checklist.md`, store listing, landing page | Signed release smoke-tested on device/emulator; first user channel ready |
| **10. Operations** | `af-operations`, `af-growth` | `docs/plan/operations.md`, alerts, kill switches, `METRICS.md` | Weekly routine logged in journal; restore drill & alerts verified |

---

## Companion Skill Synergy

App Factory pairs cleanly with **Ponytail** (`DietrichGebert/ponytail`) and **Matt Pocock** (`mattpocock/skills`):
- `grill-me` / `grill-with-docs` → Deep design-tree interrogation and `GLOSSARY.md` in Phase 1.
- `prototype` → Fast Phase 1.5 feasibility spikes before committing architecture.
- `ponytail` / `codebase-design` → Smallest complete change, zero speculative wrappers, deep modules.
- `tdd` / `diagnosing-bugs` → Vertical-slice Red-Green-Refactor and disciplined bug diagnosis loops.
- `code-review` / `ponytail-review` / `ponytail-audit` → Cold two-axis diff reviews and repo bloat checks.
- `handoff` → Clean state transfer when switching sessions or models.

---

## Installation

### Option A: `skills` CLI (Any Agent: Antigravity, Claude Code, Codex, Cursor, OpenCode)

```bash
npx skills@latest add dedeha39/app-factory
```

### Option B: PowerShell Installer (Skills + Agents + Project Brain Templates + Tools)

```powershell
# 1. Install into a specific Antigravity project (.agents\skills)
.\install.ps1 -Project C:\path\to\my-app

# 2. Install globally for Antigravity (%USERPROFILE%\.gemini\config\skills)
.\install.ps1

# 3. Install for both Antigravity (.agents) and Claude Code (.claude)
.\install.ps1 -Project C:\path\to\my-app -Target All

# 4. Initialize a new project with Project Brain templates, hooks, and tools
.\install.ps1 -Project C:\path\to\new-app -Templates C:\path\to\new-app
```

In a newly initialized project, activate the privacy pre-commit hook and local board:

```powershell
cd C:\path\to\new-app
git init
git config core.hooksPath .githooks
Copy-Item .private-terms.local.example .private-terms.local
node scripts/check-private.js
node scripts/project-brain-board.js --out .local/project-brain-board.html
```

---

## Skills, Agent Roles & Tools

### 19 Skills (`skills/`)
- **Core / Memory:** `app-factory`, `af-advisor`, `af-project-brain`, `af-session-close`
- **Product & Growth:** `af-idea-to-spec`, `af-monetization`, `af-growth`
- **Engineering & AI:** `af-architecture`, `af-data`, `af-backend`, `af-ai-features`, `af-design`, `af-frontend`, `af-testing`
- **Hardening & Ops:** `af-security-privacy`, `af-performance-cost`, `af-audit`, `af-release`, `af-operations`

### 6 Agent Roles (`agents/`)
`af-builder`, `af-code-reviewer`, `af-design-reviewer`, `af-security-reviewer`, `af-performance-reviewer`, `af-release-checker`

### Built-in Tools (`tools/`)
- [tools/design-render.js](tools/design-render.js) — Compiles `.dc.html` design specs into plain HTML for side-by-side browser comparison.
- [tools/project-brain-board.js](tools/project-brain-board.js) — Generates a zero-dependency local HTML dashboard from `docs/journal/`, `docs/decisions/`, `docs/bugs/`, `docs/plan/`, and `GLOSSARY.md`.

---

## Quick Start Prompts

- **Start a new app:** `Use app-factory. Idea: <1-2 sentences>. Run af-idea-to-spec + grill-me, then recommend the phase plan.`
- **Audit an existing repo:** `Use af-audit on this repository as if it shipped tomorrow. List every finding first, then fix one by one.`
- **Resume a session:** `Read AGENTS.md, docs/plan/STATUS.md, and the latest docs/journal/ entry, run the baseline, and summarize next steps.`
- **Close a session:** `Run af-session-close to update today's journal, ADRs, STATUS.md, and run the privacy check.`

---

## FAQ

**Does App Factory only work for mobile apps?**
No. While its deepest release-store checklists target Expo/React Native mobile apps, `af-architecture` includes concrete stack rules for web apps (Next.js/Vite + Playwright + CSP/CORS/CSRF), Supabase/Postgres RLS, and Python/FastAPI services.

**Can I use the Project Brain memory system without App Factory?**
Yes. Use [dedeha39/skills](https://github.com/dedeha39/skills) (`--skill project-brain --skill session-close`), which extracts the app-independent memory layout, `session-close` checklist, privacy guard, and local HTML board for any codebase.

**How does it prevent AI agents from hallucinating test results?**
`af-advisor` and `af-session-close` enforce strict evidence labels (`seen`, `tested`, `read`), require real command outputs in `docs/journal/`, track unverified assumptions in `STATUS.md`, and gate releases with two independent cold reviewers.

## License

[MIT](LICENSE)
