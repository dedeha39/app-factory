---
name: af-design
description: Design an app that looks intentional, not generated - brand direction, design tokens, type and spacing scales, light and dark, a component kit, motion rules, screen flows, design review, store screenshots. Use when starting an app's look, designing or reviewing screens, proposing design improvements, choosing colours or fonts, adding animation, or preparing store assets.
---

# Design system and UI

Good design here means: a person understands the screen in two seconds, the important thing is the biggest thing,
and the app feels like one product on every screen.

## Direction before pixels

1. **Three words for the product's character** (for example "calm, exact, encouraging"). Every later choice is
   checked against them.
2. **Look at five apps the first user already uses** and two award-level apps outside the category. Note what the
   category always does (so users feel at home) and what it always does badly (the opening).
3. **Offer the owner one direction, shown, not described**: a single key screen in light and dark. Show a second
   direction only if you genuinely cannot choose. People pick by seeing. Use `node scripts/design-render.js` for `.dc.html` design specs and the host's `browser` / `image-generator` tools when available so the owner sees a real render, not prose.
4. **Originality within guardrails:** tokens and contrast rules keep the app coherent and readable — never let them force a sterile cookie-cutter look. Avoid the generic generated look (purple gradients on everything, emoji as icons, empty glass cards, centred everything, five accents); bring intentional typography, rhythm, and visual character suited to the product's three words.

## Tokens (the single source of truth)

- **Colour:** background, surface, ink, muted ink, rule; one primary; semantic success / warning / danger with soft
  variants. Every token defined for light and dark. Check contrast (AA) for every ink-on-surface pair with a script.
- **Type:** one family for text, optionally one for numbers or headings. A scale of 6–8 sizes with line heights.
  Tabular numerals wherever numbers align or change.
- **Spacing:** a 4-pt scale. **Radii:** three or four values. **Elevation:** at most two shadows.
- **Motion:** two or three durations and one or two easings, named.
- No raw hex colour or pixel font size in a screen; a test can enforce it.

## Component kit

Build these once, with every state, before the second screen: button (primary, secondary, destructive, loading,
disabled), text field and number field (empty, focused, filled, error, suggested), list row, card, chip, segmented
control, sheet, toast with undo, empty state, missing state, tab bar. A gallery screen (developer-only) shows them
all in both themes; it is the cheapest design review there is.

## Screen design

- Start from the **flow**: the list of screens and the arrows between them, including the empty and error exits.
- One primary action per screen, in the thumb's reach. Secondary actions are visibly secondary.
- The first screen answers "what do I do now?" without scrolling.
- Numbers the user cares about are large; labels are small and muted.
- Density is a choice: a logging screen used with sweaty hands wants big targets; a history screen may be dense.
- Text is written like a person talks. Buttons say what happens ("Save set", not "OK"). Errors say what to do.
- Onboarding is short and skippable; value before sign-up; permission requests at the moment they make sense,
  with a sentence on why, never on first launch.

## Motion

- Motion explains: where something came from, what changed, that an action landed. If removing an animation loses
  no information, it was decoration; keep decoration rare and brief.
- 150–250 ms for interface changes; springs for things the finger moves; nothing loops forever on a working
  screen (it costs battery and attention).
- Celebrations are earned and short: a finished workout, a record, a streak. One per event.
- Everything respects reduce motion: the state still changes, it just does not travel.
- Run on the UI thread; measure dropped frames on a low-end device or emulator before adding more.

## Design review (run on every screen before it is called done)

1. Squint: is the most important thing the most visible?
2. Is anything misaligned, or spaced off the 4-pt grid?
3. Light and dark; longest language; largest font; smallest phone.
4. Empty, loading, error, missing.
5. One-handed reach for the primary action.
6. Does it look like the same app as the screen before it?
7. Would the first user understand every word?

Write findings as a list with a screenshot each (in `docs/screenshots/`); fix or record with a reason. When `.dc.html` design files exist, render them with `node scripts/design-render.js` and compare side by side against the live screen in a browser/emulator before calling a screen done.

## Suggesting improvements to an existing design

Lead with the two or three changes that most help the user, each with why and what it costs to do. Show before
and after when you can. Separate "this is broken" (cut text, unreadable contrast, a dead end) from "this could be
nicer"; fix the first kind without asking, propose the second.

## Store assets

Icon legible at 48 px and distinct among neighbours; screenshots that show the app doing its job with real-looking
data and a short caption each; the first two screenshots carry the whole pitch. Every number shown is true of the
shipped app (if the catalogue has 113 items, no screenshot says 110).
