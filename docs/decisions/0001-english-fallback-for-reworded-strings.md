# 1. English fallback for reworded strings

- Status: accepted
- Date: 2026-12-10
- Decided by: the repository owner

## Context

Party rewords some of the client's English text, which lives in `clients/native/lib/l10n/fluxer_en.arb`. Most rewordings remove upstream Fluxer's name, links and services: for example terms and privacy links, the crash-report tracker, "What's new", and "Unlock Party" in place of "Unlock Fluxer". Others pass the server's product name through a `{productName}` placeholder.

The client also ships 36 translated locales and two English variants, `fluxer_en_US.arb` and `fluxer_en_GB.arb`. These still carry the upstream wording for the reworded keys. So a German or Spanish player, and an English player on a US or UK device, is still sent to fluxer.com or told that reports go to Fluxer. The fifth audit confirmed this (findings opt5-3 and opt5-4).

There were two ways to fix the translated locales:

1. Remove each locale's translation of the reworded keys. Flutter's localisation then falls back to the English text until someone translates it again.
2. Machine-translate the new English text into every locale.

## Decision

Option 1: English fallback.

When Party rewords a message in `fluxer_en.arb`:

- Remove that key from every other locale file, the English variants included, unless the locale already has a translation of the new meaning that a person has checked.
- Do not add machine translations. A translation is added only when a person who reads the language has checked it.
- Keep the translator description (`@key`) in `fluxer_en.arb` up to date, so a future translator knows what changed and why.

## Consequences

- Players see correct, Party-specific text in every language. In the affected places it is English until it is translated.
- Nobody is sent to Fluxer's sites or services by a stale translation.
- A test in `clients/native/test/party/identity/` fails if any locale file still has a stale value for a reworded key. Rewording another key means adding it to that test's list and removing its stale translations.
- Translators can restore a language by translating the English text and adding the key back to that locale file.
- If machine translation is wanted later, it needs a new decision record that says how its output is reviewed.
