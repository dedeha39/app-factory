# Running the App Factory with one agent or with a team

The same skills serve both ways of working. What changes is who loads them and how work is handed over.

## Which mode, when

| Mode | What it is | Cost | Use it when |
|---|---|---|---|
| **Solo / Orchestrator** | One session (or Planner+Executor Orchestrator) runs every phase sequentially | 1× | Default. Phases 0–4, dependent slices, and whenever token budget matters |
| **Solo + independent reviewers** | One session builds; **two cold reviewers** (subagents) review security, performance, design, and code at gates | roughly 1.3–1.8× | **Recommended step up.** Before every release and after major features |
| **`/swarm` / Full team** | Coordinator plans & integrates; parallel workers build independent slices in isolated workspaces; verifiers gate | roughly 2.5–5× | Phase 6 independent multi-folder slices or parallel multi-axis pre-release audits |

The cost column is an estimate from how much each mode re-reads, not a measurement. Measure it on your own first
project (the session's usage report shows tokens per agent) and replace these numbers with yours.

Why two independent reviewers: an agent that wrote the code believes it, and one reviewer can share a blind spot. Two cold reviewers with distinct lenses (or models), starting with only the diff and the relevant skill, behave like real senior peers. Parallel builders save wall-clock time, not tokens, and add merge work.

In **Antigravity**: use **Orchestrator** for Solo sequential work, **`invoke_subagent`** (or **`run_workflow`**) for targeted cold reviewers and pipelines, and **`/swarm`** with isolated `share`/`branch` workspaces for parallel Phase 6 slices. In **Claude Code**: definitions live in `.claude/agents/`.

## The roles

Role prompts live in the kit's `agents/` folder (installed to `.claude/agents/` for Claude Code, or passed directly as role briefs to `invoke_subagent` / `define_subagent` / `/swarm` in Antigravity). Each role loads the skills named in its file and writes its result to disk.

| Agent | Phase | Skills it loads | Writes |
|---|---|---|---|
| `af-builder` | 6 | `af-frontend`, `af-testing`, plus `af-data` / `af-backend` / `af-ai-features` as the slice needs | code, tests, a journal section |
| `af-code-reviewer` | gates 2, 6, 8 | `af-architecture`, `af-testing`, `af-frontend` | `docs/reviews/<date>-code.md` |
| `af-security-reviewer` | gates 5, 7, 8 | `af-security-privacy`, `af-data`, `af-backend` | `docs/reviews/<date>-security.md` |
| `af-performance-reviewer` | gates 7, 8 | `af-performance-cost` | `docs/reviews/<date>-performance.md` |
| `af-design-reviewer` | gates 4, 6, 8 | `af-design`, `af-frontend` | `docs/reviews/<date>-design.md` |
| `af-release-checker` | gate 9 | `af-release`, `af-testing` | the filled release checklist |

The **lead** is the main session. It runs `app-factory`, `af-advisor`, `af-project-brain`, `af-idea-to-spec`,
`af-architecture`, `af-monetization`, `af-growth`, `af-operations` and `af-audit` itself: talking to the owner,
deciding the architecture and the business model, and keeping the project brain are not delegated.

## The handoff contract

An agent starts with no memory of the conversation. Whatever it needs must be in its brief or on disk.

**A brief always contains:**

1. The goal in one sentence, and what "done" means (the gate).
2. The files or folders in scope, and what is out of scope.
3. Where the project brain is (`AGENTS.md` / `CLAUDE.md`, `docs/plan/STATUS.md`) and which skills to load.
4. The interfaces it must not change, or must change in an agreed way.
5. What to write back, and where.

**A result always contains:**

1. What was done or found, as a list.
2. For each item the kind of evidence: **seen**, **tested**, or **read**.
3. What was not checked, and why.
4. Files changed (builders) or findings with file and line, severity, and a concrete failing scenario (reviewers).
5. Questions for the owner, each with a recommendation.

The lead reads results critically: an agent's "done" is a claim. The lead re-runs the checks before merging and
verifies a sample of findings before fixing them. A reviewer's finding without a failing scenario is a hypothesis.

## Parallel builders without collisions

- Slice by **folder ownership**: one builder per `features/<name>/`. Shared code (`ui/`, `db/`, config, locale
  files) is changed only by the lead, or by one builder at a time.
- Agree the interface first: the lead writes the types and function signatures a slice exposes and consumes.
- Each builder works in its own git worktree or branch and never pushes to the main branch.
- Translation files and migrations are merge magnets: give each builder a reserved key prefix and a reserved
  migration number.
- The lead integrates one slice at a time: rebase, full checks, a look at the running app, then merge.

## Keeping the cost down

- Start reviewers with **the diff and the skill**, not the whole repository.
- One reviewer per concern is better than one agent asked to "review everything": narrow briefs find more.
- Do not run reviewers after every commit. Run them at gates.
- Use a smaller, faster model for mechanical agents (lint fixes, translation of strings, test scaffolding) and the
  strongest model for the lead, the security reviewer and anything touching money or data loss.
- Cap each agent's scope so it cannot wander: name the folders.
- Before the team mode, ask whether the slices are truly independent. If not, solo is faster.

## Prompts for the lead

**Solo, new app**

> Use the app-factory skill. Idea: <one or two sentences>. Ask me the opening questions once, then run the
> pipeline. Explain decisions in plain language and recommend one option each time.

**Solo + reviewers, before a release**

> Run the app-factory hardening and audit phases. At the gate, start the security, performance, design and code
> reviewers as agents on the diff since the last release, verify their findings yourself, fix what is real, and
> report.

**Full team, feature sprint**

> Team mode. Plan these slices: <list>. Write the interfaces first, then run one af-builder per slice in its own
> worktree. Integrate one at a time with full checks. Run the reviewers at the end.

**Audit of an existing app**

> Use the af-audit skill on this repository as if it shipped tomorrow. Write the list first, then fix the items one
> by one. Ask me only about new features and owner decisions.
