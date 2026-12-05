# Operations

What looks after the product once it is live. Each pass is one line in the journal: date, what was looked at,
anything unusual.

## Weekly (daily for two weeks after a release)

- [ ] Crash-free rate; top three crashes
- [ ] Error rate and duration of each backend function; new error kinds
- [ ] Usage log: calls per day, cost per call, cache-hit rate
- [ ] Store reviews and support mail answered

## Monthly

- [ ] Cloud bill against the estimate, by service
- [ ] Temporary records really expire (spot check)
- [ ] Package audit; framework, SDK and store-policy announcements
- [ ] Restore drill: back up, wipe a test device, restore
- [ ] Keys to rotate; access to remove

## Alerts

| Alert | Threshold | Goes to | Last tested |
|---|---|---|---|
| Cloud budget | <amount> / month | <where the owner looks> | |
| Function error rate | > <n> % over 15 min | | |
| Crash-free sessions | < <n> % | | |

## Switches

| What it turns off | Where | Tried on |
|---|---|---|
| <AI features> | <environment variable / remote configuration key> | |

## Environments

| Name | Backend project | Which builds use it |
|---|---|---|
| Local | emulators | development |
| Test | <project id> | tester builds |
| Production | <project id> | the store build |

## If something breaks

1. Stop the harm (switch off, halt the rollout, roll back). 2. Tell the owner what users see. 3. Find the cause
with evidence. 4. Fix with a test. 5. Write the bug file, including which check now catches it.

## Deadlines from outside

| What | Announced | Due | Status |
|---|---|---|---|
| <store target-version requirement, policy change, model retirement> | | | |
