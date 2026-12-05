# App Factory: the guide

For an owner who is not a mobile developer and wants apps built professionally, with nothing important missed.
This guide explains what the kit is, why each part exists, and how to use it. The skills themselves are written
for the model; this document is written for you.

## 1. What this is

A set of **19 skills**, **6 agent roles**, **document templates** and this guide. Together they describe how a
careful senior team takes an idea to a released app: what gets decided, in which order, what gets checked, and
what "done" means at each step.

It was written from a real project: an app taken through build, release and a full pre-release audit. Every rule
in the skills exists because something went wrong, or nearly did, without it. A few examples of what that audit
found in code that already passed its tests:

- A paywall promised "unlimited" while the server had a cap, and listed a feature that did not exist yet.
- Developer screens were reachable in the release build by anyone who knew the address.
- Temporary records were meant to expire; the expiry rule was in a file and had never been deployed.
- A screen crashed if the thing it showed was deleted while it was open. No test caught it; a linter did, the
  first time one was run.
- The AI calls had prompt caching "enabled" and were reading zero tokens from the cache. Moving one block of text
  made the second call 99 % cached.
- Android was quietly copying the app's files to the user's cloud account, against what the privacy policy said.
- The build pipeline went red on a day nobody changed the code, because a tool it downloaded shipped a broken version.

None of these is exotic. They are what gets missed when nobody is assigned to look. The kit assigns someone.

## 2. The idea in one picture

```
 idea ─► spec ─► architecture ─► data ─► design ─► backend/AI ─► features ─► hardening ─► audit ─► release ─► life after
          │          │            │        │           │            │            │           │         │
        owner     a test       upgrade   one real   emulator    every state   measured    a written   smoke test
        says yes  that fails   tests     screen     tests +     of every      numbers,    list, each  on a release
                  on a bad               in dark +  a cost      screen seen   no "high"   row closed  build, then
                  import                 longest    ceiling                   open                    your word
                                         language
```

Each arrow is a **gate**: a short list of things that must be true before moving on. Gates are what stop "we will
fix it later" from becoming "we shipped it".

Two things run through every phase:

- **The adviser** (`af-advisor`): how the model talks to you. One recommendation, plain language, questions only
  when the decision is really yours, honest about what it did not verify.
- **The project brain** (`af-project-brain`): the documents that hold the project's memory, so a new chat, a new
  model or a new person can continue.

## 3. The skills, and why each exists

| Skill | In plain words | The mistake it prevents |
|---|---|---|
| `app-factory` | The conductor: phases, gates, order | Building screens before knowing what the product is; skipping a phase because "the app is small" |
| `af-advisor` | How the model should behave as your technical lead | Ten options instead of one recommendation; confident claims nobody checked; features built without asking |
| `af-project-brain` | The written memory of the project | Losing everything when a chat ends; repeating a mistake that was already solved |
| `af-session-close` | End-of-session memory, privacy, and assumptions closure | Ending a chat with unlogged commands, missing ADRs, or leaked private terms |
| `af-idea-to-spec` | Idea → a written product with a hard cut | Building too much; building what already exists free; discovering the business model after launch |
| `af-monetization` | How it earns, and what the paywall may promise | A free tier that costs more than the app earns; a paywall that says something the code does not do |
| `af-architecture` | The skeleton, with rules a test enforces | Code that works today and cannot be changed in three months |
| `af-data` | Tables, upgrades, sync, backup, cloud data and its lifetime | Losing user data in an update; storing things forever; a backup that never restores |
| `af-backend` | Server code that checks, limits and counts | An endpoint anyone can call a million times at your cost |
| `af-ai-features` | AI that proposes while the app decides | An AI that changes too much, costs too much, or says something the app cannot stand behind |
| `af-frontend` | Every state of every screen | Blank screens, cut text, dead ends, an app that only works on the happy path |
| `af-design` | A look that is one product, on purpose | The generic generated look; a different style on every screen |
| `af-testing` | Tests that catch tomorrow's mistake | Tests that pass and prove nothing |
| `af-security-privacy` | Leaks, abuse, and promises kept | A key in the repository; a free tier that resets by deleting the account; a privacy policy the code contradicts |
| `af-performance-cost` | Speed, battery, size, and the bill | Optimising by feeling; a bill nobody predicted |
| `af-release` | The checklist to publish | Finding out on launch day that the store wants three weeks of testing |
| `af-audit` | The inspector's full pass | Believing the app is ready because the author says so |
| `af-growth` | Being found, the first minute, the few numbers that matter | A good app nobody finds; measuring thirty things and learning nothing |
| `af-operations` | Looking after a live app | Finding out about a crash, a bill or a policy deadline from a user |

### How the model is told to behave (the adviser)

You asked for something that makes the model recommend well. `af-advisor` is that. Its core rules:

1. **Recommend one option**, with the reason and what would change the answer.
2. **Decide what is technical; ask what is yours** (money, legal, what users are promised, anything public, new
   features), all questions together, each with a recommendation, so "yes" is enough.
3. **Never guess.** Every claim is marked *seen* (ran it and looked), *tested* (an automated test asserts it) or
   *read* (inferred from code). You will see these words in reports; they tell you how much to trust a line.
4. **Say what was not checked.** Every report has that section.
5. **Look for what others miss**, with a fixed set of questions: what happens with nothing, with ten thousand,
   after deletion, with a wrong clock; is every word on the screen true; who else can call this and what does it
   cost; what is stored and who deletes it; what breaks when a tool changes tomorrow.
6. **Push back** when you are about to hurt yourself, then do what you decide, and record that you decided it.

### Design

`af-design` covers the look end to end: choosing a direction (shown as a real screen, not described), the tokens
(colours, type, spacing, motion) that keep every screen consistent, a kit of components built once with every
state, the rules for animation (it must explain something, it must stop, it must respect "reduce motion"), a
review checklist run on every screen, and how to propose improvements to an existing design: the few changes that
help the user most, each with why and how much work, separating "broken" from "could be nicer".

## 4. How to use it

### Install

From the kit folder, in PowerShell:

```powershell
.\install.ps1                                        # Antigravity global (%USERPROFILE%\.gemini\config\skills)
.\install.ps1 -Project C:\path\to\app                # Antigravity project (.agents\skills)
.\install.ps1 -Project C:\path\to\app -Target All    # both Antigravity (.agents) and Claude Code (.claude)
.\install.ps1 -Templates C:\path\to\new-app          # also copy Project Brain templates, hooks and scripts
```

The skills then load automatically in **Antigravity** (`.agents/skills/`) and **Claude Code** (`.claude/skills/`) when their description matches what you ask, or when you name them. You can edit any skill; run the installer again to update the copies.

### Hard lines vs. creative freedom

The kit enforces **hard lines** that never bend: zero guessing (every claim labelled *seen*, *tested* or *read*, with unverified assumptions tracked in `STATUS.md`), tests for every non-trivial behaviour and every fixed bug, two independent reviews before release, strict privacy (`scripts/check-private.js`), and owner approval before spending money or publishing.

At the same time, **never let process checkboxes stifle creativity or better engineering**: if the host's native tools (`browser`, `image-generator`, `invoke_subagent`, `run_workflow`, `/swarm`) or a simpler Ponytail solution beat a template, use them and record the choice in an ADR.

### Start a new app

Open a session in an empty folder and say:

> Use the app-factory skill. Idea: *a pocket logbook for car maintenance that reads receipts from a photo.*
> Ask me the opening questions once, then run the pipeline.

What happens next:

1. You get about eight questions, each with a suggested answer. Answer in a few words.
2. You get a one-page product spec: what the first version does, what it deliberately does not, how it earns, the
   top risks. You approve or change it. **This is the most valuable ten minutes of the project.**
3. The model sets up the repository, the documents, the checks, and builds one slice at a time. After each, it
   reports what a user can now do.
4. It asks you only for decisions and for things only you can do (accounts, keys, payments). Those are collected in
   `docs/plan/owner-actions.md`. **Look at that file in the first week**: store accounts, tester recruitment and
   legal questions have waiting times that no amount of code shortens.
5. Before release it hardens, audits, builds a signed release, tests that build on an emulator, and tells you what
   is ready, what is not, and what it could not verify.

### Audit an app that already exists

> Use the af-audit skill on this repository as if it shipped tomorrow. Write the list first, then fix the items one
> by one. Ask me only about new features and owner decisions.

You get a file with every finding, each ending as *fixed*, *owner*, *kept* or *later*. Ask for a second round
after you deploy: the first pass never finds everything.

### Day to day

- "Where were we?" → the model reads `STATUS.md` and the last journal entry and tells you.
- "Add X" → it proposes how X fits, what it costs to run, and what it leaves out; builds after your yes.
- "Is this ready?" → it runs the release checklist and answers with evidence.
- "Remind me about …" → it goes on the reminder list that closes every report until you say it is done.

## 5. One agent or a team

Details are in `skills/app-factory/references/AGENTIC.md`. The short version:

| Mode | Cost | When |
|---|---|---|
| **Solo / Orchestrator** | 1× | Default. One session (or Planner+Executor Orchestrator) does Phases 0–4 and sequential slices |
| **Solo + 2 independent reviewers** | roughly 1.3–1.8× | **Best value.** Two cold reviewers check security, performance, design and code at gates |
| **`/swarm` / Full team** | roughly 2.5–5× | Parallel builders in isolated workspaces for independent slices, or parallel pre-release audits |

The cost figures are estimates, not measurements; your first project will give you real ones.

A reviewer that did not write the code is worth more than a second builder: it does not share the author's blind
spots. If you want to try agents without spending much, try the reviewers first, before a release.

Agents start only when you ask ("use the team", "review with agents").

## 6. What you will be asked, and what you will not

**You decide:** what the product is; what the first version leaves out; the price and the free tier; anything
legal or public; whether to publish; new features; trade-offs between privacy, convenience and money.

**The model decides and tells you:** frameworks and libraries; folder structure; how to test; how to store data;
how to fix a bug; when to refactor; how to make something faster.

**The model will not do without your word:** create accounts, pay for anything, publish to a store, deploy to
production, delete data, post publicly, or build a feature you did not approve.

## 7. Honest limits

- **"Nothing missed" is a direction, not a guarantee.** The kit makes misses rare and visible: each gate names what
  was checked, and each report names what was not. Read the "not checked" section; it is where the risk is.
- **Some things need a real phone, a real payment, or a lawyer.** An emulator cannot show a real ad, the feel of a
  vibration, or what a regulator thinks. The kit makes sure those are listed, not skipped silently.
- **Stores and laws change.** The skills say "read the current rule" where a rule is time-sensitive (testing
  requirements, consent regions, model prices). Trust the live source over any number in a document, this one included.
- **The kit itself has not yet been run end to end on a brand-new idea.** It was written from one finished
  project and checked for consistency (headers parse, every reference resolves, the installer works). Expect to
  adjust it after the first new app; edit the skills and run the installer again.
- **It is strongest for mobile apps.** Web apps, APIs and data tools are covered by the same pipeline with other
  defaults (see `af-architecture`), but with less hard-won detail.
- **A model can be wrong with confidence.** That is why the working rule is "run it and look", why reviewers start
  cold, and why you get evidence labels instead of adjectives.

## 8. Glossary

| Word | Meaning |
|---|---|
| ADR | Architecture Decision Record: one short file per important technical decision, with the reason |
| Slice | One thing a user can do, built through every layer and tested, before starting the next |
| Gate | The list of things that must be true before a phase is called finished |
| Guard test | A test that reads the source code and fails if a project rule is broken |
| Emulator | A copy of the phone, or of the backend, running on the PC for testing |
| Local-first | The app works fully on the phone without a network; the cloud is optional backup and sync |
| Quota | How many times a person may use something in a period |
| TTL | Time to live: an expiry date on a record, after which the database deletes it |
| Idempotent | Doing it twice has the same effect as doing it once (important for payments and rewards) |
| Token (AI) | The unit an AI provider charges for; roughly three-quarters of a word |
| Prompt cache | A provider's discount for text it has seen at the start of a recent request |
| CI | Continuous integration: a server that runs all checks on every change |
| Signed build | The app file stamped with your private key; only that key can ever update the app |
| Staged rollout | Releasing to a small share of users first, to catch problems early |
| Seen / tested / read | How a claim was verified: observed running / asserted by an automated test / inferred from code |

## 9. Files in the kit

```
app-factory/
  GUIDE.md        this document
  README.md       overview, pipeline gates, installation, FAQ
  llms.txt        structured index for AI agents and search crawlers
  install.ps1     copies skills, agents, templates, and tools into place
  skills/         the 19 skills (one folder each, SKILL.md inside)
    app-factory/references/AGENTIC.md        one agent or a team: roles, handoffs, cost
    af-project-brain/assets/templates/       AGENTS.md, CLAUDE.md, scripts/, .githooks/, and the docs/ skeleton
  agents/         the 6 agent roles for subagent / team / swarm mode
  tools/          design-render.js and project-brain-board.js (copied to scripts/ on -Templates)
```

### Tool: see a design before building it (added 2026-11-14)

`tools/design-render.js` (copied as `scripts/design-render.js` when `-Templates` is used) turns a design canvas file (`*.dc.html`, with `{{…}}`, `<sc-for>` and `<sc-if>`) into plain HTML
you can open in a browser: `node tools/design-render.js Screen.dc.html out.html [dark] [theme]`, then serve the folder
with any static server. Always look at the rendered design, and compare it side by side with the built screen (using the `browser` tool or an emulator), before
calling a screen done: building from written notes alone produced widgets far from their design in an earlier project.
