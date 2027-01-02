# Party for gamers

This guide covers what Party's client adds for people who play games while
they talk. It is grouped by the situation you are in. Each feature lists
what it does, when it starts, where its setting is, its default, any keys,
and the platforms it works on. These features first ship in v0.1.4-alpha.1;
its [release notes](RELEASE-v0.1.4-alpha.1.md) say what else changed.

Most settings are on one page: **Settings > Gaming**. It comes after
**Audio & video** in the settings list, and settings search finds it under
words such as "game" or "gaming". A section that does nothing on your
device is not shown. **Reset to defaults** at the bottom puts every Gaming
setting back to its default on this device. Other Party settings stay as
they are.

All Gaming settings are stored on this device only. They do not follow your
account to another computer or phone. You can move them with a file: see
[Moving to a new PC](#moving-to-a-new-pc).

Some lists belong to the account you are signed in to: squad alerts,
session reminders, the last and recent voice channels, the channel picked
for quick messages and the lists of **Teams and random picks**. Signing out
of the account you are using keeps them on this device, so they are back
when you sign in again. Signing out of another account in the account list
removes that account from this device and deletes its lists, and on an
Android phone its message notifications. Recent squad,
message reminders and your recent searches are deleted both times.

Platforms used below:

- **Windows**: the Windows desktop app.
- **Desktop**: the Windows, macOS and Linux apps.
- **All**: desktop and Android.

Key names are written for Windows and Linux. On macOS, Ctrl in a default key
is Cmd. You can change or remove every key in **Settings > Shortcuts**.

## Getting in for the first time

### Joining your friends' community

When you sign in and are not in any community yet, the home view shows
"Join your friends' community" above the friends list, which stays
usable below it, so a friend request still shows. On a phone it sits at
the top of the conversation list. It has a field for the invite link,
**Join**, **Add a friend**, **Create a community** (only on
servers that let you create one) and **Not now**. The example under the
title uses this server's real invite address. The panel appears only once
Party is connected and your community list has loaded, so it does not
flash at startup, and it stays away while a community is unavailable
during an outage. It goes away by itself once you are in a community.

The field and the **Join community** dialog read these forms:

- `https://<server>/invite/CODE`, with or without `www.`, a port, a
  trailing slash, or anything after `?` or `#`;
- `party://invite/CODE` (and `fluxer://invite/CODE`);
- the bare code;
- a link pasted with the text around it, in `<...>`, `(...)` or quotes, or
  followed by a full stop or other punctuation.

If the text cannot be read as an invite, **Join** stays off and pressing
Enter says the invite is invalid.

An invite for a different server is not sent to this one. The field says
"This invite is for another server" and names both servers, and **Join**
stays off. A sign-up link (one with `registration_url`) is named as a
sign-up link, not an invite.

At sign-in, you can paste a friend's invite link into the server address
field, or open an invite link before you have signed in. Party keeps the
invite through a mistyped password, two-step sign-in and signing in with
the browser. Once you are in, it opens the invite for that account, with
**Join community**, or **Go to community** if you are already a member. If
the invite has expired, it says so. Creating an account from a community
invite joins you right away, and Party opens the community itself. If the
invite is for a group or did not let you in, Party opens the invite instead,
even on a server where every new account joins one community. An invite
pasted for one server is dropped if you sign in to another. If the server
approves new accounts first, the invite goes with your registration.

**Not now** hides the panel until you sign out. Joining stays available
from **+** in the community list.

Platforms: All. Setting: none. Keys: none.

## In a match, with Party behind the game

### Pre-match check

One screen answers "will my friends hear me, and will I hear them?" before
you queue up. Open it from **Settings > Gaming > Pre-match check > Run the
check**. In a call on a computer it is also in the call bar, under **More
options > Pre-match check**.

Each row says **OK**, **Needs attention** or **Can't tell**, gives the
reason in one line, and has a button where Party can fix it or knows the
page that does. "Can't tell" is never counted as OK. The rows are:

- **Microphone**: whether the chosen microphone is connected and Party may
  use it.
- **Microphone level**: whether Party hears you. Outside a call you press
  play and speak for a few seconds. In a call the row turns OK when the
  call shows you speaking.
- **Sound**: plays a short sound and asks whether you heard it. After you
  turned something up, press **Check again** to play it once more.
- **Voice activity or push-to-talk**: whether push-to-talk has a key, and
  whether that key works while a game has the keyboard.
- **Mute and deafen**: whether you are muted or deafened, by yourself or
  by the server.
- **Connection**: the voice connection in a call, otherwise whether Party
  is connected.
- **Game mode** (computers only) and **Notifications**: these are about
  alerts, not voice, so they are counted apart from the rest.

The microphone opens only when you press play. The test stops after 20
seconds at the latest, and at once when you close the check, hide or
minimise the window, start to join a call, switch account or choose another
device. In a call Party never opens a second microphone for this. Nothing
is recorded or saved, and the check never runs by itself.

What it can't tell you:

- On Windows, whether the microphone and notification switches in Windows
  Settings are on. Run the microphone test to be sure about the first.
- Whether an output device you picked by name works: the test sound plays
  on the system's default device.
- Whether a game running as administrator keeps your push-to-talk key from
  Party. That is noticed only once you are in voice.

### Game mode

Game mode keeps Party quiet while you play. Calls, DMs, mentions of you by
name and your voice channel's chat still alert you. Other messages wait in
your unread badges. Friends do not see that Game mode is on.

- Your voice channel's chat keeps its sound and speech, but shows no
  notification over the game. A message there that names you always sounds
  too, and can also show a notification.
- Role and @everyone mentions count as ordinary messages and wait.
- A message with one of your [highlight words](#highlight-words) counts
  as a mention of you and gets through.
- If one conversation sends many DMs or mentions of you, only the first
  alerts. Further ones from the same DM or channel stay quiet for 2 minutes.
  A third message in that time, or a mention after plain DMs, alerts once
  more. The 2 minutes start again when you open or write in that
  conversation, and each time Game mode turns on. In your voice channel's
  chat only the notification is held for those 2 minutes, not the sound.
- Messages in the channel you are looking at are not changed.
- Game mode never holds back a call.
- A [squad alert](#tell-me-when-my-squad-is-on) waits for the end of the
  match, unless you turn on **Also during Game mode**.
- To hold one busy chat only, or a DM, see
  [Quiet one chat while you play](#quiet-one-chat-while-you-play).
- Game mode changes Party's own alerts: desktop notifications, message
  sounds and text-to-speech. It does not change push notifications sent to
  a phone.

Where: **Settings > Gaming > Game mode**.

| Setting | Default | Platforms |
|---|---|---|
| Game mode | Off | Desktop |
| What still reaches you: "Calls, DMs and mentions" or "Calls only" | Calls, DMs and mentions | Desktop |
| Turn on while I'm in voice | Off | Desktop |
| Turn on when a full-screen game is running | On | Windows |
| Streamer mode: still alert me for DMs and mentions | On | Desktop |

"Calls only" also holds DMs and mentions of you. Your voice channel's chat
still keeps its sound and speech, also for a message that names you.

Key: **Toggle Game mode** has no default key. Bind one in
**Settings > Shortcuts**.

How it shows: on desktop, a controller icon in the user area (bottom left)
says Game mode is on and why: by you, because you are in voice, or because
a full-screen game is running. The tooltip gives the reason. Click it to
turn Game mode off. The tray menu has the same switch.

Turning it off while a game or voice keeps it on pauses it. It stays off
until that game stops being full screen, or until you leave voice or move
to another voice channel. While a full-screen game is paused, the icon
shows "Game mode · paused until the game closes", and clicking it turns
Game mode back on. A pause while you are in voice shows no icon; turn Game
mode on again in Settings, the tray menu or with your key.

### Quiet one chat while you play

One busy channel, community or DM can go quiet on this computer until you
stop playing, while everything else still alerts you. Right-click it and
choose **Quiet on this device**, then **Until I stop playing**, **For 1
hour** or **For 3 hours**. The entry is next to **Mute**, also in the bell
at the top of a channel and for the DMs in the left rail. You can do it
before you start the game: it is quiet at once and waits for the game.

While a chat is quiet:

- its messages show no notification, play no sound and are not read aloud
  on this computer. Unread badges count as usual, and calls still ring;
- a [squad alert](#tell-me-when-my-squad-is-on) for a quiet channel, or a
  channel in a quiet community, waits until the quiet ends.
  [Hear who joined or left](#hear-who-joined-or-left) goes on in the call you
  are in;
- mentions of you by name and your [highlight words](#highlight-words)
  still alert you in a channel, community or group DM. A quiet DM stays
  quiet. Game mode's own rules still apply to what gets through;
- a quiet channel includes its threads, and a quiet community includes all
  of its channels;
- a line above your name says what is quiet, for example "#general is quiet
  until you stop playing". Until Party has seen your game it says "waiting
  for your game" instead. Click it for the list, with the reason, how much
  was held so far and **Alert me again** for each. The chat's own menu has
  **Alert me again** too. In streamer mode the line shows no names;
- if you quieted a channel and its whole community, **Alert me again** on
  the channel is not enough: it stays quiet while its community is, and both
  the menu and the list say so.

When it ends by itself:

- **Until I stop playing** ends about 90 seconds after your game closed, so
  a game that restarts itself keeps it. Meanwhile the line above your name,
  the list and the menu say that it alerts again in about a minute. Alt-Tab
  does not end it, and with two games open both must close;
- if no full-screen game is seen within 30 minutes, it ends and says so;
- it never lasts longer than 6 hours, and says so if it ends for that;
- if anything arrived meanwhile, the next time you look at Party one line
  says so, for example "While #general was quiet: 14 messages, 1 mention",
  with **Show message** for the first of them. It makes no sound and goes
  away after 10 seconds. It waits for other lines, such as
  [what waited](#what-waited), instead of replacing them.

| Setting | Default | Platforms |
|---|---|---|
| Let mentions of me through | On | Windows, macOS, Linux |

Where: **Settings > Gaming > Quiet on this device**. The same section lists
what is quiet now. Up to 25 chats can be quiet at once.

How it differs: **Mute** follows your account to every device, greys the
channel out and stays until you undo it or its time is over. Quiet is for
this computer and this session only, and nobody else sees it. Game mode
holds everything but calls, DMs and mentions; quiet holds one chat, also
while Game mode is off, and can hold a DM.

Platforms: **Until I stop playing** is Windows only, because other systems
cannot report a full-screen game. macOS and Linux offer the two lengths of
time. Phones do not have it.

Limits:

- The game must be full screen, exclusive or borderless. For a game in a
  window, choose a length of time.
- Party sees the game close, not the match end.
- Another full-screen app can count as a game. Common browsers and media
  players do not.
- A game that Windows does not let Party identify counts as closed 5
  minutes after it was last in front, so a longer Alt-Tab out of it ends
  the quiet early.
- The first message of a brand-new thread in a quiet channel may still
  alert.
- It ends when Party quits or you switch accounts.
- Notifications on your phone are not changed.
- Notifications already on screen when you start it stay, and speech
  already waiting is still read.
- In a short window, the line is behind the **Expand** button of the
  compact voice panel.

### Full-screen game detection

With **Turn on when a full-screen game is running** on, Party asks Windows
every 5 seconds, while Party is not focused, whether a full-screen game is
in front. Two readings in a row are needed to turn Game mode on or off, so
an Alt-Tab or a loading screen changes nothing. Exclusive full-screen and
borderless full-screen games both count. A maximised ordinary window, such
as a browser, does not.

Party also checks whether the game's monitor is the one Party's window is
on. Game mode turns on either way: a game on another monitor is still a
game being played. Unread messages (see
[Messages stay unread](#messages-stay-unread)) and call video (see
[Video under a full-screen game](#video-under-a-full-screen-game)) use it.

The same setting also follows Windows quiet hours (Focus Assist, Do not
disturb) and presentation mode: while Windows asks for quiet, ordinary
message sounds stay silent.

Platforms: Windows only. Other systems cannot report a full-screen game,
so the switch is not shown there.

### Voice keys while the game has focus

Your mute, deafen and push-to-talk keys can work while a game has focus.
Party only listens for the keys you bind. Other apps still receive those
keys too.

- The default **Mute** key is **Ctrl+Shift+M** and the default **Deafen**
  key is **Ctrl+Shift+D**. Browsers and meeting apps use the same keys, so
  on Windows Party asks before it uses them in games. The question appears
  when you join voice while Party is focused: "Use Ctrl+Shift+M and
  Ctrl+Shift+D to mute and deafen while a game is focused?". Choose
  **Use in games** to agree. Closing the question is an answer and it is
  not asked again. If it disappears unanswered, Party asks once more on a
  later join, so at most two times in all. If Party lost focus while the
  question was up, that time does not count, and Party asks again in the
  same call when it is next focused.
- **Push to talk**, **Push to mute**, **Rejoin last voice channel** and
  **Ready check** have no default key. A key you bind yourself to one of them works in games
  without another step: its **Global keybind** option is on from the
  start. On Windows, **System-wide voice keys** must also be on, which is
  the default.
- On Windows, **Settings > Shortcuts** shows next to each bind whether it
  works in games: "Works in games", "Only while Party is focused", or a
  button "Ask to use in games". Other systems do not show these labels.
- On Windows, voice keys on the mouse work in games only after you turn
  on **Mouse buttons in games** (off by default). Then **Push to talk**,
  **Push to mute**, **Push to talk (priority)**, **Voice activity
  priority**, **Mute**, **Deafen** and **Rejoin last voice channel** bound
  to the middle button, Mouse 4 (back) or Mouse 5 (forward) work while a
  game has focus. The game still gets every click: Party only listens.
  Left and right buttons can never be bound. Other actions on a mouse
  button, such as the voice activity toggle, still work only while Party
  is focused, so a stray click in a game cannot open your microphone.
  **Ready check** is one of those: it never works from a mouse button in a
  game. With
  the switch off, a mouse bind works only while Party is focused, as
  before. If Party cannot read the mouse buttons, the Gaming page says
  "Party couldn't read mouse buttons in games. Mouse voice keys work only
  while Party is focused.", those binds keep working while Party is
  focused, and your keyboard keys are not affected. Party does not keep
  retrying in the background: it tries again when you change which mouse
  buttons are bound, turn the switch off and on, or restart the voice
  keys. A new mouse bind counts as working in games only once Windows has
  confirmed it; until then it works while Party is focused.
- If Windows refuses the listener, the Gaming page says so, and your keys
  work only while Party is focused.
- Windows does not pass keys from a game running as administrator to a
  program that is not. While you are in voice and the game has focus, Party
  notices this within 5 seconds and tells you once per game, in a silent
  Windows notification that does not take focus: "Voice keys cannot reach
  Party while game.exe runs as administrator." To fix it, start the game
  without administrator rights, or run Party as administrator too. The first
  is better: while Party runs as administrator, Windows does not let you
  drag files into it from File Explorer, and links you open from Party start
  a browser that also runs as administrator. Invite and sign-in links, the
  tray icon and the taskbar status icon keep working. The
  same applies to mouse buttons: a game running as administrator also
  hides them from Party.
  Clicking the notification opens the Gaming page. Windows may hold the
  notification in the notification centre while a full-screen game runs
  (Do Not Disturb or Focus Assist), so the next time you switch to Party
  while that game still runs, the notice also shows once inside Party's
  window, with a button to the Gaming page. With Party's notifications off,
  or streamer mode's "Disable notifications" on, only that in-app notice
  is used; it shows at once if Party's window is on screen. While the game
  keeps the keys from Party, the same line shows on the Gaming page, which
  is the lasting record. Party only checks while you are in voice, a
  system-wide key is set and Party is not focused.

Where: **Settings > Gaming > Voice keys in games**.

| Setting | Default | Platforms |
|---|---|---|
| System-wide voice keys | On | Windows |
| Use the default mute and deafen keys in games | Off until you agree | Windows |
| Mouse buttons in games | Off | Windows |

On macOS, the existing **Global keybind** option works as it did before
Party's changes. Linux has no system-wide keys.

### Quick messages

Keep short messages ready, such as "brb" or "on my way", and use them with
a click or a key. With no messages saved, nothing in Party changes.

- **In the message box.** Once you have a message, a lightning button shows
  next to the message box. It opens your list; picking one puts it at your
  cursor, for you to change or send. With **Send it at once** it goes
  straight to the chat you have open instead, and your draft stays. While
  you edit a message, a pick always goes into the edit.
- **On keys, also in a game.** Up to five messages can have a key. A key
  sends only to the place you chose: the chat of the call you are in, or
  one channel you picked, shown with its community. **Until you choose
  one, the keys do nothing** but say so, and the settings warn you as soon
  as a key is set up without a place to send to.
- **You hear what happened.** One short sound means sent, another means
  not sent. Not sent can also mean Party is still trying (a send that has
  not finished after 15 seconds, or one that waits for the connection).
  With Party's window on screen, a line says why.
- **One press, one message.** Party waits at least 3 seconds between two
  messages from keys and sends at most five a minute. A press that comes
  too soon is dropped, not kept. A press while you are offline is dropped
  too: a callout that arrives a minute late is worse than none. Party
  cannot tell on a Mac where it has been hidden for 45 seconds outside
  voice (see [Party hidden in the tray](#party-hidden-in-the-tray)). A
  press then is sent at once if the internet works; if not, it counts as a
  message that failed or waits for the connection.
- **A failed message waits where it was going.** If a key's message fails
  in a channel you do not have open, you find it there with **Retry** the
  next time you open that channel.
- **No mass pings.** @everyone, @here and role pings are taken out of
  everything sent by a key or straight from the list; the words stay, the
  ping does not. Text you put in the message box keeps them, and Party
  asks as it always does before you ping a crowd. Pinging one person
  works.
- **Which keys.** F1 to F24, or any key together with Ctrl, Alt or Cmd. A
  plain letter or number, a modifier alone, a mouse button and a gamepad
  button cannot send a message, so you never send one by typing or
  playing. The modifiers must match exactly: Alt+F4 does not send the
  message on F4. A key you have just recorded sends nothing for the first
  2 seconds.
- **AltGr and Option.** On many keyboards AltGr types characters such as
  @, € and ę. Windows treats AltGr as Ctrl+Alt, so Party checks: a press
  that types a character with AltGr sends nothing, in Party or in another
  app, and a key you record with AltGr is turned down. Ctrl and the left
  Alt key work, except while you type in Party on a keyboard where they
  type a character too. On a Mac, Option with a letter, number or symbol
  types a character, so add Ctrl or Cmd to it. The same goes for a
  **Ready check** key. In **Settings > Shortcuts**, choose the action before
  you record its key, so that Party can check the key.

Where: **Settings > Gaming > Quick messages**. You can also open the list
itself with a key: bind **Open quick messages** in **Settings >
Shortcuts**.

| Setting | Default | Platforms |
|---|---|---|
| Your messages (up to 20, 200 characters each) | None | All |
| Picking a message | Put it in the message box | All |
| Keys send to | Nowhere | Windows, macOS, Linux |
| Keys (five) | None | Windows, macOS, Linux |

- Keys work while a game has focus on Windows and macOS only. On Windows
  that needs **System-wide voice keys** (see above), and a game that runs
  as administrator hides them from Party just like voice keys. On Linux
  they work only while Party is focused.
- Your messages and the channel you picked stay on this device, and each
  account has its own picked channel. To take the messages to another PC, see
  [Moving to a new PC](#moving-to-a-new-pc). The keys themselves are ordinary
  shortcuts, so they follow the sync choice in Settings > Shortcuts.
- **Reset** in this section empties the list and puts the two choices back.
  It does not remove your keys or the picked channel; clear those in their
  own rows.
- Where the message box is very narrow (a 320 pixel wide phone or window,
  or large text on a phone), the button shows only while the box is empty
  and makes way when you type, so you can still read your text. At 360
  pixels and normal text size it always shows.
- A quick message cannot be a slash command.

### Finding your keys and spotting clashes

- **Cheat sheet.** Press **Ctrl+/** while Party is focused and no dialog
  is open (the key does nothing while Settings is open) to see every
  shortcut (**Ctrl+.** on keyboard layouts without a **/** key; **Cmd**
  instead of Ctrl on a Mac). It now also lists the voice keys you bound
  yourself, such as **Push to talk**, **Push to mute**, **Disconnect**,
  **Rejoin last voice channel**, **Ready check** and **Video**, with your
  keys. Actions you
  have not bound stay off the list.
- **Settings > Shortcuts** names that key at the top and has a **Show all
  shortcuts** button that opens the same cheat sheet from inside Settings. The line is hidden
  when nothing opens the cheat sheet (you removed its key, or turned off
  the built-in shortcuts) and on touch screens.
- **Call screen.** The tooltips of the mute, deafen, video, screen share and
  disconnect buttons show the key, for example "Mute (Ctrl+Shift+M)".
  Video and disconnect have no default key, so they show a key only once
  you bind one. A built-in key that one of your own binds took over (a
  custom Mute on Ctrl+Shift+S, say) is not shown on the button it no
  longer runs. The **Hide keyboard hints in tooltips** setting removes the
  keys from these tooltips too. Screen readers still hear the plain name.
- **Setting a key without a mouse.** In Settings, move to a key field with
  **Tab** and press **Enter** or **Space**, then press the new key.
  **Esc** cancels. This works for **Push to talk**, quick messages and
  your own shortcuts, and the field keeps its place so **Tab** goes on.
- **Warnings in Settings > Shortcuts.** Each of your own binds, and each
  built-in row one of them replaces, can show a warning line with an icon:
  - A key on a quick message that cannot send one, such as a plain letter,
    and a quick message or **Ready check** on a Mac key that types, says
    that it does nothing (see **Quick messages** above).
  - "Conflicts with ...": another bind uses the same keys. This now also
    covers your bind taking over a built-in key: a custom **Mute** on
    Ctrl+Shift+S beats **Screen share**, and both rows say so. Hidden
    built-ins that still work, such as Ctrl+, for Settings and the zoom
    keys, count too.
  - "... uses this key, so the bind may never fire.": Windows keeps the key
    (Alt+Tab, Alt+Shift+Tab, Alt+Esc, Alt+F4, Ctrl+Esc, Ctrl+Alt+Delete and
    every other Windows-key chord, the Windows key alone included), Task
    Manager (Ctrl+Shift+Esc) or Xbox Game Bar (Win+G, Win+Alt+R). On a Mac:
    Cmd+Tab, Cmd+Space, Cmd+Q, Cmd+H, Cmd+M, Ctrl+Space and
    Cmd+Shift+3, 4 and 5. Shown for every bind, in games or not.
  - "... uses this key by default. In a game, pressing it also does that.":
    a game overlay reacts to the same key, for binds that work in games.
    Steam overlay (Shift+Tab, F12) on Windows and Mac; Discord overlay
    (Shift+\`), NVIDIA overlay (Alt+Z, Alt+F1, Alt+F9, Alt+F10) and AMD
    overlay (Alt+R) on Windows only.
  - "Pressing ... for ... also triggers this bind.": a push-to-talk style
    bind on a modifier alone, such as Ctrl, also holds while you press any
    shortcut with that modifier, for example Ctrl+K.
  - "Games use this key. Pressing it in a game also runs this bind.": a
    bind that works in games on W, A, S, D, Space, Tab, Esc or Enter with
    no Ctrl, Alt or Shift.

  Linux shows only the "Conflicts with" and modifier warnings. The lists
  are Party's best knowledge of the default settings of those apps; if you
  rebound an overlay, Party does not know.
- Warnings never block, change or remove a bind. There is no setting.
- **Screen share** is **Ctrl+Shift+S**, one Shift away from Ctrl+S (sticker
  picker). It works only while Party is focused, never in a game. While you
  share, one press ends the stream at once, with no question.

### Calls that reach you behind a game

When someone calls and Party is not the focused window, Party can show a
Windows call notification with Accept and Reject, and flash its taskbar
button 3 times. Windows then keeps the button highlighted until you open
Party or the call stops. Neither takes focus from the game. While Party is
focused, the normal call sheet shows instead.

Streamer mode is respected. With "Hide personal information" on, the
notification does not name the caller. With "Disable notifications" on,
only the taskbar flash is used. With "Disable all sound effects" on and
**Ring for calls in streamer mode** off, a call that visibly flashed the
taskbar does not ring. It still rings when the flash cannot be seen: while
Party is hidden in the tray, or while a full-screen game covers the
taskbar.

A call also rings while Party is minimised or in the tray on Windows. On
macOS and Linux it does not once Party has been hidden for 45 seconds,
unless you are in voice; see
[Party hidden in the tray](#party-hidden-in-the-tray).

For messages, **One notification per channel** keeps one notification per
channel and updates its text and count ("+2 more messages") instead of
adding a new banner for each message. A DM or a mention of you shows the
banner again. Reading the channel on another device takes the notification
away, so the next message shows a banner; if this computer was asleep or
offline meanwhile, that happens when it connects again.

Where: **Settings > Gaming > Calls and notifications**.

| Setting | Default | Platforms |
|---|---|---|
| Show incoming calls as a Windows notification | On | Windows |
| Flash the taskbar for incoming calls | On | Windows |
| One notification per channel | On | Windows |
| Ring for calls in streamer mode | On | Windows |

### Streamer mode alerts

With streamer mode on and "Disable notifications" on, DMs and mentions of
you still show a notification that hides the sender and the message, so a
friend's DM is not missed. There is no sound if streamer mode mutes
sounds. Turn this off with **Streamer mode: still alert me for DMs and
mentions** in **Settings > Gaming > Game mode** (default on,
Desktop).

With "Hide invite links" on, an invite reads "Invite link hidden" in
messages, custom statuses, desktop notifications, text-to-speech, the
community's activity log and the invite and member lists, including the
member list's join method filter. Fields that show an invite to copy, and the
field for a community's custom link, show dots instead. An invite card in
chat does not name the community. Copying an invite or opening one from chat
still works. Invites inside a multi-line code block, an invite you type or
paste to join a community, and your own status while you edit it are not
hidden.

"Disable all sound effects" in streamer mode silences other people's
sounds (messages, mentions, joins and leaves). It never silences your own
mute, deafen and push-to-talk sounds, the voice lost and back sounds, or
the incoming call ring.

### Party keeps the CPU and GPU for the game

**Pause GIFs and animated images when Party is not focused**: while
another window has focus, GIFs, stickers, animated emoji, avatars and
server icons hold a still frame, and play again when you switch back.
Loading spinners and other small indicators always rest while Party is not
focused. A quick Alt-Tab and back (under 0.3 seconds) changes nothing.

Where: **Settings > Accessibility > Animation**. Default on. Desktop.

[Calm motion](#calm-motion) complements this pause and does not replace
it: it stills transitions while a game runs, even while Party is focused.

### Video under a full-screen game

**Pause video while a full-screen game covers Party**: when a full-screen
game hides Party's whole window while you are in a call, Party stops
downloading and decoding the cameras and streams in it, so the game keeps
the network and the graphics card. Party does not have to be minimized for
this. Everyone's voice and the stream's sound keep playing.

It starts about 10 seconds into the game: two checks 5 seconds apart, then
3 more seconds. It ends as soon as you switch to Party, and the picture
comes back a moment later. Until then the tile says "Paused for your game"
(a small tile shows only the pause icon).

Nothing is paused when you could still see Party:

- Party is on another monitor, or any real part of its window is.
- **Keep Party on top** is on: Party may show over a borderless game.
- Windows cannot tell where Party is.

To keep one stream running under the game, right-click it while you watch
it and tick **Keep playing under a game**. That lasts for this call and
covers that person's stream, also when they restart it, but not their
camera.

Good to know:

- A stream is only paused, never lowered in quality: it is sent in one
  quality, so there is no smaller version to ask for.
- If you capture Party's window for a recording or a stream (for example
  in OBS), turn this off, or the capture shows the paused tile.
- Another full-screen app in front of Party, such as a full-screen video,
  counts as a game too.
- Your own camera and stream are not affected. To make your own stream cost
  less, see
  [Share your screen without losing frames](#share-your-screen-without-losing-frames).

It needs [Full-screen game detection](#full-screen-game-detection)
("Turn on when a full-screen game is running" in Game mode). While that is
off, the switch is greyed out and says so; your choice is kept.

Where: **Settings > Gaming > Video under a game**. Default on, because it
only acts on video you cannot see. Windows.

### Calm motion

**Calm motion while a full-screen game is running**: while a full-screen
game is detected, Party turns reduced motion on, and turns it off again
when the game closes. Transitions, typing dots, the speaking ring and the
other parts that already follow reduced motion change instantly instead of
sliding or fading. Nothing is hidden: every change stays visible, it just
does not move. A game on another monitor beside Party counts as well.

It needs [Full-screen game detection](#full-screen-game-detection)
("Turn on when a full-screen game is running" in Game mode). While that is
off, the switch is greyed out and says so; your choice is kept for when
detection is back on.

What else changes during the game:

- With "Sync reduced motion setting with system" on (the default),
  animated emoji, GIFs and stickers also pause during the game, unless you
  chose to keep them playing under reduced motion in
  **Settings > Accessibility**, and the Accessibility "Reduce motion" row
  shows as on until the game closes.
- With Sync off, only the transitions change.

Where: **Settings > Gaming > Calm motion**. Default off. Windows.

### Party does not take focus

- When Party starts with your computer, it waits on the taskbar or in the
  tray and does not take focus, so a game you already started keeps it.
  Only a launch you start yourself brings the window forward.
- Pinning or unpinning the window, resizing it for the zoom level and a
  call flash never activate the window on Windows.

No setting. Desktop; the no-focus start on the taskbar is Windows.

### Away from the PC, the phone gets the pings

When Windows has seen no keyboard or mouse input for your "Push
notification inactive timeout" (default 5 minutes), you are not in voice
and no full-screen game is in front, the desktop app tells the server you
are away. The server then sends DMs and mentions to your phone. Your
visible status (online, idle, do not disturb, invisible) does not change.

Windows does not count controller input, so a full-screen game in front
(exclusive or borderless, detected the same way as for Game mode) counts
as you playing: a controller-only player is not marked away mid-match.
This works whether or not Game mode turns on by itself. Bring a game to
the front while marked away and you are back within about 2 seconds. Quit
it with the controller and you are marked away within about half a minute;
close it with the keyboard or mouse and the usual timeout starts again.

After 3 hours without any keyboard or mouse input the game no longer counts
and you are marked away, so a paused game or a film left open does not keep
your pings off your phone all night. Press a key or move the mouse and you
are back within about 2 seconds, with another 3 hours. The limit does not
apply in voice.

Where: the timeout is **Settings > Notifications > Push notification
inactive timeout**. Windows only.

Known limits:

- Any full-screen game or app left in front keeps you present for up to 3
  hours after your last key press or mouse move: a paused game, a menu or
  queue screen, or a full-screen video. Until then DMs and mentions stay on
  the PC; your phone does not get them. To hand them over sooner, close
  the game or lock the PC (Windows key + L): the usual timeout then runs
  from that key press.
- A controller-only player who touches neither keyboard nor mouse for 3
  hours is marked away mid-game, and DMs and mentions go to the phone too.
- A controller-only player in a windowed (not full-screen) game, outside
  voice, can still be marked away.

### Copy lobby codes and server addresses

A friend posts "code ABX-291" or "connect 203.0.113.5:27015; password x"
and everyone retypes it while the lobby fills. A message with a code or an
address now has a small button under it, "Copy ABX-291". One click or tap
copies exactly that, and the button shows a check mark for two seconds.
Party only copies. It never opens, joins, runs or looks up anything, and
it keeps no list of codes.

What gets a button (up to three per message):

- **Lobby codes** after a label such as "lobby code", "room code", "party
  code" or "map code": "lobby code 4821", "party code: QWERTY", "map code
  1234-5678-9012". Common labels in German, French, Spanish, Portuguese,
  Italian, Polish, Russian, Ukrainian, Turkish, Japanese, Korean and
  Chinese work too, whatever language Party is in.
- **Just "code"**, only when what follows looks like a lobby code: capital
  letters and digits mixed, as in "code ABX-291". Bare numbers after
  "code" are skipped, because login codes look like that.
- **Server addresses** with a port, "203.0.113.5:27015", or after a label
  with a colon: "server: play.example.net:25565", "ip: 203.0.113.5".
- **Console connect lines**: "connect 203.0.113.5:27015; password x". The
  line is rebuilt with only the address and the password, so another
  command in the message never reaches your game's console. If the password
  cannot be copied safely (it is in a spoiler, or in bold or italics), you
  get the address alone: "Copy 203.0.113.5:27015" instead of "Copy connect
  203.0.113.5:27015 + password". The password itself is never shown.

Spoilers, quoted lines, links, embeds and attachments are skipped. So is a
code that seems to go on after a space or other characters ("ABCD 1234",
"4821!99"), because half a code is worse than none. A region or a word such
as ASAP or NOW after the code is fine: "lobby code ABCDEF EUW" copies ABCDEF.

**The key.** **Ctrl+Shift+P** copies the newest code in the open channel,
also while you type a message, and says what it copied and how old it is:
"Copied ABX-291, posted 3 minutes ago". It works only while Party is
focused, and only on messages that are loaded; if you are reading old
messages it asks you to jump to the present first. While the channel is
still catching up, or in a voice channel whose chat is closed, it says so
and copies nothing. Without a connection it copies the newest code among the
messages already loaded, so check the age it names. Messages from people you
blocked never count. Change or remove it in **Settings > Shortcuts** as
**Copy the latest lobby code**. If you already use Ctrl+Shift+P for
something else, your own shortcut wins.

**Streamer mode** hides the buttons. The key still copies, but does not
name the code: "Code copied, posted 3 minutes ago". The message itself
stays visible in the chat.

Where: **Settings > Gaming > Lobby codes and server addresses**. Default
on. All. The switch does not affect the key, which is desktop only.

Known limits:

- Party can miss a code or, rarely, take something else for one. **Copy
  text** in the message menu still copies the whole message.
- Pinned messages, search results and the inbox have no buttons.
- IPv6 addresses, codes with spaces in them and codes in pictures are not
  found.
- Buttons can stay visible for about 15 seconds after OBS starts, until
  streamer mode turns itself on.

### Show what you're playing

Friends cannot see what you are playing unless you type a custom status
and remember to clear it. With **Show the game I'm playing as my custom
status** on, Party does both for you: when a game has been full screen in
front for 30 seconds, your custom status becomes "Playing ELDEN RING", and
it clears about a minute after the game closes.

| Setting | Default | Platforms |
| --- | --- | --- |
| Show the game I'm playing as my custom status | Off | Windows |
| If you already have a custom status: "Keep mine" or "Show the game, then put mine back" | Keep mine | Windows |

How it works:

- The game is the full-screen app in front, detected the same way as for
  [Full-screen game detection](#full-screen-game-detection), and checked
  every 10 seconds. It must still be in front at least 30 seconds after
  Party first saw it, so a game you only glance at is not shown.
- The name is the one in the game's exe (its product name, for example
  "ELDEN RING"), or the exe's file name when it has none.
- Alt-Tab to Party or anywhere else keeps the status while the game runs.
  The status clears 60 seconds after the game closes; start it again
  within that minute and nothing changes.
- The server has no "playing" activity, so Party uses your custom status.
  It shows wherever your custom status shows: to friends, to people in
  communities you share, and on your other devices. The text ("Playing
  ...") is in Party's language on this PC.
- A status you typed yourself is never overwritten with "Keep mine" (the
  default); the game shows once your own status is gone. With "Show the
  game, then put mine back", yours comes back afterwards with the same
  text, emoji and expiry.
- Edit or clear the status by hand on any device and Party leaves it
  alone until the next game: another game, or the same one started again
  after it closed.
- **Apps Party has seen** lists the full-screen apps Party noticed while
  the switch was on. **Don't show this one** hides an app; **Rename**
  chooses the name friends see (up to 64 characters), and **Use the app's
  name** goes back to the exe's name. Hiding the game that is showing
  takes it down at once (your own status comes back if Party kept it). Browsers, video players, meeting
  apps, the Steam client and the Windows shell are hidden by default,
  because a full-screen video looks like a game to Windows (see
  [Full-screen game detection](#full-screen-game-detection)). **Reset
  ignored apps** puts that list back.

Where: **Settings > Gaming > What I'm playing**. Default off. Windows only;
the section is not shown elsewhere.

Known limits:

- Every status Party sets expires after 3 hours, and Party renews it while
  the game runs. If Party crashes, you sign out, switch accounts or quit
  Party mid-game, the status stays until it expires (at most 3 hours), or
  until Party next starts signed in to that account and clears it.
- If the server refuses your own status when Party puts it back (for
  example because its emoji was deleted), Party tries it without the emoji,
  and gives it up if that is refused too.
- While Party has no live connection it leaves your status alone, because
  you may have changed it on another device. It catches up within about 10
  seconds of reconnecting.
- Windowed games are not detected.
- A status you typed that reads exactly "Playing <game>" for the game
  Party showed is treated as Party's own and cleared with it.

## In voice

### Am I transmitting?

A short status next to your voice controls says what your own microphone is
doing: "Live", "Talking", "Push to talk", "Muted", "Deafened", "Muted by
server", "Reconnecting", "Not live yet", "No push-to-talk key" or "Mic not
working". The icon and the words mean the same thing, so it reads without
colour. Hover or focus it for a full sentence, such as "Hold F to talk."

Where it shows: the voice status in the sidebar (also in the one-row
panel of a short window), the call bar and the call screen's control bar.
No setting. All platforms.

### Mute and deafen you can trust

- The mute and deafen buttons always show your own choice. Party plays the
  sound at once when you press the key, and the microphone follows.
- If the server has not confirmed your choice after 3 seconds, Party sends
  it again and the button says "Not synced yet: others may still see your
  old state".
- If unmuting cannot open the microphone, you hear the mute sound and the
  status says "Mic not working".
- Unmuting while deafened also undeafens.
- A mute set by a moderator shows as "Muted by server", and the mute
  buttons carry a small lock. A deafen set by a moderator shows as
  "Deafened", with the detail "A moderator deafened you."

No setting. All platforms.

### Push-to-talk that fails closed

- If push-to-talk is on and no key is bound, the microphone stays closed.
  The push-to-talk settings show a warning, and switching to push-to-talk
  with the toggle key shows "Push-to-talk has no key" with a **Bind a key**
  button.
- A held push-to-talk key is released when its key-up is lost, and, on
  Windows, when the keyboard is unplugged or the PC locks or sleeps, so
  push-to-talk does not stick open. With **Mouse buttons in games** on, a
  push-to-talk held on a mouse button is released the same way: when its
  button-up is lost, when the PC locks or sleeps, on the secure desktop
  (UAC, Ctrl+Alt+Del), or when the mouse is unplugged.
- A short sound plays when push-to-talk opens and closes the microphone.
- A push-to-talk key on a letter still types that letter in a text field.
  That press is silent.

Sounds: **Push-to-talk on** and **Push-to-talk off** in
**Settings > Notifications > Sounds**. All platforms; push-to-talk is not
offered on a touch phone, where voice activity is used.

### Your own sounds

Your mute, deafen and push-to-talk sounds have their own volume, separate
from other sounds. The voice lost and back sounds are not affected, so a
quieter mute blip never hides a dropped call.

Where: **Settings > Gaming > Your own sounds > Mute and push-to-talk sound
volume**. Default 100%. All platforms.

Party also adds distinct sounds for **Mention**, **Push-to-talk on**,
**Push-to-talk off** and **Voice connection lost and back** in
**Settings > Notifications > Sounds**. Android phone notifications use the
DM and mention sounds too (see
[Phone notification sounds](#phone-notification-sounds)). Your own sounds are
never cut off by other sounds. Join and leave sounds are limited: one sound per
burst of arrivals (and one per burst of departures) within 2 seconds, none
above 25 people in the call, and none while you are deafened.

The two sounds of a quick message key are under **Quick message sent or not
sent** in the same list. The volume slider above does not change them.

### Hear who joined or left

The join and leave sounds do not say who it was. With this on, a computer
voice says "Ada joined", "Sam left" or "Ada and 2 others joined", so you do
not have to Alt-Tab to find out. It covers only the call you are in; for
friends who join another channel, see
[Tell me when my squad is on](#tell-me-when-my-squad-is-on).

Where: **Settings > Gaming > Hear who joins and leaves > Say who joins or
leaves my call**. Default: Off. Windows, macOS and Android. **Computer voice
volume** (default 100%) works on top of **Master volume** in **Settings >
Notifications**. **Play sample** lets you hear it, also before you turn it
on. The speed is **Speech playback speed** in **Settings > Accessibility**.
On Windows the sample on that page does not work, but the speed still
applies here.

- **Grouped**: people who join within about a second are one sentence, and
  so are people who leave within 2.5 seconds. Someone who drops out and is
  back within that time is not mentioned at all. One person is named at most
  four times a minute.
- **Quiet**: when you join a call and for 3 seconds after, during a
  reconnect and for 3 seconds after it, while you are deafened, on Do Not
  Disturb, when streamer mode's "Disable all sound effects" or
  Notifications' "Disable all notification sounds" is on, at volume 0, and
  with more than 25 people in the call. What happened while it was quiet is
  not read out later. People you blocked are never mentioned. The settings
  section tells you when a volume of 0 or "Disable all notification sounds"
  is what keeps it quiet.
- **Game mode** does not silence it: this is about your own call.
- **Messages being read aloud come first**: an announcement waits for them,
  one that is playing stops for them, and news that is 12 seconds old is
  dropped.
- **Names** are shortened, and emoji, links and symbols in them are left
  out. When a name cannot be read, or streamer mode hides personal
  information, you hear "Someone joined" or "3 people joined".
- **The join and leave sounds are unchanged.** To hear only the voice, turn
  off "User joins channel" and "User leaves channel" in **Settings >
  Notifications > Sounds**.
- **Windows** uses the voice chosen in Windows' own speech settings and the
  Windows default output, not the output you picked in Party.
- **On speakers**, teammates may hear the voice through your open
  microphone.

### Phone notification sounds

With the phone beside the keyboard, you can tell by ear whether a
notification is a DM, a mention of you, or ordinary chatter, without
picking the phone up. On Android a direct message plays Party's DM sound,
on a channel called "Party direct messages", and a server message that
names you plays Party's mention sound, on a channel called "Party
mentions". Other messages keep the standard message sound. These are the
same sounds the desktop app plays.

- The **Mention** switch in **Settings > Notifications > Sounds** silences
  a mention on the phone without hiding it. The **Message** and **Direct
  message** switches work as before.
- Streamer mode's **Disable all sound effects** silences phone message
  notifications without hiding them, whether this setting is on or off.
- If you turned off, lowered or silenced the standard **Direct messages**
  or **Messages** channel in Android's settings, Party respects it and
  keeps those notifications there. The same goes if you gave that channel
  another sound or turned its vibration off: Party never overrides a
  choice you made there.
- On first run Android takes each Party channel's sound and importance
  from Party. After that, the volume, vibration and sound of each channel
  are yours to change in Android's notification settings for Party.
- Turn the setting off to go back to the standard notification channels
  exactly as they were, including any changes you made to them. The Party
  channels stay listed in Android's settings, unused.
- Streamer mode and this setting apply to every account signed in on the
  phone.
- With more than one account on the phone, each account has its own
  notification for a channel, with the account's name on it. A reply or
  **Mark as read** there uses that account, and reading the channel on one
  account leaves the other's notification in place.
- A reply you type in a notification that cannot be sent is not lost: the
  "Couldn't send reply" notice shows your text, and tapping it opens the
  channel.

Where: **Settings > Gaming > Phone notification sounds > Party sounds for
DMs and mentions**. Default on. Android only.

Known limits:

- Mentions are recognised from the notification text. A hidden or shortened
  preview, a server nickname the app has not loaded yet, or a role or
  another member with the same name as you can miss a mention or play the
  mention sound for someone else. In a server where you have a nickname,
  only the nickname counts.
- With the **Message** sound off, mentions stay silent on the phone even
  when **Mention** is on.
- Game mode does not apply on the phone.
- A **Mention** switch or nickname changed on another device reaches the
  phone's notifications the next time you open Party on the phone.
- iOS is unchanged.

### Who is talking

A ring around each person talking in your voice channel, in the channel
list. It stays visible in a narrow window and in the collapsed list. In the
wide desktop layout, your own avatar shows a ring while others hear you,
whatever this setting says.

Where: **Settings > Gaming > Who is talking > Show who is talking in the
channel list**. Default on. All platforms.

### Hear the shot caller over everyone

In a fight, five people talk at once and the leader is one voice among them.
Mark the leader as a shot caller: while they talk, everyone else drops to a
level you choose. When they stop, everyone comes back to exactly the volume
you had set.

- **Mark someone**: right-click them in the voice channel (long-press on a
  phone) and tick **Shot caller**. Up to five people. Untick it to undo, or
  use **Clear all shot callers** in the menu or **Clear** in the settings.
- A small megaphone on their avatar in the channel list shows who is marked.
- It happens on this device only. Nobody else sees it or hears a difference,
  and the volumes you saved for people never change.
- Marks last for the call. If you leave and come back to the same channel
  within 10 minutes they are still there; joining another channel or
  switching accounts clears them. They are not stored.
- Someone you marked keeps their own volume; they are not made louder.
- Leaving, a dropped connection, deafening and clearing the marks bring
  everyone back at once.

Where: **Settings > Gaming > Shot caller**. All platforms.

- **Offer Shot caller in the voice menu**: default on. Nothing changes until
  you mark someone.
- **How loud everyone else stays**: 5% to 80% of the volume you set for each
  person, default 30%.
- **How fast others come back**: Quick (0.3 seconds after the last word),
  Normal (0.8, the default) or Slow (1.5).

Limits:

- The first moment can still be talked over, because Party must first be told
  that they are speaking.
- Background noise that opens the shot caller's microphone also lowers the
  others.
- The audio of shared streams is not lowered, and neither are Party's own
  sounds or the computer voice of
  [Hear who joined or left](#hear-who-joined-or-left).
- Someone you muted, blocked or set to 0% never lowers the others.
- The megaphone shows in the channel list only, not on call tiles.

This is not the server permission "Priority speaker", and needs no
permission.

A volume or mute you saved for someone now also applies as soon as they join
or you undeafen, whether or not you use this.

### Who is muted, deafened or streaming

Other people's mute and deafen icons look the same in the channel list, on
call tiles and on the small floating video (picture-in-picture):

- A small lock on the microphone or speaker icon means a moderator or the
  server set it, and that person cannot lift it themselves. The icon alone,
  with no lock, is their own choice. This reads without colour; the colours
  are as before.
- The channel list also shows the camera icon and the Live badge, as
  before.
- Call tile tooltips now say "Muted by server" and "Deafened by server"
  (before: "Community muted" and "Community deafened"), the same words as
  your own status.
- Screen readers hear these words in the channel list and on call tiles,
  plus "Camera on" and "Streaming". The picture-in-picture is read as
  "Return to call", then the person's name and their mute and deafen
  state.

The picture-in-picture shows a small tag with the person's name and their
mute and deafen icons. On desktop it hides while you hover the
picture-in-picture, where the hover overlay shows the name. Where:
**Settings > Gaming > Picture-in-picture > Show names in
picture-in-picture**. Default on. All platforms; the Android system picture-in-picture window (outside
the app) is Android only. The locks, the tooltip wording and the screen
reader words have no setting.

### Share your screen without losing frames

The share picker shows four choices above its footer. They decide what the
share costs your PC and your upload:

| Choice | For | At most | When bandwidth is short, it gives up |
| --- | --- | --- | --- |
| **Smooth game** | a game or a video | 1440p at 60 FPS | sharpness |
| **Sharp text** | a guide, a build, a browser | 1080p at 30 FPS | frame rate |
| **Light on my PC** | a game your PC already struggles with | 720p at 30 FPS | sharpness |
| **Custom** | your own numbers, set behind the gear button | what the server allows | frame rate at source quality, sharpness below it |

On a server that limits everyone to 720p at 30 FPS, Smooth game and Sharp
text both send that. **Light on my PC** then steps down to 480p, so it is
still the lighter one.

The footer shows the resolution and frame rate that will really be sent.

**Where**: the share picker, **Streaming mode** in the screen share menu while
you share, the gear button in the picker, and **Settings > Audio & video**.
The choice is remembered on this device. The default has not changed: it is
Sharp text.

**New names**: Smooth game was called "Gaming" and Sharp text was called
"Screen share". What they send is the same as before.

**Changing it while you share**: the last choice you pick is the one that is
sent, also when you switch quickly, and Stop always stops. With the same frame
rate the stream is not restarted. On Windows and macOS a different frame rate
restarts it, and viewers may see a short blank.

**Changing channel while you share**: the share ends, for your viewers too,
also when a moderator moves you. Start it again in the new channel. Stop is
offered whenever something is shared from this device, and it never starts a
share.

**Limits**:

- The server's limits always win.
- In a direct call (no voice server) your PC sends a separate copy to each
  person watching, so every viewer costs extra. Light on my PC helps most
  there.
- Light on my PC ignores a higher bitrate picked in settings. A lower one
  still counts.
- Party does not promise a number of frames. What a share costs depends on
  the PC and the game.

**Platforms**: the picker is on Windows, macOS and Linux. In a very short
window it leaves the four choices out; the gear button still has them. Android
and iOS have no picker, so choose in **Settings > Audio & video** before you
share. There are no new keys.

### Headset unplugged during a call

If your headset or microphone is unplugged during a call, Party keeps you
in the call on the default device and says where the sound went, for
example "Headset disconnected. Using the default microphone and the default
speakers." When the device comes back, Party can switch back to it and
says "Back on …". A headset that drops its microphone and its output a
moment apart gives one notice. If Party is hidden, the notice waits and
shows when you open Party. If Party is behind a game, the notice also
shows again when you focus Party.

A microphone you pick during a call is used at once, and so are noise
suppression, echo cancellation and Studio mode. If you pick it while muted,
it is used when you unmute. If the chosen microphone is gone by then, the
default one is used. If the new one does not open, Party says so until a
microphone opens or you mute. In a direct call without a voice server the
microphone you had stays on while it is plugged in, and a short notice says
so.

On Android, Party also shows a banner while Android has paused your
microphone for another app, and says when it is back.

Where: **Settings > Gaming > Audio devices > Switch back to my headset when
it is reconnected**. Default on. The setting is desktop only; the notices
show on all platforms.

Default output on Windows: when your output device is Default, Party plays
through the device Windows uses as its default playback device (Settings >
System > Sound, or the speaker icon). If Windows changes it during a call,
for example when you plug in a headset, the call moves with it. Windows'
separate default communication device is not used. Windows only; macOS and
Linux are unchanged. Always on; there is no setting.

### Reconnecting

When a call drops, every voice surface says "Reconnecting to voice", with
the attempt number from the second attempt on. One sound plays if the call
stays dropped for 1.5 seconds (4 seconds for a short network resume), and
one sound when it comes back. A shorter blip makes no sound.

No setting; the sound is **Voice connection lost and back** in
**Settings > Notifications > Sounds**. All platforms.

When the server moves the call to another voice region, you hear the others
again first. Then your microphone, camera and screen share come back, each
on its own. If the camera does not start again, Party says that it was
turned off; if the share does not, Party says that it ended. On iPhone,
iPad, and Android 14 and later a share always ends here, because the system
asks for your consent again for every capture.

### When a moderator moves you

You stay in the call, in the new channel, with your microphone as it was.
Your camera and your screen share do not come along: both end, the others
see that they are off, and Party says so for the camera. It never turns the
camera on by itself; turn it on again when you want to.

### How long you've been in the call

A small time such as "1 h 12 min" sits beside your microphone status in the
sidebar's voice panel (on a phone, in the drawer). It counts whole minutes,
so it never moves while you play. A screen reader hears "In this call for
1 hour 12 minutes".

It keeps counting while a dropped call reconnects and when the call changes
to another voice region. It starts again when you leave, switch channel or
are moved to another channel, and when Party restarts.

For seconds, click or tap the voice status line (for example "In voice
chat"): **Duration** in the connection details shows the same count, from
one hour on with hours, such as "3h 7m 5s". That row is there whether or not
the setting below is on. The time does not show in the one-row panel of a
short window, in the call bar or on the call screen, and it does not tick
while Party is hidden.

Where: **Settings > Gaming > Call time and breaks > Show how long I've been
in the call**. Default on. All platforms.

### Break suggestions

Party can suggest a short break after a long stretch. Choose 1, 1.5, 2 or
3 hours. When the time is up, a small card appears at the top of Party's own
window: "You've been going for about 2 hours. Good moment for a short break,
if you want one." It makes no sound, sends no notification and never takes
focus.

- **What counts**: time in a voice call and, on Windows, time in a
  full-screen game that Party detects. Both at once count once. Five
  minutes away from both is a break and starts the count again, and so does
  the computer sleeping for that long. A shorter pause, such as a game
  restart, does not reset it and is not counted.
- **When it shows**: never over a full-screen game or a full-screen call.
  It waits until the game is over and you look at Party. While a
  [ready check](#ready-check) is on screen it makes room, and comes back
  after it.
- **Got it** closes the card; the next one comes after another full
  stretch. **In 15 minutes** asks again then. **Turn off** turns the
  suggestions off. With the keyboard, Tab reaches the buttons, and Escape
  means Got it while one of them has focus.

Where: **Settings > Gaming > Call time and breaks > Suggest a break after**.
Default off. All platforms. Only the setting is saved, on this device. The
time itself is kept in memory, never saved and never sent.

Known limits:

- Party cannot tell a match from a game's menu. After switching from a game
  straight to Party the card may take about a minute, and it can then show
  while that game still runs on another screen. If you paused Game mode for
  that game, the card waits until Party has seen the game close.
- With full-screen game detection off, or on macOS, Linux and phones, only
  calls count and games cannot be recognised. The card still shows only
  inside Party.
- Being away from the keyboard in a call still counts.
- Restarting Party starts the count again.

### Is it my connection?

When voice is choppy, the signal icon next to your voice status (in the
user area at the bottom left) tells you whether
your own connection is the cause. In a server voice call it shows
**Good**, **Fair** or **Poor** for the path from your microphone to the
voice server, measured during the call: the round trip, the share of your
audio packets lost on the way, and jitter (how unevenly they arrive),
together with the voice server's own rating of your connection. The worst
of them decides:

| Level | When |
| --- | --- |
| Good | Round trip under 150 ms, loss under 2 %, jitter under 30 ms. |
| Fair | Round trip from 150 ms, loss from 2 % or jitter from 30 ms. |
| Poor | Round trip from 300 ms, loss from 5 %, jitter from 50 ms, or the voice server rates your connection poor or lost. |

The level does not jump with every reading: a worse level shows after it
has lasted about 4 seconds, a better one after about 6. A lost connection
shows Poor at once. The tooltip names the level in words, for example
"Your connection: Fair · 180 ms", so the colour is never the only cue.

Click or tap that voice status line (for example "In voice
chat") for the connection details. The **Your connection** section lists
Quality, Voice server rating, Round trip, Packet loss and Jitter. The voice
server rating explains a Poor level when your own numbers look fine. A
value that could not be read says **Not measured**; Party never fills in a
guess. While a measured round trip or jitter shows there, the older Ping
or Jitter row is hidden, so you never see two different values for the
same thing.

When nothing could be measured, the level comes from the voice server's
rating alone, and the details say "Estimated by the voice server; nothing
could be measured from your microphone right now." That happens most often
while your microphone is not sending (muted, or push-to-talk released), but
also when a reading takes too long or your device gives no statistics.

Direct (peer-to-peer) calls keep the old ping estimate, and so does any
call while nothing is known yet.

Where: **Settings > Gaming > Voice connection quality > Measure my voice
connection**. Default on. All platforms. Off shows exactly the earlier
icon, tooltip, Ping and Jitter rows. The reading is one statistics call every 2
seconds while Party is on screen in a call. With
[Connection history](#connection-history) on (the default) it runs during
the whole call, also while the signal icon is not in view; there is still
only one reading, not two. It stops while Party is
hidden or minimized when **Save resources while Party is minimized** is on
(the default), and while the app is in the background on phones. If a
reading has not come back, Party does not start another one until it has.

### Connection history

"You were breaking up." By the time a teammate says it, the signal icon is
green again. Connection history looks back: it remembers how your voice
connection did in this call and up to four earlier ones, and answers "was
it me?" in one sentence.

Where: click or tap the voice status line for the connection details, then
**Connection history**. Or **Settings > Gaming > Connection history >
Open**, which also works after the call. In the one-row voice panel of a
[short window](#short-window), press Expand first.

A call here is the same call, with the same time, as in
[How long you've been in the call](#how-long-youve-been-in-the-call): it
goes on through a reconnect and a move to another voice server, and a new
one starts when you leave, switch channel or join again, also when it was
another of your devices that made this one leave.

Choose **Last 5 minutes** or **Whole call**. The first line that fits is
the answer:

| Answer | When |
| --- | --- |
| Your link to the voice server was lost | 1.5 seconds or more without a link. It could be your network or the server. |
| Direct call, not measured | A call between players without a voice server. |
| Nothing measured yet | Nothing is known about the chosen time. |
| Probably not just you | Your connection was Poor for 6 seconds or more, and for at least half of that time at least two others were rated, more than half of them poor. |
| Probably your connection | Your connection was Poor for 6 seconds or more. It names the worst of packet loss, round trip and jitter, or the voice server's rating. |
| A little unsteady | Fair for 20 seconds or more, and for at least a quarter of the measured time. |
| Someone else probably had trouble | Your side was fine while somebody else was rated poor for 6 seconds or more. Party does not say who. |
| Looked fine, going by the server's rating | Less than half of the time was measured, but measured Good and good ratings together cover at least half. |
| Too little was measured | Less than half of the time is known. |
| Your side looked fine | None of the above. |

If your side looked fine but the timeline has a few bad seconds, too few for
one of the answers above, the sentence says so: "apart from 4 s of trouble".

Good, Fair and Poor have the limits listed under
[Is it my connection?](#is-it-my-connection). Everything here is about what
you **send**: it tells whether others may have heard you badly, not why you
heard them badly.

Below the answer are a timeline (each state has its own height or pattern,
not only a colour), the highest round trip, packet loss and jitter, how
often and how long the link was lost, and a list of what happened: bad
stretches, reconnects, a move to another voice server, and headsets,
microphones or speakers that went away, came back or were changed. The view
does not move while you read; it is brought up to date when you open it,
press **Refresh**, or pick another call or time.

**Gaps.** Some time cannot be measured and shows as **Not measured**: while
Party is minimized with **Save resources while Party is minimized** on,
while the app is in the background on phones, while your microphone is not
sending (muted, or push-to-talk released), and in direct calls. Reconnects, and
ratings the voice server sends, can still show up for the time Party was
minimized or you were muted.

**Copy report**, under the answer, copies a short plain text about the open
call (at most 1,800 characters) to paste in chat. It is written as you
telling it ("Probably my connection: ..."), because others read it. It says
how long ago things were, never a clock time, and has no names of people,
communities, channels, devices or servers, no addresses and no ids. They are
not in the history either.

The history is only kept in memory and holds five calls at most. It is gone
when Party closes, when you sign out or switch accounts, when you press
**Clear history**, and when you turn the setting off. If you clear it, or
turn it on, during a call, the time before that shows as **Not measured**.
Nothing is saved, synced or sent.

Setting: **Settings > Gaming > Connection history > Keep a connection
history**. Default on. All platforms. While it is on, the reading described
under [Is it my connection?](#is-it-my-connection) runs during the whole
call instead of only while the signal icon or the details are in view.
Turning **Measure my voice connection** off stops it; the history then has
only the voice server's ratings, reconnects and device changes.

### When voice won't connect

When a voice join fails, the join banner and the call screen say in one
short sentence what most likely went wrong, instead of one generic
"Couldn't connect to this call". The same sentence goes to the join-failed
dialog, the phone's call screen and screen readers. The call bar, which has
room for two short lines, shows a shorter form that starts with the cause
(the second column of the table), so it is not cut off on a phone or in a
narrow window.

| What you see | In the call bar | What to try |
| --- | --- | --- |
| You're offline. | You're offline. | Check your internet, then join again. Party does not retry by itself. |
| Can't reach the voice server. | Can't reach the voice server. | Check your connection, or wait a minute. The server may be down. |
| The server's security certificate couldn't be verified. | Certificate failed. Check your clock. | Check the date and time on your device. If it keeps happening, tell the server admin. Never turn off certificate checks. |
| Reached the server, but voice audio couldn't get through. | Voice audio blocked. Firewall or VPN? | A firewall, VPN or router is likely blocking voice. Voice needs UDP port 7882, or TCP port 7881, to the server. |
| The voice server refused this join. | Voice server refused the join. | Try again. If it keeps happening, ask an admin to check your voice permissions. |
| Chat is reconnecting. | Chat is reconnecting. | Wait until chat is back online, then join again. |
| Lost connection before joining voice. | Lost connection before joining voice. | Try again in a moment. |
| Voice took too long to connect. | Voice took too long to connect. | Try again. |
| The server didn't send voice connection details. | Server sent no voice details. | Try again in a moment. |
| Couldn't connect to this call. | Couldn't connect to this call. | Party could not tell the cause. Use **Copy details** and send the line to the server admin. |

The sentence is a best guess from the error the connection returned, not a
certainty. Microphone permission, a full channel, user and connection
limits, a missing connect permission and "chat wasn't ready in time" keep
their own wording.

Below the sentence, **Copy details** copies one line for a bug report or
the server admin, for example:

`Party voice: cause=udp_blocked stage=media error=MediaConnectException http=- gateway=connected offline=no e2ee=yes transport=livekit platform=windows at=2026-12-11T10:04:05Z msg="Ice connection failed"`

It names the cause, the step that failed, the error type, the HTTP status,
the chat connection state, whether the device was offline, whether the call
was encrypted, the transport, the platform, the time (UTC) and a shortened
error text. It never contains IP addresses, links, tokens, user, server or
channel IDs, email addresses or folder names: those are removed before the
line is made.

No setting. All platforms. Before this, five of these cases showed English
text that was never translated, and the rest showed the generic sentence.

### Same call on two devices

If you are in a voice call on this device and join the same call on
another of your devices (your phone beside the PC, say), this device stops
playing the other device's microphone, so you don't hear yourself back with
a delay. It does not mute anything: your microphone here is untouched, and
your saved per-user volumes and mutes are not changed. Turn the switch off
and the other device plays again at its usual volume.

It also shows one notice: "You're also in #squad on another device. Party
isn't playing it here." (with the switch off: "... You may hear
yourself."). The notice does not appear when this device joined second
(the join prompt already asked there), while the call is reconnecting, or
when **Show new device alerts** is off (**Settings > Advanced > Voice**).
That upstream switch also turns off the prompt you get when joining a call
you are already in on another device. A device that leaves and comes back
counts as new. If a second device joins before you used **Leave there**
on the first notice and while the first device is still in the call, the
new notice counts both devices, and **Leave there** covers both.

**Leave there** asks the server to disconnect your other device from the
call, the same request "Switch to this device" sends. If that device is
still in the call 3 seconds later, or the request could not be sent, the
notice is replaced by "Couldn't disconnect your other devices. Try again in
a moment.", with a **Retry** button that sends the request again for the
devices still in the call.

Where: **Settings > Gaming > Your other devices > Don't play my other
devices here**. Default on: playback of your own other device is off unless
you turn the switch off. Desktop and mobile.

Limits:

- The other device keeps playing this one unless it also runs Party with
  the switch on.
- Everyone else in the call hears both microphones until you leave on one
  device.
- An upstream Fluxer client on the other device may just show that it was
  disconnected.
- Two people sharing one account in the same call would not hear each
  other while the switch is on.
- Peer-to-peer (P2P) calls are not covered: whether one can hold your own
  second device has not been checked.

### Teams and random picks

**Teams and random picks** draws with your device's secure random source, so
nobody has to be the one who picks. Where:

- Desktop: the **...** (**More options**) button on the call screen.
- Phone: swipe up the call panel; it is the first row.

It is there on every platform while you are in a call, in a server or in a
direct message. Nothing runs until you open it. Four things to draw:

- **Random teams**: 2 to 10 teams whose sizes differ by at most one. Under
  **Keep together or apart** you can set up to 8 rules, such as "Anna and
  Ben: same team". If no split meets every rule, it says why and draws
  nothing.
- **Random order**: who goes first. Type roles, such as "Tank, Healer,
  Damage, Damage", and they are dealt out down the order.
- **One person**.
- **One entry from a list**: a map or a game, one per line or separated by
  commas. Lists you rolled are offered again; you can forget one or all.

Everyone in the call starts ticked, except bots. Untick whoever is sitting
out, and add up to 20 friends who are not in the call by name.

After a roll the dialog scrolls to the result by itself. Only you see a
roll. **Post to chat** sends the newest one to the call's
chat as a plain message; **Copy** puts the same text on the clipboard. A
post pings nobody, also when someone is called "@everyone". For half a
second after a roll **Post to chat** ignores presses, so pressing **Roll**
twice never posts by accident.

The post says how often you rolled: "roll 2 of 2" is the second roll, and
nothing before it was posted. Rolls are counted for each call and each of
the four draws until you post, or until 30 minutes pass without a roll.
Changing the people, the rules or the list does not reset the count.

Limits:

- The count keeps friends honest; it is no proof. Restarting Party resets
  it, and anyone can type a message that looks the same.
- Names are the ones everyone can see. The private nicknames you give
  friends are not used.
- Lists stay on this device, for this account. People you added and rules
  are forgotten when you close the dialog.
- With many rules, some of the allowed splits can come up slightly more
  often than others.
- A posted name can still match someone's own **Highlight words**.
- If Party cannot tell whether a post arrived, **Try again** works for 4
  minutes. After that, check the chat and copy the text instead.

### Ready check

Before a match, ask everyone in your call at once. Press **Ready check**
and one message appears in the call's own text chat:

> ✅❌ Ready check: react with ✅ if you are ready, ❌ if not.

with ✅ and ❌ already under it. Everyone in the call who uses Party also
gets one thin bar over the call, "Ready check from Alex · 1 of 5 ready ·
4 waiting", with **Ready** and **Not ready**. Friends on the web or
another Fluxer client see a normal message and answer by clicking a
reaction. Both ways count the same.

Start one with:

- the **Ready check** button in the voice panel, beside camera and screen
  share. This button is new, so that row now also shows when a device has
  neither a camera nor screen share;
- **More options** in the call, then **Ready check**;
- on a phone, pull up the call controls: **Ready check** is above **Copy
  voice diagnostics**;
- a key: **Settings > Shortcuts > Ready check: start, or answer Ready**.
  It has no key until you choose one. A key you bind works in games like
  the other voice keys, but never from a mouse button in a game, and only
  with exactly its modifiers: Alt+F4 does not start a check on F4. While
  someone else's check is on screen, the same key answers **Ready**. It
  does nothing on your own running check, or for the few seconds a result
  stays on screen, so a late press never starts a new one. After you hide a
  running check it does not start one either until that check's 2 minutes
  are over; the button does.

A button that cannot work says why, for example "Nobody else is in the
call." Reasons that need a look at the chat first (permissions, slow mode)
come as a notice after you press. If you press the key in a game and the
check cannot start, the notice shows in the Party window for a few
seconds, so you will not see it in the game. If no bar is there when you
look, the check did not start.

How it goes:

- Starting one counts you as ready.
- Click the counts to see who is ready, who is not and who has not
  answered. You can change your answer while the bar is there.
- It ends when everyone in the call has answered, or after 2 minutes. The
  result stays for 8 seconds when everyone is ready, and for 20 seconds
  otherwise.
- Someone who joins the call is waited for, and someone who leaves is no
  longer counted.
- **Cancel ready check**, on the device that started it, ends it for
  everyone and deletes the message. Otherwise the message stays in the
  chat.
- The cross hides the bar on your device only. Hiding someone's running
  check also hides their next ones for 10 minutes in this call, and the
  cross says so when you point at it. During those minutes the key can
  start a check while a new one of theirs is running.
- One check runs at a time, and you can start another after 30 seconds.

You need permission to send messages, read the message history and add
reactions in the call's chat. If the reactions cannot be added, Party
deletes the message again and tells you.

It is quiet on purpose. The message is sent as a silent one, so it asks for
no push, sound or desktop notification, text-to-speech leaves it out, and
the bar plays nothing, does not flash and does not take the focus. Only
text-to-speech set to read the channel you have open reads it there. A
screen reader hears once that a check began and once how it ended, never
every answer. With **Do Not Disturb** on, or while streamer mode turns
notifications off, checks from others are not read out. Game mode changes
nothing, because there is no alert to hold back. While streamer mode hides
personal information, the bar shows only numbers, no names.

| Setting | Where | Default |
| --- | --- | --- |
| Show ready checks from people in my call | **Settings > Gaming > Ready check** | On |

With it off you see only the chat message. You can still start a check
yourself, and you see the bar for that one. The key then always starts a
new check, also while someone else's is running, because Party does not
follow theirs. All platforms.

Limits:

- On other clients ✅ and ❌ each show a 1 from the start. Those are the
  starter's own two reactions, there so that everyone has something to
  click. Party does not count them as answers.
- Reactions from people who are not in the call are not counted.
- Friends on other clients get no alert, because the message is silent.
- Someone who joins the call after the check began, or restarts Party,
  sees the message but not the bar.
- If two people start one in the same second, people may see different
  checks. Each keeps its own message and its own count.
- When someone changes their answer, they may count as waiting for a
  moment.
- Anyone in the call can type a message that starts the same way. All it
  can do is show the same quiet bar, without its text, and you can hide
  it. Messages from bots, webhooks, people you blocked and people outside
  the call never show it.
- If your device's clock runs more than 2 minutes ahead, checks from
  others look expired and show no bar.
- While Settings is open it covers the bar.

### Tell me when my squad is on

Pick the friends and voice channels you care about, and Party shows one
quiet notification when they get on: "Ada and Sam are in #squad".

- **A friend**: right-click them in a member list, a chat or a group DM and
  tick **Alert me when they join voice**. It works in every server you
  share. Only friends have this item.
- **A voice channel**: right-click it in the channel list and tick **Alert
  me when someone joins**. You are told when the empty channel gets its
  first person, not for everyone after that.

You can also add friends, and remove anyone or anything, in
**Settings > Gaming > Tell me when my squad is on**.

What counts as getting on:

- A friend counts when they go from no voice channel to one. Moving to
  another channel does not count, and neither does coming back within 2
  minutes, unless you had not been told about them yet.
- A channel counts when it goes from empty to occupied. A channel that was
  empty for less than 2 minutes does not count. Bots and people you blocked
  do not make a channel occupied.
- Nothing is shown for people who were already there when Party started,
  reconnected or switched account, or when you added them.
- Calls in DMs and group DMs do not count; those ring.

How often: Party waits 8 seconds and puts everyone who arrives in that time
in one alert per channel, at most three channels at once. After that it
does not alert you again about the same person or the same channel for 10
minutes. If someone else you picked joins while an alert for that channel is
still up, the new alert replaces it and names everyone it was about who is
still there, the new arrival first.

On Windows the notification has a **Join** button. It joins the channel
with the usual questions, works for 10 minutes, and after that only opens
the channel. A click on the notification itself opens the channel without
joining, which is also what a click does on macOS and Linux. If you are
looking at Party, you get a notice inside the app with **Join** instead.
There is no sound, and Party's window never comes to the front by itself.
If another notice is up inside Party, such as [what waited](#what-waited)
after a match or a reminder, the alert comes after it instead of replacing
it.

An alert goes away again when everyone in it left, when you join that
channel, or when you take its people off the list.

When it stays quiet:

- **You are in that channel already**, on this device or another one: no
  alert. [Hear who joined or left](#hear-who-joined-or-left) can tell you
  about your own call.
- **Do Not Disturb**: no alert, and none later.
- **Streamer mode** with **Disable notifications**: no alert, and none
  later. If streamer mode only hides personal information, the alert says
  "Someone you follow is in voice", without any name.
- **Game mode**: the alert waits and shows after the match if they are
  still on. Turn on **Also during Game mode** to get it right away.
- **A channel or community you [made quiet](#quiet-one-chat-while-you-play)**:
  the alert waits and shows when the quiet ends, if they are still on, also
  with **Also during Game mode** on. If they move to a channel that is not
  quiet, it shows then.
- **Desktop notifications off** in Party: only the notice inside the app,
  while you are looking at it.

| Setting | Default | Platforms |
|---|---|---|
| Alert me when my squad is on | On | Desktop |
| Also during Game mode | Off | Desktop |
| The list: up to 25 people and 10 voice channels | Empty | Desktop |

The list belongs to your account on this device. It is not synced, and
nobody is told that they are on it. **Reset to defaults** resets the two
switches and keeps the list.

Limits:

- Party must be running. On Windows, minimised or in the tray is fine,
  because Party [stays connected](#party-hidden-in-the-tray). On macOS
  and Linux there are no alerts once Party has been hidden for 45 seconds,
  unless you are in voice.
- For a big server you have not opened since Party started, an alert can
  come about 30 seconds late, because the server reports voice there only
  now and then.
- Muting a server or channel does not mute these alerts; untick the friend
  or channel instead.
- A friend you removed stays on the list, marked "No longer a friend", but
  gives no alert.

## Party in a narrow side column

### Narrow window

Below 720 pixels wide, communities and channels fold into a drawer. The
content fills the window and the voice controls stay at the bottom. The
channel list docks again from 760 pixels, so a window near the edge does
not flip back and forth. While the list is folded, the channels button
next to mute and deafen shows your mentions and unread messages as
"@ 3". The drawer closes on Escape, a click outside it, or picking a
channel or DM. The window can be as narrow as 400 pixels.

You can also fold the list in a wide window.

Where: **Settings > Gaming > Narrow window > Hide the channel list**.
Default off. Desktop.

Key: **Show or hide the channel list**, default `Ctrl+\`.

### Voice page in a narrow window

When the voice page is narrower than 600 pixels, the people in the call
are listed in a column of compact tiles you scroll through, one or two
across. Talking rings and names stay on every tile; they no longer fade
out with the control bar, and each name sits below the avatar so it never
hides the talking ring. A pinned person, the person you focused, or a
screen share you are watching sits full width above the list at 16:9.
The control bar (mute, deafen, camera, share, disconnect) has its own row
below the list, never fades and never covers anyone. The chat and full
screen buttons sit beside it, stacked when they do not fit side by side.
Voice chat covers the whole page instead of squeezing the call into a
sliver; close it to get back to the call, which keeps running underneath,
and the keyboard focus goes back to the chat button. The header fits the
page by folding its buttons (see Channel header in a narrow window below),
so nothing sits past its edge. With that setting off, or while you are
using touch input, the header keeps its normal width in a very narrow window as before: a fade at its edge shows
there are more buttons, and the mouse wheel over the header scrolls to
them. If the window is too short for the header, a
row of people and the control bar together, the whole page scrolls instead
of cutting anything off.

From 640 pixels the page goes back to the normal stage. Between 600 and
640 pixels it keeps whichever layout it had, so dragging the window edge
there does not flip the layout back and forth.

Where: **Settings > Gaming > Narrow window > Compact voice page**.
Default on. Desktop.

Turning it off restores the normal stage exactly.

### Short window

In a call with the channel list folded, a short window folds the voice
panel at the bottom into one row: the channels button, the link-quality
icon (or the reconnecting arrows while a dropped call is restored), the
"Am I transmitting?" chip (Live, Talking, Push to talk, Mic not working and
so on; while joining or reconnecting, the call's status instead), then
mute, deafen, disconnect and an Expand arrow. Click the chip to jump to the
call. The call gets the height the full panel used. Mute and deafen show
once, with the same icons, tooltips and keys as always, including the lock
when a moderator muted you. Disconnect keeps a wider gap on both sides, so
a hurried click meant for deafen or Expand does not end the call.

It appears when the window is shorter than about 520 pixels, sooner with
larger text (the height counts as smaller at 150% or 200% text). The full
panel comes back from 560 pixels, so a window dragged around 520 pixels
does not flip back and forth. A failed connection and the time outside a
call keep the full panel, with its retry and rejoin buttons.

Expand brings back the full panel for the rest of the call; Show less,
above the channels button, folds it again. The next call starts folded.
Camera, screen share, noise suppression, your account and the settings
gear are behind Expand; the settings key still works.

Where: **Settings > Gaming > Narrow window > Compact voice panel in short windows**. Default on. Desktop.

The switch only acts while the channel list is folded into a drawer (a
narrow window, or Hide the channel list at any width). It changes nothing
while the list is docked, or on phones and tablets.

Turning it off restores the full panel exactly.

### Channel header in a narrow window

The bar at the top of a chat holds the channel name and its buttons. In a
narrow window, or beside the docked channel list, the buttons no longer
push the name away or get cut off at the edge. First the search field
turns into a Search button. If that is still not enough, the least used
buttons move into a **More channel actions** button (three dots) at the
end, in this order: new group, add friends, follow, favourite, thread
buttons, notification settings, inbox, pins, members, search. The call
buttons in a DM stay out longest, and the update button never moves.

Each menu item has the button's own name, works the same way, is greyed
out when the button would be, and shows the same shortcut. Pins,
notification settings, the inbox and the thread list open below the More
button. A dot on More, and its name for screen readers, tell you when
something inside is unread, such as new pins. The channel name keeps at
least 96 pixels, more with larger text.

Pressing Search, or the search shortcut, opens the search field across
the whole header with a **Close search** button beside it. Escape first
clears the search, then closes the field and puts the keyboard focus back
on Search. Where the results and the chat do not fit side by side, the
results cover the chat until you pick one or close the search with their
own **Close search** button or Escape. In a call, where they would cover
the header as well, they come with their own search field at the top and
the call controls (mute, deafen, disconnect and the rest) at the bottom;
the call page keeps running underneath. In a very low window the controls
make room for the results and are back when you close the search. If you make
the window narrower in the middle of a search, the
field opens across the header with your text; widen it again and the
field goes back in place, text and all.

Where: **Settings > Gaming > Channel header > Fold header buttons into a
menu**. Default on. Desktop. Off restores the normal header exactly. With
it on, a header that has room for every button looks and works exactly as
before; the fold only acts where the buttons would not fit.

The favourite star's hide-favourites menu (right-click or long press) is
not available while the star is in the More menu; the star itself is.
The fold works with a mouse and keyboard; with touch input the header
keeps its normal layout.

### Keep Party on top

Keeps Party's window above other windows, such as a windowed or borderless
game. Exclusive full-screen games still cover it. The pin button in the
title bar does the same.

Where: **Settings > Gaming > Window > Keep Party on top of other windows**.
Default off. Desktop.

### Readability for long sessions

| Setting | Default | What it does |
|---|---|---|
| Color contrast: "Standard (recommended)", "High" or "Theme colors as designed" | Standard | Standard lifts text and status colours that are too faint to read. High makes text stronger for small, distant or dim screens. While your system's high contrast setting is on, Standard works like High. |
| Softer white text | Off | Dims the brightest text in dark themes to reduce glare. |
| Make dark name colors readable | On | Lightens or darkens role colours that are hard to read on your theme, keeping the hue. |
| Show unread, open and mentioned with shapes, not only color | On | A message that mentions you gets a thicker bar than a jumped-to message, the open channel gets an outline (desktop and web only), and unread channels are bold on desktop as well as touch. |

A message with one of your [highlight words](#highlight-words) gets the
same bar and tint as a mention.

The shape cues change how upstream draws these rows; turning the switch off
restores them exactly.

Where: **Settings > Gaming > Readability**. All platforms.

Reduced motion: on Windows, Party now follows **Settings > Accessibility >
Visual effects > Animation effects** while "Sync reduced motion setting
with system" is on, which is the default. Before, that row said it
followed the system but Windows never reported the switch, so Party kept
animating. A change in Windows applies the next time Party is focused.
macOS reports nothing, so Mac players use the manual "Reduce motion"
switch. For reduced motion all the time, whatever Windows says, turn Sync
off and "Reduce motion" on in **Settings > Accessibility**.

## Party hidden in the tray

On Windows, Party stays connected to the server while it is minimised or in
the tray, in voice or not, also when it started with the computer and you
have not opened it yet. Calls ring, messages and
[squad alerts](#tell-me-when-my-squad-is-on) arrive, and the badge counts.
When you leave the PC, [the phone gets the pings](#away-from-the-pc-the-phone-gets-the-pings).

Party's background work keeps running while it is hidden: the
taskbar unread badge, the voice-activity microphone check, the tray and
taskbar voice marks, the call ring and taskbar flash, and the push-to-talk
and connection sounds. Only what you cannot see is paused.

On macOS and Linux, outside voice, Party disconnects from the server 45
seconds after you minimise it or send it to the tray. From then on new
messages, mentions and calls do not reach this computer until you open Party
again, which catches up; your phone gets them meanwhile. Party cannot tell
there yet that you left the computer, so staying connected would keep the
pings off your phone.

### Save resources while minimized

When Party is in the tray or minimized, it stops animations, pauses camera
and screen-share video you are not seeing, stops polling call statistics
and lets the display sleep. Voice and stream audio keep working. After 5
minutes hidden, outside voice, Party also frees memory once. A window left
open on another monitor is not affected. The voice connection quality
reading (see "Is it my connection?") stops while Party is hidden too. For
a Party that is open underneath a game, see
[Video under a full-screen game](#video-under-a-full-screen-game).

Where: **Settings > Gaming > In the background > Save resources while Party
is minimized**. Default on. Desktop.

### Voice state on the taskbar and tray

The tray icon and the taskbar button get a small mark when you are muted,
deafened, reconnecting or disconnected. Being in voice with an open
microphone has no mark, so a mark always means "check this". The window
title and the tray tooltip add your voice state and Game mode, for example
"Party (Muted)". A call that was lost and not restored keeps the
"Disconnected from voice" mark until you rejoin or dismiss the error.

Turn it off if you show your taskbar or the window title on stream. With
it off, the window title is only the product name, without voice state or
Game mode. Game mode still shows in the tray tooltip and the tray menu.

Where: **Settings > Gaming > Taskbar and tray > Show voice state on the
taskbar and tray**. Default on. Desktop; the taskbar button mark is
Windows only.

## After a crash or a disconnect

### Rejoin your last voice channel

Whenever you are not in voice, the user area offers "Rejoin #channel" for
the last server voice channel you were in. This includes right after you
leave on purpose, and after a restart. The offer lasts 7 days from when
you connected to that channel. **Dismiss** hides it until you next join a
channel. Direct calls are not offered.

If you click a voice channel or rejoin before Party has connected to the
server, the join waits instead of failing: "Joining #channel when
connected…", with Cancel. It waits up to 20 seconds for the connection and
then 10 seconds for the server. If that runs out, Party says so.

| Setting | Default | Platforms |
|---|---|---|
| Rejoin my last voice channel when I open Party | Off | Desktop |

It does not run when Party starts with your computer, or if you were last
in voice more than 7 days ago. If it cannot connect in time, it gives up
without an error dialog and the offer stays.

Where: **Settings > Gaming > Rejoin voice**. Key: **Rejoin last voice
channel**, no default key. Once you bind it, it works while a game has
focus on Windows, as long as **System-wide voice keys** is on (the
default).

If a key press while a game has focus would need a prompt (the
peer-to-peer agreement, "channel full", or the choice of device), Party
does not open it behind the game. It plays the disconnect sound, cancels
the join and keeps the offer; a notice with **Rejoin** waits in Party's
window for when you next switch to it. A click in Party always shows every
prompt. **Switch voice channel** pressed behind a game does the same when the
channel needs the peer-to-peer agreement.

## Catching up after a match

### What waited

When Game mode turns off, one line says what waited, for example "While in
Game mode: 2 DMs · 1 mention · 14 other messages", with a **Show mentions**
button. It appears the next time you look at Party, makes no sound and
goes away after 10 seconds. Messages with one of your
[highlight words](#highlight-words) count as mentions here. **Show
mentions** opens the server's Mentions inbox, which does not list them, so
when only highlight words waited the button reads **Show message** and
opens the first of them instead. Chats you made quiet are not in this
line; they [report on their own](#quiet-one-chat-while-you-play). Nor are
messages in your voice channel's chat that you could hear, mentions of you
included: they did not wait.

Party shows one line at a time. When several want the moment after a match,
such as this one, a reminder and a squad alert, they come one after the
other and none replaces another.

Where: **Settings > Gaming > After Game mode > Show what waited for me**.
Default on. Desktop.

### Remind me about a message

Right-click a message and choose **Remind me** to come back to it later:

- **When I stop playing**, offered while Party detects a full-screen game,
  or right after you switched from one to Party.
- **In 30 minutes** or **In 2 hours**.
- **Tomorrow at 10:00**. Before 04:00 it is the same day's 10:00.

When it is due, one quiet line says so, with **Show message**, which opens
the chat at that message. If Party is not the window in front, it is a
silent system notification instead. There is no sound, and no notification
while Party detects a full-screen game, or in the 30 seconds after, so a
short Alt-Tab does not bring one up. Game mode, Do Not Disturb, Windows
quiet hours, notifications you turned off and streamer mode's "Disable
notifications" also hold it back. A reminder that was held comes as a silent
notification when that ends, or as a line in Party if you look there first.
Several due at once share one notice.

**When I stop playing** means that the full-screen game is no longer in
front, for 30 seconds, so a short Alt-Tab does not count. If you close the
game and go straight to Party, it can take about a minute and a half. That
also means that if you play on, then stay in Party for more than about a
minute and a half, for example to read chat in a queue, the reminder comes
although the game still runs: Party can no longer see the game then and
treats it as ended. If Party never sees the game end, the reminder comes
after 3 hours, but never during a detected game. Party cannot see a match
end while the game stays open, for example in the lobby.

**Message reminders** above your bookmarks, or **Settings > Gaming >
Message reminders**, lists them, with **Open** and **Cancel reminder** for
each, and **Undo** after you cancel one. You can have 25 at a time. One you
were told about stays in the list for 7 days, until you open or cancel it.
If the message is deleted, its reminder goes too.

A message with a time in it also offers a reminder before that time, such as
**Remind me 10 min before**. Those are separate: they are listed under
**Settings > Gaming > Planning a session** (see
[Reminders](#reminders-desktop)).

Only message and channel ids and times are stored, on this device, for each
account, and signing out deletes them. Nothing is sent to the server, so
Party must be running, in the tray is enough; a reminder that came due while
it was closed shows at the next start.

Platforms: Desktop. **When I stop playing** is Windows only and needs **Turn
on when a full-screen game is running**. Phones are not covered.

### People you played with

**Recent squad** lists the people you were in a voice call with, so you can
add or message someone after the match even if you never exchanged names.
Open it with the clock button at the top of the Friends page on a computer,
or from **Recent squad** on the **Add friend** page, which is also how you
reach it on a phone.

Party remembers one entry per person: their name, the channel, how long you
were in the call together and when you last were. It keeps only the most
recent call with each person, up to 100 people, for 30 days. Calls in
community channels, group conversations and direct calls all count.

- Someone appears after 60 seconds together in the same call. Time while
  Party is reconnecting does not count, and coming back to the same channel
  within 10 minutes continues the same entry.
- Nothing about what was said or played is recorded: no messages, audio,
  game or people you were not in a call with. Bots are left out.
- People you blocked are never added, and blocking someone removes them.

For each person you can:

- **Add friend**, or accept their request if they sent one first.
- **Message** them, which opens your direct conversation.
- **Invite to my call**, under **More actions**, while you are in a
  community voice channel you may invite people to and they are not in it.
  It sends them a direct message with an invite link that works once and
  runs out after an hour. It does not ring them.
- **Remove from list**, also under **More actions**. Someone you remove
  stays off the list for the rest of the call you are in, also when you
  step into another channel and come back within 10 minutes.

Each row says when you last were in a call together, for how long and
where, or **In your call now**. While the list is open the rows keep their
places: people who join your call meanwhile are added at the bottom, and
the newest-first order is back the next time you open it.

Selecting the person opens their profile. Whether someone who is not a
friend can get your message or request depends on their privacy settings.

**Clear list** empties it, in the list and in the settings. Switching the
feature off hides the list and stops adding people, but does not delete
the people already saved; use **Clear list** for that. The list stays on
this device: it is not sent to the server or to your other devices. Party
deletes it when you sign out or remove the account from this device, and
keeps it when your session merely expires.

Where: **Settings > Gaming > Recent squad > Remember people from my calls**.
Default on. All platforms.

### Messages stay unread

Messages that arrive while Party is minimised or in the tray stay unread
until you come back, and the "NEW" line marks the first one. Coming back
for under half a second, for example while Alt-Tabbing past Party, does not
mark them read.

While a full-screen game that Party detected (see
[Full-screen game detection](#full-screen-game-detection)) is on the same
monitor as Party, or overlaps Party's window, messages also stay unread:
Windows says Party is on screen, but the game hides it. With Party wholly
on another monitor beside the game, you can see it, so the switch below
decides, as for any other window. When Windows cannot tell where Party is,
messages stay unread.

Optionally, messages that arrive while a game or another window has focus
also stay unread, even when you can see them on another monitor.

Where: **Settings > Gaming > Unread messages > Keep messages unread while
another window has focus**. Default off. Desktop. The hold while minimised
or in the tray is always on.

### Jump through mentions

| Key | Default | What it does |
|---|---|---|
| Previous mention in channel | Alt+PageUp | Jumps to the previous loaded mention of you. |
| Next mention in channel | Alt+PageDown | Jumps to the next loaded mention of you. |
| Jump to present | Shift+PageDown | Back to the newest messages. Works when the message box is empty. |

The jump-to-bottom button shows "@" and the number of unread mentions
below you. When there is no further mention in what is loaded, a short
message says "No older mentions loaded" or "No newer mentions loaded".

The keys also stop at messages with one of your
[highlight words](#highlight-words). The "@" badge does not count them: it
shows the server's count of real mentions.

Desktop keys; the badge shows on all platforms.

### Quick switcher (Ctrl+K)

With nothing typed, the quick switcher opens with short sections, in this
order:

1. **Mentions**: channels and DMs with unread mentions of you, most first.
2. **Voice with people in it**: busiest first.
3. **Your recent voice**: the voice channels you joined last.
4. **Recent and unread**: the standard list, without anything already
   shown above.

Neither voice section lists the channel you are already in.

Typed searches, and "!" voice searches, put voice channels with people in
them and your recent voice channels first, and put channels and threads
that mention you first among text channels.

Voice rows show a people icon and how many people are in the channel. Like
the channel list, the count includes you. The channel you are in also shows
a speaker icon and **Connected**.

**Ctrl+Enter** on a voice row joins it. It still asks first when **Confirm
before joining voice channels** is on. While the results include voice
channels, a line under the switcher says "Ctrl+Enter joins the selected
voice channel". If you cannot join (no permission, the channel is full),
the switcher stays open and that line shows "Can't join ... right now" with
a warning icon until you move the selection or type; a screen reader also
announces it. Plain Enter is unchanged and still follows the double-click
preference. On the voice channel you are already in, Ctrl+Enter opens it.
If a call rings meanwhile, Ctrl+Enter on a voice row does only this and the
call keeps ringing; on any other row it answers the call.

A screen reader hears each row as you move with the arrow keys or
Ctrl+N/Ctrl+P: name, community, kind of channel, mentions or unread, people
in voice, and "Ctrl+Enter to join" on voice rows ("you are in this
channel" on the one you are in). Names of the people in a channel are
never read. Shortly after you stop typing, it hears how many
results there are.

Recent voice channels are kept per account on this device and survive a
restart.

Where: **Settings > Gaming > Quick switcher > Put mentions and busy voice
channels first**. Default on. Off brings back the standard order exactly.
The sections and the ranking apply on phones too; the keys, the people
count, the join hint and the screen reader labels are on the desktop
switcher. The setting does not change Ctrl+Enter, the labels or the count.

### Text-to-speech for DMs and mentions

**Settings > Notifications > Text-to-speech notifications > Automatic
message narration** has the option "DMs and mentions only": it reads
direct messages and messages that mention you by name, in any channel.
Messages with one of your [highlight words](#highlight-words) are read too.
They are read one after the other; when many arrive at once, only the three
newest wait behind the one being read. Messages sent silently, such as a
[ready check](#ready-check), are not read, here or with "Every channel".
Do Not Disturb turns text-to-speech off, and streamer mode's "Disable all
sound effects" blocks it. Messages are not read aloud on Windows or Linux:
the speech engine Party uses for them does not exist there.

### Highlight words

Add words that should count as a mention of you: your in-game name, a role
such as "tank", or a clan tag such as "[KRT]". When someone else's message
has one of them, Party treats it on this device like a message that
mentions you by name:

- Game mode treats it like an @mention: it gets through when mentions are
  let through, and "What waited" counts it as a mention when it is held.
- It alerts in a channel, community or group DM you
  [made quiet](#quiet-one-chat-while-you-play), unless **Let mentions of me
  through** is off. A quiet DM stays quiet.
- It plays the mention sound, and a channel set to "Only @mentions" shows
  a desktop notification and plays a sound for it.
- With one notification per channel, it shows the banner again.
- "DMs and mentions only" text-to-speech reads it.
- Alt+PageUp and Alt+PageDown stop at it.
- Its row is highlighted like a mention, with the same wider start bar.

What counts: the whole word or phrase, in any letter case. "tank" matches
"Tank!" and "(TANK)" but not "tanks" or "stank". A tag that starts or ends
with punctuation, like "[KRT]", also matches next to letters. Words inside
code, spoilers, links and mention tokens do not count; the visible text of
a link, quoted text and italic or underlined text ("_tank_", "__tank__")
do. An underscore between letters is part of the word, so "tank" does not
match "tank_main". Your own messages never count. Letter case
follows simple Unicode rules: "É" matches "é", but German "ß" does not
match "SS", and the Turkish dotted and dotless i do not match a plain "i".
In Chinese or Japanese, a word counts only next to a space or punctuation.

Where: **Settings > Gaming > Highlight words**. Up to 25 words, 2 to 32
characters each. Default: none, and with no words nothing changes. All
platforms.

Limits:

- The list stays on this device. Your other devices do not share it.
- The "@" badge, unread mention counts and the quick switcher's Mentions
  section are the server's and do not count highlight words.
- Push notifications to a phone, and Android's "Party mentions"
  notification sound, are decided by the server or by the notification
  text, so highlight words do not change them.
- Alerts are checked when a message arrives: editing it later does not
  alert again. The row highlight follows the message's current text.
- "What waited" counts highlight words as mentions, but the server's
  Mentions inbox does not list them (see [What waited](#what-waited)).

## Sharing screenshots

If a picture you paste, drop or pick is over the server's upload limit,
Party offers to make a smaller copy instead of only showing an error. One
dialog lists each picture with both sizes, for example "3840 × 2160, 31 MB
→ 3840 × 2160, 6.2 MB". Press Enter or **Attach smaller copy** to attach
it; Esc or **Cancel** attaches nothing. Nothing is attached until you
choose, and the original file is never changed.

- **You will rarely see this on a server with a high limit.** It helps
  where the limit is low, such as the default 25 MB.
- **What is made**: an ordinary picture becomes a JPEG; one with
  see-through parts stays a PNG and keeps them. Quality drops first, in
  three small steps, and only then the picture gets smaller, so text in it
  stays readable as long as possible.
- **What can be made smaller**: PNG, JPEG and BMP pictures, up to 64 MB. On
  desktop the cap is 40 megapixels, on Android 16; an ordinary
  (non-progressive) JPEG may have up to 64 and is then read at a reduced
  size. Videos, animated pictures, WebP, HEIC and HDR pictures are never
  converted.
- **Several files at once**: on many servers the files you add together
  must also fit the limit. Then Party offers smaller copies even when each
  file is under it, and the dialog says the total is over. Files that
  already fit are attached as they are. A file that is too large and cannot be made smaller is left out,
  and the dialog says so. If nothing you added can be made smaller, you
  get the standard error.
- **Damaged pictures**: a file that was cut off, for example one still being
  saved, is left out as unreadable. So is a JPEG without its end marker,
  which a few phones write. A JPEG whose header claims more rows than it
  holds is not noticed; its copy has the same blank area at the bottom.
- **Location and camera details** are not in the smaller copy. Pictures
  that already fit are sent as they are, with whatever details they have.
- **Shift+drop** sends at once only if you still hold Shift when you
  confirm. Otherwise the smaller copy waits in the message box.
- Sharing to Party from another app shows the standard error, as before.

Making the copy uses one processor core and stops as soon as you cancel or
switch account. It gives up after 90 seconds for one picture.

Where: **Settings > Gaming > Sharing screenshots > Offer a smaller copy**.
Default on, which differs from the standard behaviour: you get a question
where there was an error. Off brings back the standard error. All
platforms.

## Plan a session across time zones

"Tonight at 9" is a different hour for a friend two zones away. Party can
put a real time in the message instead: everyone reads it in their own
time zone and clock format, with how long it is until then.

### Put a time in a message

- Press **+** in the message box and choose **Insert a time**. On a phone,
  press **+** and then the clock button beside Photos and Files. Pick a
  quick choice such as **Tonight, 20:00**, or a day in the next two weeks
  and a time. "21:30", "9pm" and "2130" all work. A bare "9" is asked
  about rather than guessed, and so is "9:30" if you use the 12-hour
  clock. The window shows the full date before you
  press **Insert** (or Enter).
- Or type it. When you write a time in words, a line above the message box
  shows what it means, with **Use this time** and an X. Your text only
  changes when you press the button; Enter still sends what you typed. Tab
  and Shift+Tab reach both buttons.

Words Party recognises:

- "tonight at 9", "tonight 21:30", "today 20:30", "tomorrow 8pm",
  "8pm tomorrow".
- "fri 20:30", "Friday at 9pm": the next one, today included while the
  time is still ahead.
- "in 30 min", "in 2 hours", "in 1h30m", up to 48 hours.

These words are English. Weekday names also work in the language Party is
set to. Anything unclear is left alone, such as "tomorrow at 8" without am
or pm, a price or a score, a time that has passed, and text in code,
spoilers or links. The line stays away in a very short window, while a
slash command or a voice message is open, and after you dismissed the same
words.

Where: **Settings > Gaming > Planning a session > Suggest a time when I
type one**. Default: on. All platforms. **Insert a time** is always there.

When clocks change on the day you pick, a time that is skipped moves on by
the change and the window says so. A time that happens twice means the
first one.

### Reminders (desktop)

Open the menu of a message with a time in it and choose **Remind me 10 min
before**. Under ten minutes away it is **Remind me when it starts**. A
message with several times has **Remind me before a time...**, with a switch
for each. The
notice that confirms it has **Undo**.

How a reminder reaches you:

- Party is not in front: one system notification, with one short sound.
  Pressing it opens the message. Party never comes to the front by itself.
- Party is in front: a line in the window for ten seconds, with **Show
  message** and no sound. It waits for another line to go first.
- You also see that line the next time you look at Party after a
  notification, until five minutes after the start, because Windows may
  have kept the notification behind a game.
- It could not reach you until five minutes after the start, because a
  quiet mode held it all that time or the PC was asleep: "You missed 1
  reminder" the next time you look, with **Show message** for the (first)
  session you missed. It then leaves the list.

Quiet modes apply as they do to a direct message:

| Mode | A reminder |
| --- | --- |
| Do Not Disturb, or notifications off | Waits for you to look at Party, until five minutes after the start |
| Game mode, letting DMs and mentions through | Notifies, with its sound |
| Game mode, calls only | Waits for you to look at Party, until five minutes after the start |
| Streamer mode | Notifies with the time only, no channel or name; silent while sounds are off. Waits if its breakthrough is off |

One that is held until then becomes "You missed 1 reminder". If the mode
ends earlier, the reminder notifies at that moment.

Cancel one from the same message menu, or under **Settings > Gaming >
Planning a session**, which lists them all with **Cancel all reminders**.

Limits:

- Party must be running and signed in to the account you set the reminder
  in. In the tray is fine. A PC that is off or asleep is not woken.
- Reminders stay on this device, up to 50 per account. Phones do not have
  them. **Reset to defaults** turns the suggestion switch back on and
  leaves reminders alone.
- A reminder keeps the time the message had. Editing or deleting the
  message does not change it.
- Only times within a year are offered, and the first five of a message.

## Sending messages when the connection drops

A message you send while the network blips stays in the chat, dimmed, with
a line under it that says what it is waiting for:

- **Waiting for connection. Sends when you're back online.** Party has
  lost its connection. The message goes out on its own as soon as the
  connection is back.
- **Connection dropped. Trying again…** The send failed on a dropped
  connection while Party still looked connected. Party sends it again on
  its own, up to 3 times, waiting about 2, 4 and 8 seconds (about 15
  seconds in all). Each try uses the same message ID, so the server can
  drop a copy it already has. The line stays the same while a try is on
  its way, so it does not flicker between the two messages. If you switch
  to another channel while a try is waiting, it goes out when you come
  back; a try that was already on its way and fails after you left shows
  the message as failed, with one short notice.

Each line has its own icon (a crossed-out Wi-Fi symbol, or circling
arrows), so it does not depend on colour, and a screen reader hears it
when it changes. If the last try also fails, the message shows as failed
with one short notice instead of an error dialog over your game. A failed
message keeps **Retry**, **Delete** and **Copy text**.

Where: **Settings > Gaming > Sending messages > Resend messages after a
network blip**. Default on. Off brings back the standard behaviour: the
message fails at once and an error dialog opens. Errors that are not a
dropped connection (no permission, slowmode, rate limits, server errors)
are never retried this way and keep their standard messages. All
platforms.

Typed text is not lost when Party refuses to send it. If a message is not
sent because the channel or your permissions are still loading (often
just after a reconnect), slowmode is active, or you cannot post there, the
text goes back into the message box with the reply you had open, unless
you have already typed something new. If you have switched channel, both
wait there as your draft. A sticker you picked is not put back.
This is not behind the switch.

Messages with attachments keep their own upload retry and are not resent
this way.

## Moving to a new PC

**Settings > Gaming > Back up and move** saves your Gaming settings to a
file and loads them again, after a Windows reinstall or on another device.
It is the last section before **Reset to defaults**. It has no keys, uses
no network, and works on all platforms.

**Save to a file** writes a readable JSON file named
`party-settings-YYYY-MM-DD.json`. It holds:

- the settings of every Gaming section shown on this device, including
  those still at their default, so the other PC ends up the same;
- your highlight words, your quick messages, the apps you never show and
  the names you gave apps. Anyone who opens the file can read them;
- on desktop, the switch that pauses GIFs and animated images while Party
  is not focused.

It does not hold sign-in data, or anything that names an account, server,
channel or device. It also leaves out shortcuts, voice device settings,
window size and position, streamer mode, the theme, whether Game mode is
on right now, the list of apps Party has seen, your recent squad, your
session reminders and [message reminders](#remind-me-about-a-message), the
chats that are [quiet](#quiet-one-chat-while-you-play) right now, your
[screen share choice](#share-your-screen-without-losing-frames), your saved
team lists, and the friends and voice channels you get
[squad alerts](#tell-me-when-my-squad-is-on) for: pick those again on the new
PC.

**Load from a file** first shows what would change, section by section,
with the value now and after loading. Nothing changes until you press
**Apply**. Untick a section to keep it as it is. Settings that are not in
the file stay as they are.

- Some sections start unticked, with the reason beside them: the ones that
  change what friends see about the game you play, let keys or mouse
  buttons work while another app is in front, change where your quick
  message keys send, or make Party join voice when it opens. Turning such a
  setting off needs no extra look.
- A ticked list, such as highlight words, replaces the one you have. The
  two are not merged.
- **Quick messages come back without their keys**, because the file holds
  no shortcuts: put them on keys again in **Quick messages**. If a message
  in the file is already in your list, word for word, it keeps the key it
  has here. A key whose message is not in the file sends nothing until you
  pick another message for it. The preview lists every message.
- The file does not name the channel you picked for quick message keys. If
  **Keys send to** loads as **A channel I pick** and you have not picked
  one here, the keys send nothing until you do.
- Only sections this device shows are saved and loaded. A file from a phone
  does not touch the desktop sections, and the preview says how many
  settings in a file are not used here.
- Values that are not valid are left out, and the preview counts them. A
  file larger than 256 KB, or one made by a newer Party, is refused.

What you apply works at once, without a restart. **Undo** on the notice, or
**Undo last load** in the section, puts the old values back. A setting you
changed yourself after loading keeps your change. The undo lasts until you
use it, load another file or close Party.

If the file window never opens, **Stop waiting** makes the buttons usable
again.

## Needs a check on real hardware

These features have unit and widget tests, and CI compiles a Windows debug
build. None of the items below has been run on a real device with a real
game. They need a check before anyone relies on them:

- **Pre-match check**: whether the microphone test gives level readings
  outside a call on Windows, macOS, Linux and Android (without them the row
  must say "Can't tell"); whether real voices, loud rooms, quiet headsets
  and noise suppression are judged right within 4 seconds, and whether a
  headset muted by its own switch reads as silent; whether the test level
  matches the call's when the input volume is not 100%; whether the test
  plays your voice back; that the microphone-in-use sign on Windows and
  Android goes off promptly after a stop, a hidden window, joining a call or
  closing the check while the microphone is still opening, also with a
  Bluetooth headset that changes profile; whether the Android permission
  question counts as hiding the app, so that play must be pressed again;
  the test sound on the default device in and out of a call; what Windows
  returns with its microphone privacy switch off, and whether the row then
  says so; the buttons that open Windows, Android and macOS settings; the
  push-to-talk and administrator lines with a real game, and the Game mode
  line with a real full-screen game; and Narrator, NVDA and TalkBack
  reading the rows, with the layout at 125% and 150% display scaling.
- **Quiet one chat while you play**: that Party notices a borderless and an
  exclusive full-screen game and ends the quiet about 90 seconds after it
  closed; launchers that hand over to the game, games that restart
  themselves, and games with anti-cheat, which may only allow the 5-minute
  rule; a long Alt-Tab, the game on another monitor, and the PC sleeping and
  waking meanwhile; that the check every 10 seconds costs no frame time;
  that a quiet chat really gives no Windows notification, sound or speech,
  and does again afterwards; the order of the "What waited" line and this
  one after the game; Narrator and NVDA on the menu entry, the line above
  your name, the list and the closing line; that line at 125% and 150%
  display scaling in a narrow window; and the lengths of time on macOS and
  Linux.
- **Who is muted, deafened or streaming**: the name tag in the Android
  system picture-in-picture window (small, OS-sized, under the OS
  controls) and in the in-app picture-in-picture on small phones; what
  TalkBack, VoiceOver and Narrator say for a channel-list row, a call tile
  and the picture-in-picture; and whether the 12 to 16 pixel lock is
  legible on high-DPI and low-DPI screens.
- **Hear the shot caller over everyone**, in a live call with at least three
  people:
  - how it sounds on Windows, Android, iOS, macOS and Linux: no clicks or
    steps while the volume moves, on headphones and Bluetooth;
  - how long after the shot caller starts talking the others drop, on the
    voice server and in a peer-to-peer call;
  - whether 30%, the 0.12 second drop and the three return speeds feel right
    in a real fight, also with a noisy open microphone;
  - that a saved or lowered volume takes hold on the voice server when a
    person's audio arrives: someone joining while the others are lowered, and
    everyone after you undeafen;
  - whether lowering someone in a peer-to-peer call changes their speaking
    ring;
  - the CPU cost in a call of 10 to 25 people with a game running, and on a
    mid-range Android phone;
  - the ramp while Party is minimised or in the tray behind a full-screen
    game;
  - volumes back to normal after a network drop, a region move, sleep, and
    the phone app going to the background, each while others are lowered;
  - what NVDA, Narrator, TalkBack and VoiceOver say for the menu item and
    the megaphone;
  - whether the megaphone is legible at 100%, 125% and 150% scaling.
- **Share your screen without losing frames**, with a real game and a second
  person in the call:
  - what each choice costs in game FPS and frame time, on different
    processors and graphics cards, in exclusive and borderless full screen.
    Give no number before it is measured;
  - whether the Windows and macOS capture really slows to the chosen frame
    rate, and what is sent at 480p, 720p, 1080p and 1440p from 16:9,
    ultrawide and high-DPI screens;
  - changing the choice during a call on the voice server, where no automated
    test can run: quick switching, Stop during a change, closing the shared
    window during a change;
  - how long the blank is when the frame rate changes and what it looks like,
    on the voice server and in a direct call; that viewers keep watching
    afterwards and the stream's sound comes back;
  - that two choices with the same frame rate switch without a gap;
  - whether Sharp text stays readable and Smooth game stays fluid on a weak
    upload;
  - whether 480p is good enough to follow a game on a server limited to 720p;
  - the server's limits with real accounts, with and without higher video
    quality;
  - Narrator, NVDA and VoiceOver reading the four choices, and the picker at
    125% and 150% display scaling on Windows, macOS and Linux;
  - sharing from Android and iOS with Light on my PC chosen in settings, and a
    change of the choice during an iOS broadcast.
- System-wide voice keys (Windows Raw Input) with real games, including
  games with anti-cheat, and key presses sent by Stream Deck, AutoHotkey,
  Steam Input or G Hub.
- The notice for a game running as administrator, with an elevated game
  or an elevated Notepad in front while in voice with a push-to-talk key.
  A game whose anti-cheat refuses to be inspected gives no notice.
- Party run as administrator: a party:// invite or sign-in link reaches the
  running Party instead of starting a second one, and the tray icon and
  taskbar status icon come back after File Explorer restarts.
- Push-to-talk release after lock, sleep, a keyboard unplug and a lost
  key-up.
- **Mouse buttons in games**: whether the middle and side buttons reach
  Party behind borderless and exclusive full-screen games (if they do not,
  no error is shown); 1 kHz and 8 kHz mice, and the effect on frame time;
  vendor software (G Hub, Synapse) that remaps side buttons to keys, which
  then arrive as keyboard keys instead; release after a lost button-up,
  lock, sleep and a wireless receiver unplug; games with anti-cheat.
- Full-screen detection with exclusive and borderless games, multiple
  monitors, and Windows quiet hours on Windows 10 and 11.
- Which monitor a full-screen game is on, for unread messages: the game
  on monitor 1 with Party on monitor 2, and the reverse, for exclusive and
  borderless games; Party maximised on the second monitor; mixed display
  scaling; monitors left of or above the primary; Party straddling two
  monitors; Party pinned on top over a borderless game on the same
  monitor (still counts as covered); an exclusive full-screen game on
  monitor 1 over Party while another app is focused on monitor 2
  (messages must stay unread).
- **Quick messages** on keys: Windows Raw Input behind borderless and
  exclusive full-screen games, games run as administrator and games with
  anti-cheat, and the macOS listener; that recording a key and holding it
  sends nothing; that a send, its sound and its line never take focus or
  minimise an exclusive full-screen game; whether the two sounds are heard
  and told apart over a game; that typing @, € or ę with AltGr on a real
  German or Polish layout sends nothing, in Party and in a browser, and
  that Ctrl and the left Alt key still send; keys
  sent by Stream Deck, G Hub or AutoHotkey; Narrator, NVDA and TalkBack on
  the list and the settings; the button beside a real phone keyboard; and,
  against a live server, that a neutralised ping notifies nobody, that a
  voice channel's chat accepts the message, and that a repeated send after
  a real network drop shows once.
- The Windows call notification while a game runs with Focus Assist on.
- The taskbar flash, the taskbar button mark and the tray icon marks.
- Starting with the computer without taking focus, and the first restore
  opening maximised.
- Keep Party on top beside windowed and borderless games.
- Away reporting from Windows idle time, including controller-only play
  in a borderless and an exclusive full-screen game for longer than the
  timeout.
- Headset and Bluetooth unplug and replug during a call on Windows, and
  the Android paused-microphone banner.
- Default output on Windows 10 and 11: an explicit device, then Default,
  during a call; changing the default in the sound tray during a call; a
  USB headset that becomes the default when plugged in, then unplugged back
  to the speakers; a Bluetooth headset connecting and disconnecting;
  reconnect while on Default; starting the mic test with Default set; app
  exit with no crash.
- Party minimised and in the tray on Windows for an evening, outside voice: a
  call rings and a message arrives after an hour, also when Party started
  with the computer (minimised, and with "start minimised" on) and was never
  opened; the phone gets the pings after you leave the PC; memory, CPU and
  battery use; and the connection after sleep and a network change
- Save resources while minimized: display sleep, paused video and memory
  use over a long session.
- **Video under a full-screen game**: that Party counts as covered under
  exclusive and borderless games when maximised, snapped and restored, at
  100%, 125%, 150% and mixed display scaling, with monitors left of or
  above the primary; that a Party straddling two monitors, on the second
  monitor or pinned on top is never paused; how much download, video
  decoding and ping it really saves; how long the picture takes to come
  back over the voice server and in peer-to-peer calls, also after many
  Alt-Tabs; stream sound without a gap through the pause, the return and a
  stream restarted during the match, and the same while Party is
  minimized; a reconnect during a pause (voice and stream sound return,
  video only when you see Party); an OBS window capture of Party;
  partly transparent full-screen overlays (NVIDIA, Steam, snipping tools)
  and a full-screen browser video in front of Party, which may pause video
  that is still partly visible; and Narrator and NVDA reading the note and
  the "Keep playing under a game" item, with the note legible at 125% and
  150%.
- The narrow window at 400 to 720 pixels with 125% and 150% display scaling
  and app zoom. On the voice page there: live camera and screen-share
  video in the people list and in the tile on top (size, frame cost, and
  whether video quality follows the smaller tiles), dragging the window
  across 600 to 640 pixels during a live call without an audible or
  visible glitch, the full screen button from a narrow window and back,
  and Narrator reading the people list and the call controls. The compact
  voice row at 400x420 with 125% and 150% display scaling: that it lines
  up with the channels button and the custom title bar, Narrator reading
  the row, the jump to the call, Expand and Show less (and focus moving
  between them), and whether the voice page still scrolls as a whole
  there with real people in the call.
- **Channel header in a narrow window**: Narrator and NVDA reading the
  More channel actions button, its "something unread" name and the menu;
  the pins, notification settings, inbox and thread list popouts opened
  from More at 125% and 150% display scaling, with app zoom, and on a
  second monitor; dragging the window edge back and forth across the
  points where buttons fold, including in the middle of a search; and how
  the header sits over the custom title bar's drag area.
- Readability colours with Windows High Contrast on.
- The Windows "Animation effects" switch being picked up when Party is
  focused again, on Windows 10 and 11 (x64 and arm64).
- Calm motion with a real full-screen game, including a game on a second
  monitor beside Party, and that it turns off when the game closes.
- **Show what you're playing**: the names Windows reports for Steam games,
  Game Pass and other Windows Store games (under WindowsApps, usually
  without a product name), games protected by anti-cheat (which may refuse
  to be inspected, so nothing is shown) and exclusive full-screen games;
  how soon a friend's client shows the status and clears it; the restore of
  a status with an emoji and an expiry; and the server's content check with
  an unusual game name.
- Phone notification sounds on Android: the Party channels and their names
  in system settings, the sounds in the foreground and in the background,
  the sounds kept in a release build, an upgrade keeping the standard
  channels and your changes to them, existing channel customisations
  carried over (a standard channel you turned off, lowered, silenced or
  gave another sound keeps DMs or mentions there), Do Not Disturb and
  vibration, and mentions recognised in real notification text.
- Two accounts in one channel on an Android phone: a notification for each
  with the account's name, a reply and **Mark as read** from each, and
  notifications left by an earlier version going away once read.
- A reply from an Android or iOS notification without a connection: the
  notice with your text, what the lock screen shows of it, and a tap on it
  opening the right channel and account, also with Party closed.
- Removing a second account on an Android phone: its notifications and
  conversation shortcuts going, and those of the other account staying.
- Quick switcher announcements and row labels with NVDA and Narrator.
- **Hear who joined or left** on Windows 10 and 11: whether the Windows
  voice speaks at all, which installed voice it picks and how it reads names
  in other scripts; the pause on the first announcement, while the voice
  loads on Party's main thread, and any hitch in Party or a running game; a
  PC with no voice or no playback device; announcements one after another
  while Party is minimised or in the tray; quitting while it speaks; and
  headset and speaker setups, since it uses the Windows default output,
  including a change of that default while Party runs. CI only compiles this
  code.
- Hear who joined or left on Android during a call: which volume it follows,
  Bluetooth headsets, Party in the background, and a second speech client
  next to message reading. On macOS: that the call's sound is not disturbed.
- Hear who joined or left everywhere: whether teammates hear the voice
  through an open microphone on speakers (Party's echo cancelling may not
  cover it) and whether viewers hear it in a screen share with sound; how
  loud it is next to game and call sound at the same percentages; how real
  nicknames sound, and whether an English voice is found when the app's
  language has no translation of these sentences yet; two voices at once
  with NVDA, Narrator or TalkBack; and, with real squads in servers and in
  DM calls, how the server sends the call list after a short and a long
  connection loss, and whether 3 seconds of settling, 1.2 seconds of
  grouping joins and 2.5 seconds of waiting on leaves are right.
- **Highlight words**: a Windows notification appearing for a highlight
  word in an "Only @mentions" channel, and its banner showing again with
  one notification per channel; the mention sound through the audio
  device; the system voice reading it with "DMs and mentions only"; the
  sound on Android while Party is in front; the row highlight in light and
  dark themes; and NVDA, Narrator and TalkBack reading each word's remove
  button and announcing why a word was turned down.
- **When voice won't connect**: a firewall or VPN blocking UDP 7882 and
  TCP 7881 should give "voice audio couldn't get through" (it might give
  the 35-second time-out or "can't reach the voice server" instead); an
  expired or invalid certificate on the server should give the certificate
  sentence on Windows, Android and macOS, whose TLS stacks word the error
  differently; pulling the network should give "You're offline" before the
  join fails; and Copy details should reach the clipboard with its toast on
  each desktop platform, with the button and the sentence read correctly by
  a screen reader.
- Sending during a network blip: pull the network cable or switch Wi-Fi
  while a message is sending on Windows; sleep and resume Windows with a
  message still sending; an Android phone moving from Wi-Fi to mobile data
  mid-send; and, from a second client, that no message appears twice. The
  server's handling of a repeated message ID has not been checked against
  a live instance.
- The "Waiting for connection" and "Trying again" lines under a message
  with NVDA, Narrator and TalkBack, and under long messages.
- Ctrl+Enter join in the quick switcher with real keyboard layouts (AltGr,
  numpad Enter, IME composition), including that it never also fires the
  plain Enter action.
- Same call on two devices: the echo actually gone with a PC and a phone
  in one call; muting a remote track (volume 0) actually silencing it on
  Windows, Android and iOS; Leave there disconnecting the other device on
  Android and iOS, including what CallKit and ConnectionService do (a
  phone may rejoin on its own); the notice seen, and announced by NVDA,
  Narrator and TalkBack, while a full-screen game has focus.
- Keybind warnings: whether Windows, Xbox Game Bar, the Steam, Discord,
  NVIDIA and AMD overlays really keep or also act on the listed keys with
  their default settings; whether the shortcut recorder can capture
  Windows-key chords and Alt+Tab at all; the Shift+\` row with non-US
  layouts (German ^, French ²); the macOS rows and the Steam row on a real
  Mac; and a modifier-only push-to-talk on Ctrl opening on Ctrl+K.
- The call-screen tooltips with keys at 125% and 150% display scaling.
- **Is it my connection?**: whether each platform's WebRTC (Windows,
  Android, macOS, iOS, Linux) fills the round trip, jitter and loss Party
  reads from the microphone's sender statistics, and the candidate-pair
  round trip used when they are missing; what the values do while muted or
  with push-to-talk released; whether Good, Fair and Poor match how choppy
  voice sounds on a throttled or lossy link (for example with clumsy on
  Windows); the CPU cost of the extra statistics read every 2 seconds
  during a long session with a game running; and how often a live voice
  server updates its own rating.
- **How long you've been in the call** and **Break suggestions**: a real
  dropped call that recovers, a real voice region change and a
  peer-to-peer call becoming a standard one, all keeping the count; with
  real exclusive and borderless games on Windows, that the card stays away
  while a game is in front and appears after it closes, both when Windows
  gives focus to the desktop first and when it goes straight to Party (up
  to about a minute later), and when Game mode was paused for that game;
  sleep and resume on Windows, macOS and Linux during a call or a game
  counting as a break; the timers on an Android phone in a call with the
  screen off; no measurable cost of the label and the once-a-minute check
  beside a running game, and no ticking while Party is minimized or in the
  tray; NVDA, Narrator, VoiceOver and TalkBack reading the time once with
  the call status, and the card once without moving focus, with its
  buttons; the sidebar and the card at 125% and 150% display scaling, on a
  phone with a notch and on a foldable; and whether players find the time
  unobtrusive and the wording neutral.
- **Connection history**: whether the packet count really stands still while
  muted or with push-to-talk released on each platform, so that old loss
  values are left out; whether the voice server's ratings keep arriving
  while Party is minimized; whether the answer matches what teammates heard
  on a throttled link; one entry for a real move to another voice region,
  and one for unplugging a real headset or a Bluetooth one that drops out;
  how a call reads after the computer slept; the CPU cost during a match and
  the memory after hours; the dialog at 125% and 150% display scaling and
  with a screen reader; and copying the report on each platform.
- Any of the desktop features on macOS and Linux.
- Ready check: two or more real accounts in one call answering at once,
  changing answers and answering in the chat (the tests imitate the
  server's events, and the rule that a reaction sent without a session id
  comes back to its own device was read in the server source, not seen
  live); a friend on the web or a stock phone app reacting, a member
  without **Add reactions**, and whether the silent message really brings
  no push or sound there; a community of more than 250 members with
  another one on screen, also after the connection was lost; slow mode, a
  timed-out or unverified member, and a message that was posted although
  the reply got lost; the key in a full-screen game on Windows; how NVDA,
  Narrator, TalkBack and VoiceOver read the bar, the pressed state, the
  names, the reason on a disabled button and the two announcements, once
  each; the bar at 400 pixels with 125% and 150% scaling, on phones with a
  notch and in the full-screen call, and whether the page moving down when
  it appears is acceptable; and losing the network or Windows going to
  sleep while starting, answering or cancelling.
- Joining your friends' community: pasting an invite from the Android
  long-press clipboard and the Windows clipboard into the first-run panel
  and into the **Join community** dialog; the panel and the phone card at
  400 pixels with 125% and 150% display scaling; how TalkBack, NVDA and
  Narrator read the inline invite error; and an invite pasted into the
  sign-in server field reaching the community after a real registration or
  login on the live instance.
- **People you played with**: a real call with several people, comparing
  the list with who was there across a reconnect, a voice region change
  and a moderator moving someone; the time together after a real sleep and
  resume, and after Party is killed (up to about 5 minutes may be
  missing); a long call with Party in the background on Android, where
  the system holds timers back.
- Recent squad against the live server: which messages and friend requests
  to people who are not friends are refused and how the error reads, and
  whether the one-hour, single-use invite brings both a member and a
  non-member into that voice channel.
- Recent squad after a real sign-out and account removal: that the list is
  still gone after a restart.
- Recent squad with NVDA, Narrator, TalkBack and VoiceOver: the button, the
  row on the Add friend page, the people, their buttons and menu, the
  notices, and where focus goes after removing someone.
- The Recent squad list and its menu at 125% and 150% Windows scaling, with
  Party's own zoom, and on a small phone; and the CPU cost of recording in
  a large, busy channel with a game running.
- **Sharing screenshots**: how long a 4K, 8K or triple-monitor screenshot
  takes to shrink and whether it costs frames in a running game (the work
  is plain Dart on one core); peak memory on a low-end Windows PC near 40
  megapixels and a mid-range Android phone near 16, since those caps are
  estimates; pasting from Snipping Tool, Print Screen, Steam, Xbox Game Bar
  and NVIDIA capture, HDR included; real drag and drop, also with Shift
  held through the dialog, and the Android camera and gallery pickers;
  whether small HUD text stays readable and soft see-through edges look
  right; NVDA, Narrator and TalkBack reading the dialog, and 125% and 150%
  display scaling; and a real server accepting the smaller copy with direct
  uploads on and off.
- Teams and random picks: what Narrator, NVDA, TalkBack and VoiceOver say
  after a roll and after a post, and whether the button's own label cuts it
  off; the phone entry in a real call, with the on-screen keyboard over the
  name, roles and list fields; the dialog over a full-screen call on
  Windows and at 125% and 150% display scaling; a real post on the live
  server: that it pings nobody, looks clean in the web client and in older
  clients, that the slowmode, lost permission and dropped connection
  messages are right, and that **Try again** never posts twice; and the
  secure random source on each platform.
- Session reminders: whether Windows shows the notification with Focus
  Assist or Do Not Disturb on and behind borderless and exclusive
  full-screen games, and that the line inside Party then appears on the
  next focus; pressing the notification bringing Party to the message,
  also after switching accounts and from the notification centre after a
  restart; the sound through a real device, with streamer mode on and
  while deafened; and the notifications on macOS and Linux.
- Session reminders over time: real sleep, hibernation and resume, Modern
  Standby, and hours in the tray; what the check (at most every 30
  seconds, only while a reminder is set) costs during a game; and changing
  the Windows clock or time zone, or a real daylight saving change, while
  Party runs (Dart may keep the old zone until a restart; the reminder's
  instant is stored in UTC and is not affected).
- The time suggestion line: Narrator, NVDA and TalkBack reading the line,
  the "When?" preview and the reminder list, and whether the line
  interrupts typing; typing am and pm in the "When?" window on Android
  keyboards with the 12-hour clock; typing with an IME and with Android keyboards while
  it appears; the picker opened from the phone's attachment panel, with
  the keyboard coming back after it; and the layout at 125% and 150%
  Windows display scaling.
- **Moving to a new PC**: the Windows save and open windows appearing in
  front of Party while it is pinned on top, asking before they overwrite,
  and handling OneDrive folders and read-only places, and Stop waiting
  recovering when one fails to open; the Android picker and save screen
  with a JSON file from Downloads, Google Drive and a messaging app, and
  Party being killed while the picker is open; the macOS, iOS and Linux
  windows; a full round trip of saving, reinstalling Windows, loading and
  restarting Party; loaded settings taking effect live (voice keys and
  mouse buttons in games, always on top, contrast, phone push sounds, What
  I'm playing during a game); and Narrator, NVDA and TalkBack reading the
  preview's rows, tick boxes, reasons and errors, also at 125% and 150%
  display scaling.
- **Squad alerts on Windows 10 and 11**: whether the notification and its
  **Join** button show behind a borderless and an exclusive full-screen
  game, and with Focus Assist or Do Not Disturb on; clicking **Join** and
  the notification itself with Party minimised, in the tray (Party comes up
  and joins once) and closed (it only opens the channel); and whether an
  alert that is taken back also leaves the Action Center.
- **Squad alerts on macOS and Linux**: the notification, a click on it, and
  the macOS notification permission.
- **Squad alerts against a live server**: how soon an alert comes for a
  small server and for a big one that is not open (about 30 seconds is
  taken from the gateway's source, not measured); that none comes after a
  network drop, sleep and resume, or a gateway restart; and whether 8
  seconds, 2 minutes and 10 minutes feel right.
- **Squad alerts while streaming**: streamer mode with OBS, also when the
  capture starts while an alert is on screen.
- **Squad alerts with NVDA and Narrator**: the two menu items, the list in
  Settings and the notice inside the app.
- **Copy lobby codes and server addresses**: pasting into real games (the
  Source and CS2 console, Minecraft's server field, lobby code fields),
  also a password with punctuation; the Windows clipboard while a clipboard
  manager or remote desktop holds it, and Android's own "copied" pop-up
  next to Party's message; how often real chat gets a wrong button or none,
  and native speakers reading the labels of the other languages;
  Ctrl+Shift+P on non-US layouts, Cmd+Shift+P on a Mac, and overlays that
  use the same key; NVDA, Narrator, TalkBack and VoiceOver reading the
  button in a message and the message after it, and reaching it with Tab in
  a long chat; and the button at 125% and 150% display scaling, with a
  thumb, and with a long press on a phone.
- **Remind me about a message**: when "When I stop playing" comes with
  borderless and exclusive full-screen games (closing the game, going
  straight to Party, long Alt-Tabs to a browser, launchers and loading
  screens that drop full screen, a game on the second monitor), whether it
  comes too early for someone who reads Party for a few minutes in a queue
  or lobby, and whether the 30 seconds and the 3 hours feel right; nothing
  appearing over a running match, also during an Alt-Tab or a change of
  resolution; the
  silent notification on Windows 10 and 11 with Focus Assist or Do Not
  Disturb, and a click on it opening the message with Party minimised, in
  the tray, closed (from the Action Center) and signed in to another
  account; which comes first on Windows, macOS and Linux, the window's focus
  or the click, and whether 2 seconds between them are enough; a withdrawn
  or shared notification leaving the Action Center; timed reminders
  appearing and opening on macOS (which asks for permission) and Linux; the
  computer sleeping, and the clock or time zone changing; the live server's
  answers for a deleted message and for a channel you can no longer see; the
  stored list being gone after signing out or removing an account and
  restarting; streamer mode with OBS showing no channel, server or person in
  the notification or the line; Narrator, NVDA and VoiceOver reading the
  submenu, the list, where the focus goes after a removal, and the line; and
  the menu and the list at 125% and 150% display scaling with app zoom.
