---
name: af-frontend
description: Build and review app screens so no state is forgotten - loading, empty, error, missing, offline, long text, large fonts, keyboard, deep links, lists that grow, accessibility and translations. Use when building or reviewing any screen or flow, when a screen "looks blank" or "cuts text", and as the checklist every feature slice must pass.
---

# Frontend and the states of a screen

Most bugs users see are not wrong calculations. They are a screen in a state nobody designed.

## Every screen answers all of these

| State | Question | Rule |
|---|---|---|
| Loading | What shows before the data is there? | A skeleton or the last known content; never a blank page for more than a blink |
| Empty | What shows with no data yet? | A sentence on what this is for and one button to start |
| One / many | Does it work with 1 item and with 10,000? | Lists that can grow are paged or virtualised; "show older" beats rendering everything |
| Error | What if the action fails? | Say what happened in plain words, keep what the user typed, offer retry |
| Missing | What if the thing was deleted or the link is old? | A "nothing here" view with a way back; never `return null`, never a bare dash |
| Offline | What if there is no network? | Local features work; network features say so and do not spin forever |
| Signed out | What if there is no account? | The app is usable; account features explain what an account adds |
| Interrupted | What if the app is killed mid-action? | Reopen to a consistent state; an open session reads as "still open", not as a 17-hour timer |
| Wrong address | What if the route does not exist? | The app's own not-found screen, in the user's language |

Write the states in the slice's notes before coding. A screen is done when each has been **seen**.

## Text and layout

- Design for the **longest language** you ship and for the largest system font. German and Turkish break layouts
  that English fits. A label next to a number needs room to wrap, or its own line.
- Never let a word break mid-word in a tile; put the number and its unit word on separate lines if needed.
- Number inputs fit their longest value in every unit (pounds have more digits than kilograms).
- No hard-coded strings; plurals through the translation layer with a count; numbers, dates and units formatted
  per locale. A test fails on a string literal in a screen.
- Touch targets are at least 44 × 44 pt, also for icons. Two tappable things are never nested (invalid on the web
  and confusing for screen readers).

## Accessibility

- Every control has a label a screen reader can speak; icons alone are not labels.
- Headings are marked as headings; live regions announce results and errors.
- Colour is never the only signal; contrast meets WCAG AA in light and dark.
- **Reduce motion** is honoured, from the system setting and from the app's own switch, by every animation. The
  animation library usually knows only the system setting: route every animation through one helper and add a test
  that reads the source for any animation that skips it.
- Haptics and sounds can be turned off.

## Navigation and input

- Back always goes somewhere sensible; a screen opened from a link with nothing behind it offers "home".
- The keyboard never covers the field being typed in or the button that submits it.
- A destructive action asks once, says what will be lost, and where possible offers undo instead of a dialog.
- Double taps do not create two of anything. Buttons disable while their action runs.
- Forms keep their content when the user leaves and returns.

## Permissions and notifications

- Ask for a permission at the moment it is needed, after a sentence that says why, never on first launch. If it
  is refused, the feature explains what it needs and how to turn it on; nothing else breaks.
- Ask only for what is used. Every permission in the build is justified in one line in the spec; template
  defaults that are not needed are removed.
- Notifications the person chose (a reminder, a timer ending) are welcome; marketing pushes are not. Each kind has
  its own switch, and quiet hours are respected.
- Tapping a notification opens the screen it is about, also when the app was closed.
- Schedule on the device where possible; a server push needs a token store, consent and an expiry.

## Translations

- The source language file is the specification: every other language has the same keys and placeholders (a test
  checks it).
- Machine translation is a draft. A native reader checks the screens, not the file: context changes the word.
- Leave room: translated text is often a third longer. Never build a sentence by gluing translated fragments.
- Dates, numbers, units, currency and plural forms come from the locale, not from string tricks.
- If a right-to-left language is planned, mirror the layout from the start; it is expensive to add later.

## React and React Native specifics

- Hooks are called before any early return; the linter enforces it as an error.
- No state updates in render; derive values, do not mirror them in state.
- Timers and subscriptions are cleaned up; nothing ticks when its screen is not visible. A finished countdown
  stops scheduling frames.
- Animations run on the UI thread (the animation library's own driver), not through `setState` per frame.
- Images are sized to their display size; a photo picker never loads a full-resolution image into memory to show
  a thumbnail.
- Web is a different platform: layout animations, nested buttons and unknown DOM props behave differently. If the
  web build is used at all, it is tested as its own target.

## How to check a screen

1. Run it. On a phone-sized viewport, in light and dark, in the longest language, with the largest font. Use the host's live browser tool (e.g. Antigravity `browser` subagent) or device/emulator and save visual proofs to `docs/screenshots/`.
2. Open it with real data, with none, and through a wrong link.
3. Measure instead of eyeballing where a tool can: an element whose `scrollWidth` exceeds its `clientWidth` is
   clipped; the console shows nested-button and unknown-prop errors. Compare against rendered `.dc.html` (`node scripts/design-render.js`) when design files exist.
4. Read the screen-reader tree once.
5. Write what was seen in the journal; add a guard test for anything that was broken.

## Gate for a slice

Every state above seen on a device, emulator or preview; strings translated; labels present; tests for the logic
and a guard for each bug found on the way.
