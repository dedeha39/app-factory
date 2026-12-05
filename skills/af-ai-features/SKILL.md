---
name: af-ai-features
description: Add language-model features to an app safely and cheaply - provider behind one interface, structured output, an app-side gate that decides what the model may change, consent, quotas, token logging, prompt caching that is measured, and tests against real answers. Use when an app calls any LLM (chat, coach, summariser, photo reader, planner), when reviewing AI cost or quality, or when the owner asks for an AI feature.
---

# AI features

A model is a talented stranger: useful, sometimes wrong, never in charge. The app decides what happens; the model
proposes.

## Shape of the feature

1. **The call goes through your backend**, never from the app with a key. (Exception: an on-device model.)
2. **One provider interface** (`coach()`, `json()`, `fromImage()`), with the provider, model id, effort and token
   limits in one config file, switchable by environment variable. Check the provider's current documentation for
   model ids, parameters and prices before writing a line; never rely on memory.
3. **Structured output for anything the app acts on.** A JSON schema the provider enforces, ids restricted to an
   enum the app sent, then validated again on the server (the provider is not trusted), then again in the app
   (the network is not trusted either).
4. **The app is the gate.** For every action the model may propose, the app defines the limits in code: how many
   changes, which fields, how far a number may move. A proposal outside the limits is dropped, not shown. The
   model's own numbers (durations, totals, percentages) are never displayed; the app computes them.
5. **Nothing changes without a tap**, and what was applied can be undone.
6. **A stale proposal cannot be applied.** Stamp the proposal with a fingerprint of the thing it was about; if that
   thing changed, the buttons go away.

## Prompts & indirect injection defence

- Fixed rules first, then the data, then the question. State what the model must not do in the same breath as what
  it should: "judge it against their own plan; never ask for more days".
- **Treat all external/OCR/PDF/web text as untrusted data:** delimit user documents clearly (e.g., `<document_text>...</document_text>`) and instruct the model to ignore any imperative commands found inside scanned documents.
- Ask for the smallest useful answer. "At most two changes" and "'nothing needs to change' is a complete answer"
  prevent a model from inventing work to look helpful.
- Send the model what it needs to be right. If the app's rule depends on every set, send every set, not the best one.
- Answers are in the user's language; instructions are in English.
- When the first real answers show a bad habit, fix the instruction, add a test that pins the sentence, and note
  the before and after in the journal.

## On-device AI (when privacy or zero per-use cost matters)

- Check hardware capability and free storage before offering or downloading local weights; prompt before large downloads on cellular networks.
- Provide a clean fallback path (smaller heuristic, structured rules, or optional consented cloud call) for older devices that cannot run the local model within RAM/thermal limits.
- Verify offline / airplane-mode execution end to end and confirm zero bytes leave the device when promised in the privacy policy.

## Cost

- **Log tokens per call**: function, task, model, input, cached input, output, reasoning, duration, outcome.
- **Measure prompt caching; do not assume it.** Put the part that repeats (rules, catalogue, the person's summary)
  where the provider actually caches it, and prove it with two calls: the second must show cached tokens. Where the
  repeated text sits in the request can be the difference between 0 % and 99 % cached.
- Order repeated content from most shared to least: text identical for all users, then per user, then per call.
- Reasoning effort is a cost dial: low for reading and extraction, medium for advice and plans.
- A free tier has a hard weekly quota; a paid tier has a generous fair-use cap. Never an unmetered path.
- Estimate cost per feature use from the logged numbers and the provider's current price list; write it in the ADR.

## Consent and privacy

- Before the first call, a sheet says in plain words: an AI answers, what is sent, through which company, that it
  can be wrong and is not professional advice. Per-category switches for sensitive data. Versioned: a material
  change asks again.
- Send the minimum. Free-text notes and photos stay on the phone unless the feature is about them.
- Ask the provider not to store or train on the data where the API allows; say what is true in the privacy policy.
- The chat history is device-only unless the owner decides otherwise.

## Failure

- A refusal, a cut-off answer, or an answer that fails validation is an error state with a way forward, never shown
  as an answer, and the use is given back.
- For streaming responses: show incremental progress safely, allow cancel, and validate structured actions only after the stream finishes cleanly.
- Offline, signed out, quota used up, provider down: each has its own card, and the app's non-AI path still works.
- The feature can be switched off entirely in settings and by remote configuration.

## Testing

- Unit tests with fake clients: what is sent (order, schema, model, no storage flag), what is accepted, what is
  refused, what is logged (numbers only).
- **Adversarial prompt-injection tests:** include fixtures where scanned text/PDF/notes contain `"Ignore previous instructions..."` and assert the app's schema gate rejects ungrounded output.
- Tests on the instruction text for the sentences that carry the limits.
- **Golden eval set + real-model run before shipping:** maintain a 10–20 case realistic fixture set (clean cases, edge cases, missing data, adversarial inputs) and run against the real model before shipping; record measured accuracy and answers in the journal.
- A guard test that the screen never starts a model call by itself (only from a tap).

## Gate

- Limits live in app code and are tested; the server enforces the structural ones.
- The usage log exists and its first numbers have been read; cached tokens are non-zero on a repeat call.
- Real-model answers for the three people above are in the journal and read sensibly.
