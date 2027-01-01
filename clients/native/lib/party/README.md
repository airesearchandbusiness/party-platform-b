# Party

Party's additions to the client. Each feature lives in its own package under
`lib/party/<package>/`, with tests under `test/party/<package>/`. Upstream
files get only the smallest hook needed, so upstream merges stay easy.

Shared foundations:

- `prefs/` — typed device-local settings.
- `settings/` — the Gaming settings page and its registry.
- `bindings/` — lists of background providers started with the shell or
  the session.
- `attention/` — how much of the player's attention the window has, and
  the pause rules built on it.
- `gateway_live/` — whether the server connection is up: one answer to
  watch and one to ask at the moment of a key press. `gatewayReadyProvider`
  stays true after a drop.
- `win32/` — the few user32 and kernel32 calls Party makes itself.
- `README-theme-contrast.md` — the contrast rules and how they are tested.

Player-facing behaviour of every package is described in
`docs/GAMING.md` at the repository root. Update it when a package changes
what the player sees, a default or a key.

## Add a package

1. Create `lib/party/<package>/` and `test/party/<package>/`. Keep the
   rules that decide something as pure functions on plain inputs, so they
   can be tested as tables; keep providers and widgets thin.
2. Upstream files get one small hook each: an import and a call, marked
   with a `// Party:` comment where it is not obvious. Do not move or
   reformat upstream code around it.
3. Settings: declare them as below, and add a section to the Gaming page
   if the player can change them.
4. A listener with no widget of its own: register it in `bindings/`.
5. Strings: `lib/l10n/fluxer_en.arb` only (see "Add a string").
6. Windows-only code: guard it so that nothing native is opened off
   Windows, and say in a test that it is not. Window calls must never
   activate the window or take focus from a game (`SWP_NOACTIVATE`,
   `SW_SHOWMINNOACTIVE`; never `window_manager`'s `show` or
   `setAlwaysOnTop` on Windows). A pull request that touches
   `clients/native/windows/` or `lib/party/` runs the Windows debug build
   (`.github/workflows/party-windows-pr.yml`); it compiles the native code
   but cannot show how it behaves with a real game.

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

Settings of a Gaming section are also saved and loaded by "Back up and
move" (`settings_backup/`), and `backup_coverage_test.dart` fails until a
new one is dealt with there:

- on/off, number and enum settings are included automatically;
- a list or a custom type needs a policy in `backup_list_policies.dart`, or
  an entry in `kPartyBackupExclusions` (`backup_catalogue.dart`). Exclude
  anything that holds an account, server, channel, message or device id,
  or the state of the moment. What is excluded as `accountData` must also be
  deleted when its account is removed (`accounts/account_data_forget.dart`);
  `account_data_forget_test.dart` fails until it is;
- a setting whose row is hidden on some platform while its section shows
  needs an entry in `kPartyBackupWindowsOnlyNames` or
  `kPartyBackupDesktopOnlyNames`;
- every setting that is included needs a label, with a name for each enum
  value, in `backup_labels.dart`;
- one with an effect outside Party's window (friends see it, keys work in
  other apps, voice is joined, messages are sent) belongs in
  `kPartyBackupReview`.

## Add a section to the Gaming page

1. In your package, write a top-level builder that returns the rows, using
   `PartySwitchSetting`, `PartyChoiceSetting` and `PartySliderSetting` from
   `settings/party_setting_rows.dart` (or any upstream settings row).
2. Declare a `const PartySettingsEntry` next to it: an `id` starting with
   `party-`, a `title`, optional `description`, `searchTerms` (usually the
   row labels), and `settings`, which is required and must list every Party
   setting the rows show (pass `[]` if none). The reset action resets
   exactly this list, and in debug builds each Party row throws if its
   setting is missing from it.
3. If the section is desktop-only or Android-only, set `platforms`. If it
   depends on something this device may lack (an overlay, process
   detection), set `isAvailable` to a top-level `bool Function()` that
   answers synchronously without a `BuildContext`. Navigation, search and
   the page all use the same rule, so a hidden section never leaves a
   "Gaming" entry or a search hit that leads nowhere. Returning no rows from
   the builder only drops the section from the page for that build; if no
   section has rows the page says so in one line rather than showing a
   blank pane.
4. Add one import and one line to `settings/party_settings_registry.dart`.
   That file merges with the `union` driver, so keep each addition on its
   own line and do not reorder others' lines. After a union merge, run
   `dart format` and `dart fix --apply` on the file to re-sort the imports.

The page appears in settings navigation (after "Audio & video") and in search
as soon as one section is available on the device; with none it stays
hidden. Search finds the page by "gaming"-style words, and each available
section by its title, description and search terms; picking a section
scrolls to it.

"Reset to defaults" at the bottom of the page resets the `settings` of every
registered section, on every platform, including sections hidden or empty
on this device, and is enabled whenever any of them differs from its
default.

## Background bindings

A package that needs a provider running in the background, such as a
listener with no widget of its own, registers it in one of two lists in
`bindings/`. Add one import and one list line; both files merge with the
`union` driver, so keep each addition on its own line and do not reorder
others' lines.

- `party_shell_bindings.dart` (`partyShellBindings`): subscribed with
  `listenManual`, in list order, when the signed-in shell's route listeners
  mount, next to upstream's own. The provider stays alive and active while
  the shell is mounted, so `Provider.autoDispose` is fine, and needed when the
  binding has something to undo: on the login and reconnecting pages the
  shell is gone, and a provider that is not auto-disposed is then not
  disposed: it is no longer kept up to date, and its timers still run. It keeps running
  while Party is hidden: never keep a background provider alive with a
  `ref.watch` in a widget instead, because the hidden-window saver turns
  `TickerMode` off and that pauses every watch below it.
  `test/party/background/hidden_shell_bindings_test.dart` checks this. A
  change in the value rebuilds nothing; `void` is still the best value.
- `party_startup_bindings.dart` (`partyStartupBindings`): read, in list
  order, with upstream's session bindings each time a signed-in session
  starts. A read does not keep a provider alive: use a plain `Provider` or
  `NotifierProvider` (not `autoDispose`), and reset per-account state
  yourself if it must not survive an account switch.

A binding's build must not throw. Nothing between it and the app catches
the error: a throwing startup binding fails the whole signed-in startup, and
a throwing shell binding breaks the shell's build, so a bug in an optional
listener could lock players out of voice. Wrap the risky work in
`try { ... } on Object catch (e, st) { ... }`, log it with `talker` (`package:fluxer_app/core/talker.dart`), and
carry on without the feature.

`test/party/bindings/party_bindings_test.dart` fails if a startup entry is
`autoDispose` or is not a provider itself (register `myProvider`, not
`myProvider.notifier` or `myProvider.select(...)`).

Keep the work done on build small; the game needs the CPU more than Party
does. To test a binding, add your provider to the list for one test with
`addTearDown` removing it, as in `test/party/bindings/party_bindings_test.dart`.

## Window attention

`attention/window_attention_provider.dart` answers "can the player see
Party now?" with `windowAttentionProvider`, a `WindowAttention`:

- `hidden`: minimised, in the tray, or the app is in the background;
- `visibleUnfocused`: on screen (often a second monitor) while another
  window, such as a game, has keyboard focus. Read hold also uses where
  a detected full-screen game is (`OsQuietState.gameBesideParty`),
  holding only when the game's monitor overlaps Party's window or that is
  unknown. The video saver (`stream_saver/`) pauses call video only when
  the game's monitor holds the whole window
  (`OsQuietState.gameCoversParty`), never on a partial or unknown cover;
- `focused`: the player is looking at Party.

A drop waits `kWindowAttentionPauseHold` (300 ms) and is cancelled if
attention comes back first, so a quick Alt-Tab changes nothing; a rise
applies at once. On Android and iOS, and on a desktop whose window could
not be tracked, it never reports `visibleUnfocused`, because pausing on a
guess could freeze content for good. Use it instead of reading the
lifecycle or the window focus yourself.

Built on it:

- `contentAnimationActiveProvider`: the "Pause GIFs and animated images"
  setting applied to the attention. `WindowAttentionBinding` (mounted once
  in `app.dart`) publishes it as `WindowAttentionScope`; wrap only the
  animated image itself in `PauseWhenUnfocused`.
- `AmbientAnimationLifecycle`: a mixin for repeating ambient loops
  (spinners, pulses, shimmers). Call `syncAmbientAnimation` where the
  widget used `controller.syncWithVisibility(...)`. Never use it for voice
  speaking indicators, which must keep running.
- `background/hidden_budget_provider.dart`: `partyHiddenBudgetProvider`
  says what Party may spend while `hidden` (tickers, stats polling,
  received video, wakelock, one memory trim). `PartyHiddenTickerMode`
  turns `TickerMode` off while hidden. That pauses `ref.watch` below it,
  which is why shell bindings are subscribed with `listenManual` (see
  above).
- `background/hidden_shell_start.dart`: brings the signed-in shell up when
  Party starts hidden with the computer, where Flutter draws no frames.
- `background/hidden_window.dart`: whether the window is out of view. Work
  that waits for the next frame must run at once then.
- `background/tray_connection.dart`: where Party stays connected while
  hidden (Windows).

## A line that comes by itself

Party shows one toast at a time and a new one replaces the one on screen.
A toast that is not the answer to something the player just did (a reminder,
"what waited", a squad alert) must not do that: many of them want the moment
after a match. Wait with `PartyNoticeSlot` (`attention/notice_slot.dart`),
which also lists who goes first.

## Add a string

Add it to `lib/l10n/fluxer_en.arb` only, with a `party` prefix and an
`@key` description for translators. Write `{productName}` rather than the
brand. Then, from `clients/native`:

```sh
flutter gen-l10n && dart format lib/l10n/generated
```

Commit the generated files. Do not add translations to other locales. If you
reword an upstream string, delete its key from every other locale file and
add it to `_rewordedKeys` in
`test/party/identity/party_upstream_identity_scan_test.dart`
(`docs/decisions/0001-english-fallback-for-reworded-strings.md`).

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
