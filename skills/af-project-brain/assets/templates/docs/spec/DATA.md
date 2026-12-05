# Data map

Every piece of data the product stores or sends. The privacy policy and the store forms are written from this
file; when this file changes, they change.

## On the device
| What | Where (table / file) | Personal? | Synced? | In OS backup? | Deleted by |
|---|---|---|---|---|---|
| <e.g. workouts> | `workout_session`, `set_entry` | yes | yes, if the person backs up | <on / off, decided on DATE> | "Delete all my data" |
| <e.g. photos> | app folder | yes, sensitive | never | <…> | "Delete all my data" |
| <e.g. chat history> | setting `chatHistory` | yes | no (device-only list) | <…> | "Clear history" |

## In the cloud
| What | Path / table | Written by | Readable by | Lifetime | Deleted by |
|---|---|---|---|---|---|
| <rows of the user's data> | `users/{uid}/{table}/{id}` | the app | that user | until deleted | account deletion, "delete backup" |
| <use counters> | `users/{uid}/…` | server only | that user (read) | 15 days (TTL policy: checked live on DATE) | TTL, account deletion |
| <shared quota> | `quota/{one-way code}` | server only | nobody | 15 days (TTL) | TTL |
| <entitlement> | `entitlements/{identifier}` | owner / server | that user (read) | until removed | account deletion |

## Sent to third parties
| To whom | What | When | Basis | Can be switched off |
|---|---|---|---|---|
| <AI provider> | <the parts the person switched on> | when they ask | consent sheet v<N> | yes |
| <analytics> | fixed list of event names, random app id | when statistics are on | consent where asked | yes |
| <crash reports> | stack traces, device model | with statistics | same switch | yes |
| <ads> | <what the ad SDK collects> | when an ad shows | ad consent | per platform |

## Never collected
<A short list the policy can state plainly: e.g. contacts, precise location, advertising id.>
