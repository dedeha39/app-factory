---
name: af-architecture
description: Choose the stack and set the architecture so it cannot rot - layers with allowed imports enforced by a test, feature folders, one place for configuration, decision records, CI from day one. Use when starting an app's code, choosing frameworks or a backend, reorganising a codebase, or when asked to check or improve architecture.
---

# Architecture and stack

Output: ADRs for each choice, a running empty app on every target, a green CI, and an **architecture test** that
fails when a file imports something its layer may not.

## Choosing the stack (default, and when to leave it)

| Need | Default | Leave it when |
|---|---|---|
| Android + iPhone from one codebase | Expo (React Native) with TypeScript, file-based routing | Heavy 3D / games (use a game engine); deep native-only features on one platform (go native) |
| Data on the phone | SQLite through a small typed data layer, migrations in code | The app is a thin client of a server that already exists |
| Accounts, cloud backup, small backend | Firebase (Auth, Firestore, Functions) **or** Supabase (Postgres, Auth, Edge Functions) | Relational reporting matters a lot → Supabase. Realtime/offline sync built in matters → Firebase |
| Web only | Next.js or plain Vite + React | — |
| AI features | Called from the backend only, never from the app with a key | On-device model is good enough and privacy is the selling point |
| Payments | The stores' own billing through a billing library | Selling physical goods or services (then a payment provider) |

### Other kinds of product

The pipeline and its gates are the same; the defaults change.

| Product | Default stack | What replaces the phone-specific parts |
|---|---|---|
| Web app with accounts | A React meta-framework or Vite + React, managed Postgres with Row-Level Security (Supabase/Neon), host serverless functions | Responsive layout, browser support list, CSP/CORS/CSRF headers, Core Web Vitals, Playwright E2E, SEO/social previews |
| Internal tool or dashboard | The simplest thing that works (a small web app, or a notebook-style app framework) behind single sign-on | Access control and audit log matter more than polish |
| API or backend service | A typed framework in the language the owner maintains (Python/FastAPI + Pydantic or TypeScript), Postgres, a queue only when needed | An OpenAPI contract, versioning, rate limits, a health endpoint, structured logs, pytest/vitest contract tests |
| Data or AI pipeline | Python, an orchestrator only when there is more than one job, tests on fixtures, data-quality checks as code | Idempotent runs, backfills, schema contracts, cost per run, lineage notes |
| Command-line tool or library | The ecosystem's standard packaging | Semantic versioning, a changelog, examples that are tested |
| Browser extension | The current extension manifest version, minimal permissions | Store review of permissions, an update channel, no remote code |

Whatever the product, the owner must be able to maintain it: prefer the language and platform they already know
over a marginally better one they do not.

Prefer **local-first**: the app works fully without a network and without an account; the cloud is for backup,
sync and features that truly need a server. It is faster to build, free to run, private by default, and removes
whole classes of bugs (loading spinners, partial failures, auth walls).

Check the current versions and the framework's own upgrade guide before starting; do not rely on memory for
version-specific APIs. Record the versions in the first ADR.

## Layers

```
engine/      pure logic: calculations, rules. No I/O, no framework. Easiest to test, tested hardest.
db/          the only place that knows SQL. Typed functions in, typed rows out.
features/    one folder per capability: model.ts (logic over db), repo.ts (its data access), Screen.tsx, __tests__/
ui/          shared components, theme tokens, motion. Knows nothing about features.
i18n/        languages and formatting (numbers, dates, units).
app/         routes only: thin files that pick a screen. No logic here.
app-state/   the few React contexts the whole app shares.
```

Allowed imports go one way: `app → features → db → engine`; `ui` and `i18n` are leaves anyone above may use.
A feature may use another feature's model, never its screen. Screens do not call the database layer directly.

**Enforce it with an AST architecture test**, not with good intentions: a test that walks `src/`, parses static
`import`, `require()`, and dynamic `import()`, and fails with the offending file and line — including strict UI view
(`*.tsx`) isolation so UI files never import `db/` directly (projected `ScreenData` only). Add a second test that
fails on **import cycles** (type-only imports do not count). When legacy code breaks a rule, freeze the list of
offenders in the test so no new one can join, and shrink it over time.

## Rules that keep it healthy

- **Configuration in one file per side** (app, backend): model names, limits, prices, regions, feature switches.
  Values that may change without a release read an environment variable first, through a parser that rejects
  nonsense (a non-number must fall back to the default, never become `NaN`).
- **Pure logic is separated from screens** so it can be tested without rendering anything. If a screen has an
  `if` worth testing, move it to `model.ts`.
- **No hard-coded user-visible strings**; every string goes through the translation layer from the first screen.
- **Hooks before any early return** in a component. A hook after `if (!thing) return …` crashes the day the thing
  is deleted while the screen is open. The linter must run this rule as an error.
- **Stable contexts and timers:** wrap shared React Context values in `useMemo`, and keep timer effect callbacks in
  refs so parent re-renders never reset active countdowns.
- **Developer-only screens are gated in the route itself** (`__DEV__ ? <Tool /> : <Missing />`), not just hidden
  from a menu; a deep link reaches any route.
- **A not-found route and a "missing" component exist from day one.**
- **Dependencies are few and chosen on purpose.** Apply the Ponytail ladder before adding any package: is it needed, already in codebase, stdlib/platform feature, or 30 lines of code? If adding one: is it maintained, does it support the current framework version, what does it weigh? Remove what nothing imports.
- **Deep modules over shallow boilerplate:** Follow `codebase-design` — hide real complexity behind small, clean seam interfaces rather than scattering thin pass-through wrappers.
- **Local patches to a dependency** live in `patches/`, are applied on install, and are explained in a bug file.
  A patch is tied to one version: updating that package means re-porting the patch.

## CI from the first commit

Typecheck (app and backend), lint, tests, the private-terms check, the framework's own doctor. **Pin tool
versions** that are fetched at run time (`npx tool@x.y.z`): an unpinned tool will one day ship a broken release and
turn your CI red for a reason that is not yours. Checks that depend on "the newest version published today" must
inform, not fail.

## Gate

- The empty app starts on each target (emulator, simulator or device, and web if used).
- CI is green; the architecture and cycle tests exist and have each been seen failing on a deliberate violation.
- ADRs exist for: stack, data storage, backend (or "none"), navigation, state, testing approach.
