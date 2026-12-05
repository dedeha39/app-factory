---
name: af-idea-to-spec
description: Turn a rough app idea into a product spec with a hard MVP cut - who it is for, the one job it does, what is in and out, how it earns, what could sink it. Use when the owner describes an idea, asks "is this worth building", wants to scope a first version, or before any architecture or design work on a new app.
---

# Idea to product spec

Output: `docs/spec/PRODUCT.md`, approved by the owner. Nothing is designed or built before this exists.

## The opening questions (ask once, together — or run `grill-me`)

Ask only what you cannot decide. For each, offer your best guess so the owner can answer "yes". If the product has subtle edge cases or domain rules, follow up with `grill-me` / `grill-with-docs` (creating `GLOSSARY.md` alongside `PRODUCT.md`) until every branch of the design tree is settled.

1. Who is the first user, concretely? (One person you can picture, not "everyone who…")
2. What do they do today instead, and what is annoying about it?
3. Which platforms first: Android, iPhone, web? (Recommend one to start if money or time is tight.)
4. Does it need an account or a server at all, or can it live on the phone?
5. How should it earn: free, ads, one-time purchase, subscription? (Give a recommendation with a reason.)
6. Is anything in it regulated or sensitive: health, money, children, location, other people's data?
7. Languages and countries at launch?
8. What would make you say, three months after launch, "this worked"?

## The spec

```
# <Name>: product spec

## The one sentence
For <who>, <name> <does what> so that <outcome>, unlike <what they use today>.

## The first user and their day
<5–8 lines: when they open the app, what they do, when they close it>

## MVP: what the first version does
<3–6 user-visible capabilities, each one sentence, each testable>

## Not in the first version (and why)
<everything tempting that was cut; this list is as important as the one above>

## Money
<model, price idea, what is free forever, what the paywall protects, expected cost per active user>

## What must be true (assumptions to test first)
<the 2–4 beliefs that, if false, make the app pointless; how each is checked cheaply>

## Risks
<store policy, legal, privacy, cost that scales with users, dependence on one provider, a giant doing it for free>

## Success, measured
<2–3 numbers, e.g. "30 % of people who log once log again within 7 days">

## Decisions the owner made
<dated list; grows over the project>
```

## Cutting to an MVP

- The MVP is the **smallest thing a real person would use twice**. Not a demo, not everything.
- For every proposed feature ask: "would the first user still come back without it?" If yes, it is out.
- One core loop, done very well, with every state handled, beats five loops half done.
- Anything that needs a server, a payment, or an approval from a third party is cut unless the core loop needs it.
  Local-first apps ship faster, cost nothing to run, and have far less to get wrong.
- Write the cut features into "Not in the first version". They become the backlog, numbered.

## Checks before the owner approves (1-evening validation)

- **Does it already exist, free and good?** Search the stores and the web. Name the three closest apps, what they
  charge, and what their one-star reviews complain about. The complaints are the opening. Optionally run a quick one-page waitlist or community sanity check before investing weeks.
- **Core feasibility spike (Phase 1.5):** If the idea relies on an unproven technical core (OCR/extraction accuracy, on-device model quality, external API behaviour), recommend a small `prototype` spike against 5–10 real samples **before** locking Phase 2 architecture.
- **Store rules.** Read the current policy for the category (health claims, user-generated content, AI-generated
  content, subscriptions, children). Note anything that needs a form, a review, or a waiting period, and put it
  in `owner-actions.md` on day one. Publishing has lead times that code cannot shorten.
- **Unit economics.** If each active user costs money (AI calls, storage, messages), estimate the monthly cost per
  user and compare it with what a user can pay or be worth in ads. A free tier needs a hard quota.
- **Claims.** Health, fitness, finance, legal or scientific statements need a source the app can cite, or they do
  not ship.
- **Data.** List what personal data the idea needs. The best amount is none; the next best is "stays on the phone".

## When to say "do not build this"

Say it plainly, with the reason, when: a free and good product already does it and the idea has no angle; the
cost per user can never be covered; the idea depends on data or access the owner has no right to; or the first
hundred users cannot be named. Offer the nearest version that does work. A cheap "no" in the first hour is the
most valuable thing this skill produces.

## Present it

Give the owner the one sentence, the MVP list, the not-list, the money line and the top three risks, each with
your recommendation. Ask for a yes or for changes. Record the answer under "Decisions the owner made".
