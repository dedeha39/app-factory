# 0001: Multi-agent host compatibility (Antigravity + Claude Code) and creative freedom

- **Date:** 2026-12-05
- **Status:** Accepted

## Context
`app-factory` v1 was written exclusively around Claude Code (`.claude/skills`, `.claude/agents`, `CLAUDE.md`, `Skill` tool) and a single mobile-heavy stack assumption (Expo + Android + Firebase). Several referenced templates (`PRODUCT.md`, `audit-template.md`, `owner-requests.md`, `questions.md`, `assets.md`, `check-private.js`), `tools/design-render.js` wiring, on-device AI / indirect prompt-injection rules, and integration with `ponytail` / `mattpocock/skills` were missing. In addition, strict process checklists needed an explicit separation between non-negotiable engineering/honesty guardrails and creative/architectural freedom.

## Options considered
1. Keep `app-factory` Claude-Code-only and add only minor doc notes.
2. Upgrade `app-factory` to support both Antigravity (`.agents/skills/`, `AGENTS.md`, `browser`, `image-generator`, Orchestrator/`invoke_subagent`/`/swarm`) and Claude Code (`.claude/`), integrate companion skills (`ponytail`, `grill-me`, `prototype`, `tdd`, `diagnosing-bugs`, `code-review`, `handoff`), ship complete Project Brain templates + `check-private.js`, and codify **Hard Lines vs. Creative & Adaptive Freedom**.

## Decision
Adopted Option 2. `install.ps1` now defaults to `-Target Antigravity` while supporting `-Target Claude` and `-Target All`, creates missing target directories cleanly, and deploys `AGENTS.md`, `CLAUDE.md`, `scripts/check-private.js`, `scripts/design-render.js`, `.githooks/pre-commit`, and all lifecycle `docs/` templates.

## Consequences
- Easier: Fresh projects in Antigravity or Claude Code start with complete Project Brain memory, automated privacy checks, visual `.dc.html` + `browser` verification, and clear synergy with Ponytail/TDD/Grill-Me.
- Harder: Two entry-point templates (`AGENTS.template.md` and `CLAUDE.template.md`) must stay aligned when core rules change.
- Must remain true: Zero guessing (evidence labeled `seen`/`tested`/`read`), unverified assumptions tracked in `STATUS.md`, and privacy guard passing cleanly (`node scripts/check-private.js`).
