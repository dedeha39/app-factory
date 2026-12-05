# Test scenarios

Scenarios a person runs on an emulator or device. One row per scenario. A row is never deleted; a changed
expectation is struck through and rewritten with the date.

Result: **pass**, **fail (bug NNNN)**, **blocked: why**. Always with the date and the build.

## A. First run
| # | Steps | Expected | Result |
|---|---|---|---|
| A1 | Fresh install, open | Onboarding, skippable; the app is usable without an account | |
| A2 | Deny every permission asked | Nothing breaks; each feature says what it needs | |

## B. The core flow
| # | Steps | Expected | Result |
|---|---|---|---|
| B1 | <the main thing a user does, start to finish> | | |
| B2 | Kill the app in the middle, reopen | A consistent state; nothing lost; no absurd timer | |

## C. Unhappy paths
| # | Steps | Expected | Result |
|---|---|---|---|
| C1 | Open a link to something deleted | "Nothing here" with a way back | |
| C2 | Airplane mode, use every tab | Local features work; network features say so | |
| C3 | Enter nonsense in every number field (empty, 0, negative, 99999, a letter, a decimal comma) | Refused with a clear sentence, nothing saved | |
| C4 | Delete the thing a screen is showing, from another screen | No crash; the first screen shows the missing view | |
| C5 | Double-tap every primary button | One action, not two | |

## D. Settings that change everything
| # | Steps | Expected | Result |
|---|---|---|---|
| D1 | Switch language mid-session | Every screen in the new language; nothing clipped in the longest one | |
| D2 | Switch units mid-session | Values converted for display, stored values untouched | |
| D3 | Largest system font, dark theme | Readable, nothing overlapping | |
| D4 | Reduce motion on | No travelling animation; states still change | |

## E. Account, backup, deletion
| # | Steps | Expected | Result |
|---|---|---|---|
| E1 | Sign up, back up, wipe the app, sign in, restore | Everything back | |
| E2 | Delete the account | Local and cloud data gone; a new account with the same address does not get a fresh free quota | |

## F. Paid and metered features
| # | Steps | Expected | Result |
|---|---|---|---|
| F1 | Use the free allowance to the end | A clear card with what happens next; the non-paid path still works | |
| F2 | A call fails (provider down) | The use is given back; retry works | |

## G. Update
| # | Steps | Expected | Result |
|---|---|---|---|
| G1 | Install the previous release, add data, install this build over it | Data present, app starts | |
