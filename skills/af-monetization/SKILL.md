---
name: af-monetization
description: Decide and build how an app earns - free, ads, one-time purchase or subscription; what the paywall protects; store billing, entitlements checked on the server, restore, trials, refunds; ads that do not wreck the product; unit economics. Use when choosing a business model or price, building a paywall, adding in-app purchases, subscriptions or ads, writing what a paid plan promises, or when the owner asks how the app will make money or whether a free tier is safe.
---

# Monetization

Money is a product decision with engineering consequences. Decide it in the spec, before the architecture: a
subscription needs accounts and a server; a one-time unlock may need neither.

## Choosing the model

| Model | Fits when | Costs you |
|---|---|---|
| **Free, no ads** | A portfolio piece, a tool for yourself, or a wedge for something else | Nothing to build; nothing earned |
| **One-time unlock** | A utility used occasionally; people who dislike subscriptions; no running cost per user | Simple; revenue stops when installs stop |
| **One-time + AI credit pack** | A local-first utility with occasional metered AI calls (anti-subscription-fatigue sweet spot) | Needs server/credit ledger only for the metered calls; core stays offline |
| **Subscription** | Ongoing value or ongoing cost (daily AI calls, cloud sync, live content) | Accounts or a billing library, entitlement checks, churn |
| **Ads** | Large free audience, short sessions, low willingness to pay | An SDK that collects data, consent flows, an uglier product, tiny revenue per user |
| **Ads to earn uses** | A metered feature with a real cost per use | Server-side verification of every reward |

Rules of thumb, to be re-checked against current data before a decision: people pay for what saves money, saves
time at work, or protects something they care about; subscription fatigue is real — for utilities without daily server cost, a fair one-time unlock converts better and avoids 1-star billing backlash; when store fees hurt margin, check current regional web-checkout / external-link rules (e.g. EU/US updates) before choosing billing paths. A paywall shown early converts far more people than a
freemium wall found late, with similar retention; most paid conversions happen in the first days; annual plans
keep people longer and cancellations rarely come back. A price can be raised for new users later; start with a
guess and a plan to test it.

**Recommend one model with one price**, and say what would make you change it.

## What the paywall may say

Every word is a promise the code must keep.

- List only what exists today. A feature planned for next month is not on the paywall.
- "Unlimited" is a strong word. If the server has a fair-use cap, either do not say unlimited or make that an
  owner decision, recorded, with the cap generous enough that a real person never meets it.
- Show the price, the period, that it renews, and how to cancel, before the purchase button. The stores require it
  and so do several countries' laws.
- No fake urgency, no pre-ticked upsells, no closing button that is hard to find.
- A test compares the paywall's list with the list of features the code actually grants.

## Building it

- **Use the stores' own billing** for digital goods, through a maintained billing library or service. Rolling your
  own receipt handling is a long road of edge cases. Key third-party billing SDKs (e.g. RevenueCat) by opaque auth
  UID, never e-mail, and reject `test_*` keys in release builds cleanly.
- **The entitlement lives on the server** (or in the billing service) and the app asks for it. The app caches the
  answer so a paying user is never locked out offline; the cache has an expiry.
- **Server-side features check the entitlement on the server**, every call. Hiding a button is not access control.
- **Restore purchases** is a visible button; a reinstall or a new phone must get the plan back.
- Handle every state: trial, active, in grace period after a failed payment, paused, cancelled but still paid until
  a date, expired, refunded. Each has a sentence the user sees.
- **Platform billing edges:** iOS-only native manage-subscription sheets reject on Android — route Android directly
  to the Play Store subscription URL with `sku` and `package`. For paused subscriptions, read the resume date
  (`auto_resume_date`) rather than reporting "no purchase found".
- Billing failures are a large share of cancellations on some stores: use the store's grace period and tell the
  user plainly, once, that the payment failed.
- A free trial says when it ends and what it will cost, and the reminder before it converts is on by default.
- Until store billing exists, a paid plan can be granted by hand (a server-side record keyed by the account's
  identifier, written only by the owner). Protect manual/console-granted entitlements (`manualUntil`) so a subsequent
  store purchase + refund never truncates an existing manual grant, rate-limit per-user entitlement sync (`proSync`
  cooldown, bypassed only on an explicit manual Restore), and remove the record when the account is deleted.

## Free tiers that cannot be drained

Anything free that costs you money has a quota counted on the server, keyed by something that survives account
deletion (see `af-security-privacy`). A reward from a watched ad is granted only after the ad network's signed
server callback, once per transaction id. Caps are configuration.

## Ads, if there are ads

- Place them where a pause is natural (a rest timer, a results screen), never between a person and the thing they
  are doing, never near buttons where a mis-tap is likely.
- Frequency caps, set on purpose. No ad on the first session.
- Test units in every build that is not the store release; never tap your own live ads.
- Consent before personalised ads where the law asks; a privacy-choices entry in settings.
- `app-ads.txt` on the developer website, and the ad SDK's data in the privacy policy and the store forms.
- Measure what ads earn per user against what they cost in retention. Paying users see none.

## Unit economics

Write this table in the spec and keep it current from the usage log:

```
cost per active free user per month   = (uses × cost per use) + storage + share of fixed costs
revenue per active free user per month = ad revenue, if any
cost per paying user per month         = their uses × cost per use + store fee (15–30 % of price)
price − store fee − cost               = margin per paying user
break-even conversion                  = free-user cost ÷ paying-user margin
```

If the free tier's cost can exceed what paying users cover at a realistic conversion rate, lower the quota before
launch, not after the bill.

## Gate

- The model, the price and the free tier are in the spec, approved by the owner, with the unit-economics table.
- Entitlements are enforced on the server and tested: free, paid, expired, refunded, restored on a new device.
- The paywall says only what a test confirms the code grants.
- Purchases were made with a store test account on a real build; restore was seen working.
