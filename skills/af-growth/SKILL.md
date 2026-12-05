---
name: af-growth
description: Get an app found, tried and kept, and know whether it is working - store listing and keywords, the landing page, the first-run experience, the few metrics that matter, privacy-respecting analytics, asking for reviews, feedback, and what to change next. Use when preparing a store listing or launch, when installs or retention are low, when deciding what to measure, when adding analytics events, or when the owner asks how people will find the app or whether it is doing well.
---

# Growth and measurement

A good app that nobody finds, or that people open once, has not been released; it has been uploaded. This skill
covers being found, the first minute, and knowing the truth about usage without spying on anyone.

## Before launch: where the first hundred users come from

Name the channel in the spec. "The store" is not a channel; search inside the store is, and it only works for
terms people type. Realistic first channels for a solo owner:

- A community the owner is already part of, where the problem is discussed in people's own words.
- Store search for a specific phrase with intent and beatable competition.
- A useful free thing (a calculator, a template, an open-source tool) that leads to the app.
- People the app's own users send (a shareable result, an export that carries the name).

Paid advertising is the last resort for a new app: it costs more per install than a new app earns.

## The store listing

- **Name and subtitle** say what it does in the words a searcher uses. Cleverness goes in the icon.
- **Keywords**: list twenty phrases a person would type, check which ones the closest competitors rank for, and
  pick the specific ones over the big ones. Re-check every few months.
- **First two screenshots carry the whole pitch**: the app doing its job with believable data, one short caption
  each. Most people never scroll further.
- **Description**: three lines that would be enough on their own, then details. No claim the app cannot keep.
- **Localise the listing** for each language the app ships in; a translated listing in a smaller market often
  beats an English one in a crowded market.
- Every number and feature shown is true of the build in the store (see `af-release`).

## The landing page

One page on a domain the owner controls: what it is, three screenshots, the store buttons, the privacy policy,
a contact address. It gives the stores, ad networks and sign-in providers a home to verify, and gives search
engines something to index.

## The first minute

Most people who leave, leave in the first session. Walk the first run as a stranger:

- Value before any wall: the person does the main thing before being asked to sign up, pay or grant permissions.
- No empty first screen: an example, a template, or one obvious first action.
- Permission requests appear at the moment they are needed, with one sentence on why.
- A short optional tour beats a mandatory one; nothing beats an interface that does not need one.
- The second session is designed too: what brings the person back tomorrow, honestly (a reminder they chose, a
  result that is ready), not a manipulative streak.

## What to measure

Five numbers answer nearly every question. Define each one precisely in `docs/spec/METRICS.md`.

| Number | Meaning | Why |
|---|---|---|
| **Activation** | Share of new installs that do the core action once | Is the first minute working? |
| **Day-1 / Day-7 / Day-30 retention** | Share who come back | Is it worth returning to? |
| **Core actions per active user per week** | Depth of use | Is it a habit or a visit? |
| **Conversion to paid** (if paid) | Share who pay, and when | Is the offer right? |
| **Crash-free sessions** | Stability | Nothing else matters if this is low |

Add cost per active user from the usage log (see `af-performance-cost`). Avoid dashboards of thirty numbers:
nobody reads them.

## Analytics that respect people

- A **fixed list of event names** with a fixed list of allowed properties, enforced by one function that drops
  anything else, with a test. Never free text, never user content, never an account id where a random
  installation id will do.
- Off until consent where the law asks; a clear switch in settings everywhere; crash reporting on the same switch.
- Prefer a handful of events that map to the five numbers over tracking every tap.
- Say exactly what is collected in the privacy policy and the store forms.
- Small numbers lie. With fewer than a few hundred users, talk to ten of them instead of reading percentages.

## Reviews and feedback

- Ask for a store review **after a success** (a finished session, a goal reached), through the platform's own
  prompt, at most a few times a year, never on first launch and never after an error.
- An in-app "send feedback" that opens the mail app with the version and device filled in. Answer every message.
- Read one- and two-star reviews of your own app and of competitors weekly; they are a free backlog.
- Reply to store reviews, especially the unhappy ones, with what was fixed.

## Deciding what to change

One change at a time where numbers are involved, with the number you expect to move written down beforehand.
If activation is low, fix the first minute before adding features. If retention is low, the core loop is the
problem, not the marketing. If people stay and do not pay, the offer or the price is the problem.

## Gate

- The first channel is named and something has been posted or prepared there.
- Listing texts, screenshots and the landing page exist and say only true things.
- The five numbers are defined, the events that feed them are implemented behind consent, and a first weekly
  reading is in the journal.
