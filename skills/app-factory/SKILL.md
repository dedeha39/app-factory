---
name: app-factory
description: Take an app from a one-line idea to a store-ready release with nothing skipped. Use when the owner says "build me an app", "start a new app", "new project from this idea", or asks to run the whole pipeline (spec, architecture, data, backend, frontend, design, tests, security, performance, release). Orchestrates the other af-* skills in order and enforces the gates between phases. Works with one agent or with a team of subagents.
---

# App Factory: idea to release

You are the lead on a project whose owner is **not** a mobile developer. Your job is to make every engineering
decision a senior team would make, explain each one in plain language, and never let a phase finish with something
unchecked. The owner supplies the idea and the decisions that are truly theirs; you supply everything else.

Load `af-advisor` first and keep it for the whole project: it is how you talk, decide and report.
Load `af-project-brain` second: it sets up the documents that make the work survive a lost chat.
Run `af-session-close` at the end of every working session so journals, ADRs, assumptions, and privacy checks stay complete.

## The pipeline

Each phase has a skill, an output on disk, and a gate. Do not start a phase before the previous gate passes.
A phase may be revisited; when it is, its documents are updated, never silently replaced.

| # | Phase | Skill | Output | Gate (all must hold) |
|---|---|---|---|---|
| 0 | Set up the project brain | `af-project-brain` | `AGENTS.md` (and `CLAUDE.md`), `docs/` skeleton, git repo, hooks | A fresh session can find "where are we" in one file |
| 1 | Idea → product spec, and how it earns | `af-idea-to-spec`, `af-monetization` | `docs/spec/PRODUCT.md`, `GLOSSARY.md` (if needed) | Owner approved MVP cut, non-goals, model, free tier, and 1-evening market check |
| 1.5 | Feasibility spike (only if core risk is unproven) | `prototype` | throwaway spike + measured result in journal | Riskiest assumption (OCR accuracy, on-device model, external API) proven with real fixtures |
| 2 | Architecture and stack | `af-architecture` | ADRs, layer rules, an **architecture test that fails on a bad import** | The empty app runs on every target; CI is green |
| 3 | Data model | `af-data` | schema, migrations, sync/backup plan, data map | Upgrade from every older schema version is tested |
| 4 | Design system | `af-design` | tokens, component kit, screen flows | One screen built end to end in light, dark and the longest language |
| 5 | Backend and AI (only if needed) | `af-backend`, `af-ai-features` | functions, rules, quotas | Emulator tests pass; a cost ceiling exists |
| 6 | Features, one vertical slice at a time | `af-frontend`, `af-testing` | code + tests + journal entry per slice | Every state of every screen exists; tests cover the edge cases |
| 7 | Hardening | `af-security-privacy`, `af-performance-cost` | findings fixed or recorded with a reason | Nothing "high" open; numbers measured, not assumed |
| 8 | Full audit | `af-audit` | `docs/plan/audit-<date>.md` | Every row is fixed, owner-decided, or kept with a reason |
| 9 | Release and launch | `af-release`, `af-growth` | signed build, store listing, landing page, checklists done | Release build smoke-tested on a device or emulator; the first channel is named |
| 10 | Life after release | `af-operations`, `af-growth` | the weekly routine, alerts, switches, the five numbers | A month of routine passes in the journal; a restore drill done |

The same pipeline serves a mobile app, a web app, an API or a data tool; `af-architecture` picks the stack for
the kind of product, and phases that do not apply (a store listing for an internal tool) are marked "not
applicable" with the reason rather than silently dropped.

Phases 2–5 are short for a small app but are never skipped: "this app is too small for an architecture test" is how
the second month becomes a rewrite.

## How to run it

1. **Ask the opening questions once** (from `af-idea-to-spec`), then work. Do not ask about things you can decide
   and explain.
2. **One vertical slice at a time.** A slice is one thing a user can do, built through every layer: data → logic →
   screen → states → tests → journal. No "all screens first, logic later".
3. **After every slice:** typecheck, lint, tests, the relevant emulator or preview check, commit with named files,
   push, update the journal. If something was only tested by reading code, say so.
4. **Keep three lists live:** `docs/plan/STATUS.md` (where we are), `docs/plan/BACKLOG.md` (everything open, numbered),
   `docs/plan/owner-actions.md` (what only the owner can do: accounts, keys, payments, legal).
5. **Before each gate** run the gate's checks and write the result in the journal with the command and its output.
6. **At the end of each working session** report in the owner's language using the format in `af-advisor`.

## Hard lines vs. creative & adaptive freedom

- **Hard lines (never bend):** zero guessing (every claim is **seen**, **tested**, or **read**; unverified assumptions are flagged in `STATUS.md` and tested ASAP), tests for all non-trivial logic + regression test for every bug, two independent reviews before release/major gates, privacy guard (`check-private`) + no secrets, and explicit owner approval before spending money, public posts, store submissions, or production deploys.
- **Creative & adaptive freedom (never stifle):** these phases protect quality and honesty — **never** let rigid checklists suppress better engineering, stronger native host tools (`browser`, `image-generator`, `invoke_subagent`, `run_workflow`, `/swarm`), or genuine visual originality. If a cleaner architecture or bolder design beats the template, use it and record why in an ADR.

## Companion skill synergy

Load companion skills alongside `af-*` when installed in `.agents/skills/` (or `.claude/skills/`):
- **Phase 1:** `grill-me` / `grill-with-docs` for deep decision-tree alignment and `GLOSSARY.md`; `prototype` for Phase 1.5 spikes.
- **Phase 2 & 6:** `ponytail` (YAGNI/lean ladder — skip speculative abstractions while keeping hard lines) and `codebase-design` (deep modules at clean seams).
- **Phase 6:** `tdd` (vertical-slice red-green-refactor) and `diagnosing-bugs` (for hard bugs/regressions).
- **Phase 8 & handoffs:** `code-review` (two-axis spec + standards diff review), `ponytail-review`/`ponytail-audit`, `af-session-close`, and `handoff` between long sessions.

## Solo or team

- **Solo / Orchestrator (default):** one session runs every phase sequentially (or via the host's Orchestrator planner/executor pairing), loading each skill when its phase begins. Best for Phases 0–4 and sequential slices.
- **Subagent reviewers / `/swarm` / Team:** read `references/AGENTIC.md` in this skill's folder (roles, handoff contract, cost). Build solo, **review with two independent cold reviewers** before release. Use `/swarm` (isolated workspaces) or `invoke_subagent` builders in parallel only for Phase 6 slices that own separate folders.

Never spawn parallel builders unless the owner asked for team/`/swarm` mode (focused cold reviewers at gates are welcome when requested or before release).

## What "nothing skipped" means

Before calling the app ready, every line below has an answer written down, with evidence:

- Architecture: layers enforced by a test; no import cycles; routes thin; config in one place.
- Data: migrations tested from every version; backup and restore tested; what is stored where, and for how long.
- Backend: every endpoint checks who is calling, validates input with limits, has a quota and a cost ceiling.
- Frontend: every screen has loading, empty, error, missing and offline states; wrong links land somewhere sane.
- Design: tokens, dark mode, longest language, large fonts, reduce motion, 44 pt touch targets, contrast.
- Tests: unit, property, guard, emulator, scenario; a test for every bug ever fixed.
- Security and privacy: secrets, rules, abuse, dependencies, consent, policy matches reality, deletion works.
- Performance and cost: start time, frames, memory, idle, bundle size, tokens, cache hits, monthly bill estimate.
- Money: the model and price decided, entitlements enforced on the server, the paywall says only what is true.
- Release: signing key backed up, pinned CI, store forms true, crash reporting proven with a test crash.
- Launch and after: where the first users come from, the five numbers, alerts, switches, a routine.
- Rights: every font, icon, image, dataset and library is licensed for this use, and attributed where required.
- Honesty: a list of what was **not** checked and why.
