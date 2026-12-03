# Party

Party's additions to the client. Each feature lives in its own package under
`lib/party/<package>/`, with tests under `test/party/<package>/`. Upstream
files get only the smallest hook needed, so upstream merges stay easy.

Shared foundations:

- `prefs/` — typed device-local settings.
- `settings/` — the Gaming settings page and its registry.

## Add a setting

Declare it once, as a top-level `const`, in your package's own file. The
storage name must start with `party_` and must never change once shipped.

```dart
const PartyBoolSetting kOverlayEnabled = PartyBoolSetting(
  'party_overlay_enabled',
  defaultValue: true,
);
const PartyIntSetting kOverlayOpacity = PartyIntSetting(
  'party_overlay_opacity',
  defaultValue: 80,
  min: 50,
  max: 100,
);
const PartyEnumSetting<OverlayCorner> kOverlayCorner =
    PartyEnumSetting<OverlayCorner>(
      'party_overlay_corner',
      values: OverlayCorner.values,
      defaultValue: OverlayCorner.topRight,
    );
```

Also available: `PartyDoubleSetting` (with `min` and `max`) and
`PartyStringListSetting`. Enums are stored by name, so renaming a value
resets it to the default; adding values is safe.

Read and write through the provider:

```dart
final bool enabled = ref.watch(partySettingProvider(kOverlayEnabled));
ref.read(partySettingProvider(kOverlayEnabled).notifier).set(false);
// Rebuild only when the part you use changes:
ref.watch(partySettingProvider(kMutedGames).select((l) => l.contains(id)));
```

Values are read synchronously (the store loads before the first frame),
written in the background, kept on this device only, and fall back to the
default when missing or unreadable. Numbers are clamped to their range.
Listeners hear a change only when the value really changes. In code that runs
very often, keep `partySettingProvider(kSetting)` in a top-level `final`.

## Add a section to the Gaming page

1. In your package, write a top-level builder that returns the rows, using
   `PartySwitchSetting`, `PartyChoiceSetting` and `PartySliderSetting` from
   `settings/party_setting_rows.dart` (or any upstream settings row).
   Return an empty list to hide the section, for example when the device
   lacks the feature.
2. Declare a `const PartySettingsEntry` next to it: an `id` starting with
   `party-`, a `title`, optional `description`, `searchTerms` (usually the
   row labels), every setting it shows in `settings` (the reset action uses
   this list), and `platforms` if it is desktop-only or Android-only.
3. Add one import and one line to `settings/party_settings_registry.dart`.
   That file merges with the `union` driver, so keep each addition on its
   own line and do not reorder others' lines.

The page appears in settings navigation (after Audio & Video) and in search
as soon as one section is visible on the platform; with none it stays
hidden. Search finds the page by "gaming"-style words, and each section by its
title, description and search terms; picking a section scrolls to it.

## Add a string

Add it to `lib/l10n/fluxer_en.arb` only, with a `party` prefix and an
`@key` description for translators. Write `{productName}` rather than the
brand. Then, from `clients/native`:

```sh
flutter gen-l10n && dart format lib/l10n/generated
```

Commit the generated files. Never edit other locales.

## Add a test

Put tests under `test/party/<package>/` and use `test/helpers`. For settings:

- Store-level behaviour: use a `ProviderContainer` with
  `fluxerDatabaseProvider` overridden by an in-memory database and
  `localSettingsStoreProvider` loaded, as in
  `test/party/prefs/party_setting_test.dart`.
- Page behaviour: call `useExampleGamingSections(entries: [...], platform: ...)`
  from `test/party/settings/support/example_gaming_sections.dart` to put your
  section on the page for one test, then pump `PartyGamingSettingsPage`,
  as in `test/party/settings/party_gaming_settings_page_test.dart`.

Example sections and strings belong in tests only.
