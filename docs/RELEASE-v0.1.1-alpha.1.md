Second private playtest of **Party**, an independently hosted Fluxer derivative. This is still an early alpha, not a Discord replacement. It fixes the 0.1.0 connection problem and adds a set of features for people who play games while they talk. None of the new gamer features has been run on a real device with a real game yet: they have unit and widget tests only. The list at the end says what needs a check, and your reports from the playtest are how it gets done.

## Update from 0.1.0

- **The gateway fix comes first.** 0.1.0 signed in and then could not reach the gateway, because the app dropped port 8443 and the `/gateway` path from the gateway address. New sign-ins and sessions you already saved now keep the gateway address the server announces.
- **Android:** install the new APK over the old one. The release workflow only publishes an APK with a higher version code than 0.1.0, signed with the same key as 0.1.0, so Android can update the installed app in place. Those two rules are enforced by the workflow; it has not been tried on a phone yet.
- **Windows installer:** `Party-Windows-Setup.exe` is built with the same package ID as 0.1.0, so it is expected to update the existing install. This has not been tried on a PC yet. For the portable zip, unzip `Party-Windows-Portable.zip` into an empty folder.
- **Windows data:** Party now keeps its own database in `%APPDATA%\Party contributors\Party\database`. Before, it used `Documents\fluxer_app\fluxer.db`, which upstream Fluxer's Windows app also opens. On first start, Party copies the old file once, but only when every saved account in it is on Party's instance. Otherwise you sign in again. The old file is left where it is.

## Install and join

- **Windows x64:** `Party-Windows-Setup.exe`, or unzip `Party-Windows-Portable.zip` into an empty folder before running `Party.exe`.
- **Android 7.0+:** prefer `Party-Android-arm64.apk` on a 64-bit ARM phone. `Party-Android.apk` is the larger universal fallback for ARM32 and x86_64 as well. Both are signed with the same Party project key. Allow installation from your download source when Android asks.
- The apps default to **https://65.109.219.246:8443**. No purchased domain is required.
- Registration is invite-only. Ask the operator for a private registration link, create a username and password in the browser, then sign in with the same account in the apps. The friend invitation joins **Party Playtest**, with `general` and `Lobby` channels.
- Downloads come with SHA-256 checksums and the Android signature and package listing.

## Voice

Details: [In voice](https://github.com/amirX01/party-platform/blob/main/docs/GAMING.md#in-voice) and [After a crash or a disconnect](https://github.com/amirX01/party-platform/blob/main/docs/GAMING.md#after-a-crash-or-a-disconnect) in the gamer guide.

- **Transmit status:** a short status next to your voice controls says what your microphone is doing, such as "Live", "Talking", "Muted" or "Mic not working", in words and an icon, not only colour. No setting. All.
- **Mute and deafen you can trust:** the buttons show your own choice at once, with a sound, and say "Not synced yet" if the server has not confirmed it after 3 seconds. A moderator's mute shows as "Muted by server" with a small lock, and a microphone that cannot open shows "Mic not working". No setting. All.
- **Push-to-talk that fails closed:** with no key bound the microphone stays closed, a held key is released when its key-up is lost, and a short sound plays when the microphone opens and closes. Sounds in **Settings > Notifications > Sounds**. All; touch phones use voice activity.
- **Reconnecting:** every voice surface says "Reconnecting to voice", with one sound when a call stays dropped and one when it comes back. No setting. All.
- **Your own sounds:** your mute, deafen and push-to-talk sounds have their own volume, separate from other sounds. **Settings > Gaming > Your own sounds**. All.
- **Hear who joined or left:** a computer voice says "Ada joined" or "Sam left" for the call you are in, with its own volume and one sentence for a group. It stays quiet while you are deafened or on Do Not Disturb, and names nobody while streamer mode hides personal information. **Settings > Gaming > Hear who joins and leaves**. Default off. Windows, macOS and Android. [Details](https://github.com/amirX01/party-platform/blob/main/docs/GAMING.md#hear-who-joined-or-left).
- **Tell me when my squad is on:** right-click a friend or a voice channel, tick the alert, and one quiet notification says "Ada and Sam are in #squad" when they get on, with a **Join** button on Windows and inside Party. It waits for the end of a match in Game mode, stays quiet on Do Not Disturb, and names nobody while streamer mode hides personal information. Nobody is told they are on your list. **Settings > Gaming > Tell me when my squad is on**. Default on; nothing happens until you pick someone. Desktop. [Details](https://github.com/amirX01/party-platform/blob/main/docs/GAMING.md#tell-me-when-my-squad-is-on).
- **Who is talking:** a ring around each person talking, in the channel list, also in a narrow window. **Settings > Gaming > Who is talking**. All.
- **Hear the shot caller over everyone:** right-click someone in the voice channel (long-press on a phone) and tick **Shot caller**, and while they talk everyone else drops to 30% of their volume, or a level from 5% to 80% you choose. Up to five people, for this call. Only on your device: nobody else sees or hears it, and your saved volumes never change. **Settings > Gaming > Shot caller**. The menu item is on by default; nothing changes until you mark someone. All. [Details](https://github.com/amirX01/party-platform/blob/main/docs/GAMING.md#hear-the-shot-caller-over-everyone).
- **Headset unplugged during a call:** Party keeps you in the call on the default device, says where the sound went, and can switch back when the headset returns. **Settings > Gaming > Audio devices**. The setting is Desktop; the notices show on All.
- **Default output follows Windows:** with the output device set to Default, Party plays through Windows' default playback device, and a call moves with it when Windows changes it, for example when you plug in a headset. No setting. Windows.
- **Rejoin your last voice channel:** after a crash, a restart or leaving on purpose, the user area offers "Rejoin #channel" for 7 days. An optional key rejoins it, and Party can rejoin when you open it. **Settings > Gaming > Rejoin voice**. Desktop.
- **When voice won't connect:** a failed join says in one short sentence what most likely went wrong, such as "You're offline", "Can't reach the voice server", a certificate problem, or "voice audio couldn't get through" (a firewall or VPN blocking UDP 7882 and TCP 7881), instead of one generic message. **Copy details** copies one line for the server admin with no addresses, links, tokens or IDs in it. No setting. All. [Details](https://github.com/amirX01/party-platform/blob/main/docs/GAMING.md#when-voice-wont-connect).
- **Same call on two devices:** join a call you are already in on another of your devices and this device stops playing that device's microphone, so you don't hear yourself back. One notice offers **Leave there**, with **Retry** if the other device does not leave. **Settings > Gaming > Your other devices**. Default on. All. [Details](https://github.com/amirX01/party-platform/blob/main/docs/GAMING.md#same-call-on-two-devices).
- **Ready check:** press **Ready check** in a call, or a key you choose, also in games, and everyone in the call sees one thin bar with **Ready**, **Not ready** and the count. Friends on other clients answer with a ✅ or ❌ reaction on the message in the call's chat. It is silent: no push, sound or pop-up. **Settings > Gaming > Ready check > Show ready checks from people in my call**. Default on. All. [Details](https://github.com/amirX01/party-platform/blob/main/docs/GAMING.md#ready-check).
- **Teams and random picks:** draw random teams (with "same team" and "not together" rules), an order, one person or one entry from a list, such as a map, for the people in your call. Only you see a roll until you press **Post to chat**, and the post says how often you rolled. In the call screen's **...** menu. No setting. All. [Details](https://github.com/amirX01/party-platform/blob/main/docs/GAMING.md#teams-and-random-picks).
- **Is it my connection?** A signal icon next to your voice status says Good, Fair or Poor, measured from your own microphone's connection (round trip, jitter and loss) together with the voice server's rating. A level changes only after it holds for a few seconds, and the label says it in words, not only colour. Clicking the status line shows the numbers. **Settings > Gaming > Voice connection quality > Measure my voice connection**. Default on; reads the call's statistics every 2 seconds while Party is on screen. All. [Details](https://github.com/amirX01/party-platform/blob/main/docs/GAMING.md#is-it-my-connection).
- **Who is muted, deafened or streaming:** other people's mute, deafen, camera and stream show as the same set of icons in the channel list, on call tiles and in picture-in-picture. A moderator's mute or deafen gets a small lock and the tooltip "Muted by server" or "Deafened by server", and screen readers hear the same words. Picture-in-picture shows the person's name. **Settings > Gaming > Picture-in-picture > Show names in picture-in-picture**. Default on. All. [Details](https://github.com/amirX01/party-platform/blob/main/docs/GAMING.md#who-is-muted-deafened-or-streaming).

## In a match

Details: [In a match, with Party behind the game](https://github.com/amirX01/party-platform/blob/main/docs/GAMING.md#in-a-match-with-party-behind-the-game) and [What waited](https://github.com/amirX01/party-platform/blob/main/docs/GAMING.md#what-waited) in the gamer guide.

- **Pre-match check:** one screen says whether your friends will hear you and you will hear them: microphone, sound, push-to-talk key, mute, connection, Game mode and notifications, each as "OK", "Needs attention" or "Can't tell", with a button where there is a fix. The microphone opens only when you press play, and nothing is saved. **Settings > Gaming > Pre-match check**, or **More options** in the call bar on desktop. All. [Details](https://github.com/amirX01/party-platform/blob/main/docs/GAMING.md#pre-match-check).
- **Game mode:** only calls, DMs, mentions of you and your voice channel's chat alert you; other messages wait in your unread badges. Turn it on by hand, while you are in voice, or when a full-screen game is running. **Settings > Gaming > Game mode**. Desktop; the full-screen game switch is Windows only.
- **After Game mode:** one quiet line says what waited, such as "2 DMs · 1 mention · 14 other messages". **Settings > Gaming > After Game mode**. Desktop.
- **Voice keys while a game has focus:** mute, deafen, push-to-talk and rejoin keys work while the game has focus. Party offers the default Ctrl+Shift+M and Ctrl+Shift+D in games only after you agree. Voice keys on the middle button, Mouse 4 or Mouse 5 also work in games once you turn on **Mouse buttons in games** (off by default); the game still gets every click. If a game runs as administrator and keeps the keys from Party, Party tells you once per game. **Settings > Gaming > Voice keys in games**. Windows.
- **Quick messages:** keep up to 20 short messages, such as "brb", and put one in the message box from a button beside it. Up to five can have a key that sends to the chat of your call or to one channel you pick, also while a game has focus, with one sound for sent and another for not sent. Keys do nothing until you choose where they send, and never ping everyone or a role. **Settings > Gaming > Quick messages**. Default none. All; keys are Desktop, and work in games on Windows and macOS. [Details](https://github.com/amirX01/party-platform/blob/main/docs/GAMING.md#quick-messages).
- **Calls behind a game:** a Windows call notification with Accept and Reject, and a taskbar flash, without taking focus from the game. Messages keep one notification per channel. In streamer mode with sounds off, **Ring for calls in streamer mode** decides whether a call you can see flashing still rings. If you turn on "Hide personal information" while a call rings, the notification is replaced with one that hides the caller. **Settings > Gaming > Calls and notifications**. Windows.
- **Away from the PC, the phone gets the pings:** when Windows has seen no input for your timeout, and you are not in voice or in a full-screen game, DMs and mentions go to your phone. **Settings > Notifications > Push notification inactive timeout**. Windows.
- **Party keeps the CPU and GPU for the game:** GIFs and animated images hold a still frame while another window has focus. **Settings > Accessibility > Animation**. Desktop.
- **Party does not take focus:** starting with your computer, pinning the window and a call flash leave the game in front. No setting. Desktop; the start on the taskbar is Windows.
- **Show what you're playing:** when a game has been full screen in front for 30 seconds, your custom status becomes "Playing <game>", and it clears about a minute after the game closes. A status you typed yourself is kept, or with **Show the game, then put mine back** it comes back afterwards. Editing the status by hand on any device makes Party leave it alone until the next game. Apps can be hidden or renamed, and hiding the game that is showing takes it down at once; browsers and video players are hidden by default. Friends, people in shared communities and your other devices see the game's name. **Settings > Gaming > What I'm playing**. Default off. Windows. [Details](https://github.com/amirX01/party-platform/blob/main/docs/GAMING.md#show-what-youre-playing).
- **Video under a full-screen game:** while a full-screen game covers Party's whole window, Party stops downloading the cameras and streams in your call; voice and stream sound go on, and the picture comes back when you switch to Party. **Settings > Gaming > Video under a game**. Default on; needs full-screen game detection. Windows. [Details](https://github.com/amirX01/party-platform/blob/main/docs/GAMING.md#video-under-a-full-screen-game).

## Narrow column and tray

Details: [Party in a narrow side column](https://github.com/amirX01/party-platform/blob/main/docs/GAMING.md#party-in-a-narrow-side-column) and [Party hidden in the tray](https://github.com/amirX01/party-platform/blob/main/docs/GAMING.md#party-hidden-in-the-tray) in the gamer guide.

- **Narrow window:** below 720 pixels wide, channels fold into a drawer and the voice controls stay at the bottom. The window can be as narrow as 400 pixels. `Ctrl+\` shows or hides the channel list. **Settings > Gaming > Narrow window**. Desktop.
- **Voice page in a narrow window:** below 600 pixels wide, the voice page lists people in a column of compact tiles whose names and talking rings never fade, puts a pinned person or a watched stream full width on top, and gives the control bar its own row that never covers anyone. Voice chat covers the page instead of squeezing the call. From 640 pixels it is the usual voice page again. **Settings > Gaming > Narrow window > Compact voice page**. Default on. Desktop. [Details](https://github.com/amirX01/party-platform/blob/main/docs/GAMING.md#voice-page-in-a-narrow-window).
- **Short window in a call:** with the channel list folded and the window shorter than about 520 pixels (sooner with larger text), the voice panel at the bottom becomes one row: channels, link quality, the transmit status, mute, deafen, disconnect and Expand. The call gets the height back. Expand shows the full panel for the rest of the call. **Settings > Gaming > Narrow window > Compact voice panel in short windows**. Default on. Desktop. [Details](https://github.com/amirX01/party-platform/blob/main/docs/GAMING.md#short-window).
- **Channel header that fits:** when the buttons at the top of a chat would not fit, the search field becomes a Search button and the least used buttons move into a **More channel actions** menu, with the same names, shortcuts and unread dot. A header with room for everything is unchanged. **Settings > Gaming > Channel header > Fold header buttons into a menu**. Default on. Desktop. [Details](https://github.com/amirX01/party-platform/blob/main/docs/GAMING.md#channel-header-in-a-narrow-window).
- **Search in a narrow window:** where the results and the chat do not fit side by side, the results cover the chat, with a **Close search** button and Escape to close them. In a call they bring their own search field and keep mute, deafen and disconnect in reach. No setting. Desktop.
- **Keep on top:** keeps Party above a windowed or borderless game. **Settings > Gaming > Window**. Desktop.
- **Readability:** faint text and dark role colours are lifted to a readable contrast, with a softer white text option. **Settings > Gaming > Readability**. All.
- **Save resources while minimized:** in the tray or minimized, Party stops animations, pauses video you cannot see and lets the display sleep. Voice keeps working. **Settings > Gaming > In the background**. Desktop.
- **Voice state on the taskbar, tray and window title:** a mark when you are muted, deafened, reconnecting or disconnected, and your voice state in the window title. **Settings > Gaming > Taskbar and tray**. Desktop; the taskbar button mark is Windows.

## Catching up

Details: [Catching up after a match](https://github.com/amirX01/party-platform/blob/main/docs/GAMING.md#catching-up-after-a-match) in the gamer guide.

- **What waited:** after Game mode, one line counts the DMs, mentions and other messages that waited, with a **Show mentions** button (or **Show message** when only your highlight words waited). **Settings > Gaming > After Game mode**. Desktop.
- **Recent squad:** the people you were in a call with, for 30 days, so you can add, message or invite them after the match. The list stays on your device, and **Clear list** empties it. **Settings > Gaming > Recent squad**. Default on. All. [Details](https://github.com/amirX01/party-platform/blob/main/docs/GAMING.md#people-you-played-with).
- **Messages stay unread:** messages that arrive while Party is minimized or in the tray stay unread until you come back. They also stay unread behind a full-screen game on Party's monitor; with Party wholly on another monitor beside the game, you can see it, so they are read as usual. Optionally, they also stay unread while another window has focus. **Settings > Gaming > Unread messages**. The option is Desktop; the monitor check is Windows.
- **Jump through mentions:** Alt+PageUp and Alt+PageDown jump to the previous and next mention of you, and say where they jumped for screen readers. Shift+PageDown goes back to the newest messages. The jump-to-bottom button shows the number of unread mentions below you. Keys are Desktop; the count shows on All.
- **Highlight words:** words you add, such as your in-game name, a role or a clan tag, count as a mention of you on this device: Game mode lets them through, "What waited" counts them, the mention sound and text-to-speech play, Alt+PageUp and Alt+PageDown stop at them, and the row is highlighted like a mention. Whole words only, in any letter case, outside code, spoilers and links. The list never leaves this device. **Settings > Gaming > Highlight words**. Default none. All. [Details](https://github.com/amirX01/party-platform/blob/main/docs/GAMING.md#highlight-words).
- **Quick switcher (Ctrl+K):** with nothing typed, it opens on your mentions, voice channels with people in them and your recent voice channels. Searches put busy and recent voice channels and mentions first. **Ctrl+Enter** joins the selected voice channel, and screen readers hear each row. **Settings > Gaming > Quick switcher > Put mentions and busy voice channels first**. All; the keys and screen reader labels are Desktop. [Details](https://github.com/amirX01/party-platform/blob/main/docs/GAMING.md#quick-switcher-ctrlk).
- **Text-to-speech "DMs and mentions only":** reads direct messages and messages that mention you by name. **Settings > Notifications > Text-to-speech notifications**. macOS and Android; Windows and Linux have no speech engine for it.
- **Sending through a network blip:** a message sent while the connection drops stays in the chat with a line saying what it waits for, then goes out on its own, up to 3 tries with the same message ID. Text that Party refuses to send goes back into the message box. **Settings > Gaming > Sending messages**. Default on. All. [Details](https://github.com/amirX01/party-platform/blob/main/docs/GAMING.md#sending-messages-when-the-connection-drops).
- **Smaller copies of screenshots:** when a PNG, JPEG or BMP picture is over the server's upload limit, Party offers a smaller copy and shows both sizes. Nothing is attached until you confirm, and the original is never changed. **Settings > Gaming > Sharing screenshots**. Default on. All. [Details](https://github.com/amirX01/party-platform/blob/main/docs/GAMING.md#sharing-screenshots).
- **Plan a session across time zones:** type "tonight at 9" or choose **Insert a time**, and everyone reads the time in their own time zone. On desktop, a message with a time can remind you 10 minutes before. **Settings > Gaming > Planning a session**. Default on. All; reminders are Desktop. [Details](https://github.com/amirX01/party-platform/blob/main/docs/GAMING.md#plan-a-session-across-time-zones).
- **Moving to a new PC:** save your Gaming settings, highlight words and quick messages to a readable file and load them elsewhere, with a preview and **Undo**. It holds no sign-in data, shortcuts, accounts, servers or channels. **Settings > Gaming > Back up and move**. All. [Details](https://github.com/amirX01/party-platform/blob/main/docs/GAMING.md#moving-to-a-new-pc).

## Accessibility

Details: [Party keeps the CPU and GPU for the game](https://github.com/amirX01/party-platform/blob/main/docs/GAMING.md#party-keeps-the-cpu-and-gpu-for-the-game) and [Readability for long sessions](https://github.com/amirX01/party-platform/blob/main/docs/GAMING.md#readability-for-long-sessions) in the gamer guide.

- **Pause animations:** GIFs, stickers, animated emoji and avatars hold a still frame while Party is not focused. **Settings > Accessibility > Animation**. Desktop.
- **Readability colours:** "Standard" lifts colours that are too faint to read, and "High" makes text stronger for small, distant or dim screens. **Settings > Gaming > Readability**. All.
- **Narrow drawer:** while the channel drawer is open in a narrow window, the chat behind it is hidden from screen readers. No setting. Desktop.
- **Your own mute and deafen:** each change is announced once to screen readers. No setting. All.
- **Shapes, not only colour:** a message that mentions you gets a thicker bar, the open channel an outline, and unread channels are bold on desktop too. **Settings > Gaming > Readability > Show unread, open and mentioned with shapes, not only color**. Default on. All; the outline is desktop and web.
- **Finding your keys:** the cheat sheet (Ctrl+/) lists the voice keys you bound, call-screen tooltips show the key, and **Settings > Shortcuts** warns when a bind clashes with another bind, a Windows or overlay key, or a key games use. Warnings never change a bind. No setting. Desktop. [Details](https://github.com/amirX01/party-platform/blob/main/docs/GAMING.md#finding-your-keys-and-spotting-clashes).
- **Reduced motion follows Windows:** with "Sync reduced motion setting with system" on (the default), turning off Windows' **Animation effects** now turns on reduced motion in Party, as it already did on other systems. No new setting. Windows. [Details](https://github.com/amirX01/party-platform/blob/main/docs/GAMING.md#calm-motion).
- **Calm motion while a game is running:** an optional switch makes transitions instant until a full-screen game closes. **Settings > Gaming > Calm motion**. Default off; needs full-screen game detection. Windows. [Details](https://github.com/amirX01/party-platform/blob/main/docs/GAMING.md#calm-motion).

## Getting in

Details: [Getting in for the first time](https://github.com/amirX01/party-platform/blob/main/docs/GAMING.md#getting-in-for-the-first-time) in the gamer guide.

- **Join your friends' community:** when you are signed in but not in any community yet, the home view offers a field for the invite link with **Join**, **Add a friend**, **Create a community** (where the server allows it) and **Not now**, above the friends list. On a phone it sits at the top of the conversation list. No setting. All.
- **Paste the invite however you got it:** the invite field, the **Join community** dialog and the sign-in server field accept a full invite link, `party://` and `fluxer://` links, a bare code, or a link copied with brackets, quotes or the rest of a chat line around it. An invite from another server says which server it is for instead of failing with "invalid invite". Pasted into the sign-in server field, an invite link connects to that server and joins its community after you sign in. No setting. All.

## Android

Details: [Headset unplugged during a call](https://github.com/amirX01/party-platform/blob/main/docs/GAMING.md#headset-unplugged-during-a-call) in the gamer guide.

- **Browser sign-in returns to Party:** sign-in returns from the browser are now handled by Party's own sign-in activity. Not yet tried on a phone. No setting.
- **Phone notification sounds:** a DM plays Party's DM sound and a message that mentions you plays Party's mention sound, on channels called "Party direct messages" and "Party mentions", so you can tell them apart by ear. A standard channel you turned off, silenced or customised in Android's settings is respected. **Settings > Gaming > Phone notification sounds**. Default on. [Details](https://github.com/amirX01/party-platform/blob/main/docs/GAMING.md#phone-notification-sounds).
- **Paused microphone:** a banner shows while Android has paused your microphone for another app, and says when it is back. No setting.
- **Game mode is not offered on phones:** on a phone the game runs in front of Party, so every alert is a push notification, which Game mode cannot hold back. The switch is hidden instead of promising quiet it cannot keep.
- **No Fluxer App Links:** Android no longer opens Fluxer's web links in Party. Party links open through `party://` links.

## Party, not Fluxer

- **Official Fluxer addresses are refused:** entering an official Fluxer server address as your instance now shows a message, instead of quietly connecting to Party's server and sending your Fluxer password there. All.
- **Party's releases:** "What's new", and the prompt to update when the server needs a newer app, open [Party's releases](https://github.com/amirX01/party-platform/releases) instead of Fluxer's download page. All.
- **A warning before Fluxer-owned links:** links to Fluxer's own sites show the usual warning before they open, like any other site you have not trusted. All.
- **No passkeys on an IP-only instance:** Party's server is reached by IP address, where passkeys cannot work, so passkey sign-in is not offered and browser sign-in is offered instead. All.

## For operators

- **The container moved off host networking.** Docker now publishes three ports: the edge on `127.0.0.1:19080` for the host Caddy, and voice on TCP 7881 and UDP 7882. Follow [Moving from host networking](https://github.com/amirX01/party-platform/blob/main/docs/OPERATIONS.md#moving-from-host-networking) before `docker compose up -d`: take a backup first, check that Docker manages its own iptables rules, and delete `FLUXER_EDGE_BIND`, `FLUXER_LOOPBACK_ADDRESS` and any `FLUXER_EDGE_TRUSTED_PROXIES` line from `deploy/fluxer.env`.
- **The pinned server image is unchanged:** `2026.1128.174943`. [Upgrade](https://github.com/amirX01/party-platform/blob/main/docs/OPERATIONS.md#upgrade) describes a later change of version.
- **Host Caddy reloads keep WebSockets open** for up to 5 minutes (`stream_close_delay 5m` in `deploy/party.Caddyfile`), so a reload no longer drops every voice and gateway connection at once.
- **IP certificate renewal needs ports 80 and 443** of the public address to reach the host Caddy. See [Certificate renewal](https://github.com/amirX01/party-platform/blob/main/docs/OPERATIONS.md#certificate-renewal) for the expiry check.
- **Firewall:** the UDP 7882 rule could sit behind a drop rule, where it never matches. Run `sudo bash /opt/party-platform/deploy/party-firewall.sh --check` once. The unit now follows `netfilter-persistent.service`: install the new `party-firewall.service`, then run `sudo systemctl daemon-reload` and `sudo systemctl reenable party-firewall`. See [Firewall](https://github.com/amirX01/party-platform/blob/main/docs/OPERATIONS.md#firewall).
- **Android signing:** the APK is signed in a separate job. Publishing refuses an APK whose signer differs from 0.1.0's, whose version code is not above 0.1.0's, or that is signed with the public debug key. See [Releases](https://github.com/amirX01/party-platform/blob/main/docs/OPERATIONS.md#releases).
- **Checking the APK signer:** [Verifying the Android package](https://github.com/amirX01/party-platform/blob/main/README.md#verifying-the-android-package) in the repository README has the `apksigner` and `keytool` commands. Party's signing fingerprint is not published yet, so compare it with an earlier Party APK you already trust.

## Known limits

- Windows is not Authenticode-signed; an unknown-publisher warning is expected.
- Android uses the OSS UnifiedPush profile. Background push needs a UnifiedPush distributor; no project Firebase integration is configured.
- Any full-screen game or app left in front keeps you present on Windows, however long you are gone, so DMs and mentions stay on the PC. Close the game or lock the PC to hand them to your phone. Being away does not change your status from Online to Idle.
- If the Fluxer app is also installed on your phone, Android may ask which app should finish sign-in. Choose Party.
- Controllers cannot be system-wide voice keys. Mouse buttons can only with **Mouse buttons in games** on, and only the middle, Mouse 4 and Mouse 5 buttons.
- Default output follows Windows' default playback device, not its separate default communication device.
- **Same call on two devices** only stops playback on a device running Party with the switch on, and does not cover peer-to-peer calls. Everyone else in the call hears both microphones until you leave on one device.
- Two help messages, about paused messaging and blocked premium features, still name support@fluxer.com as the contact. Party has no support address yet.
- No macOS or Linux packages are published.
- One Iran-hosted network reset IP-based HTTPS connections to Finland during testing. Unrestricted access from every ISP is not established.
- The pilot shares a small host with other services and is capped at one CPU and 1.5 GiB of memory. No concurrent-user capacity, latency or battery benchmark is claimed.
- **Show what you're playing:** after a crash, a sign-out, an account switch or quitting Party mid-game, the game stays as your custom status for at most 3 hours, or until Party next starts signed in to that account. Windowed games are not detected. A status you typed that reads exactly "Playing <game>" is treated as Party's. While it is on, Party stays connected when minimised or in the tray, so you show as away instead of offline.
- Updates are manual through [Releases](https://github.com/amirX01/party-platform/releases). The apps do not update themselves.

## Needs a check on real hardware

None of these has been run on a real device with a real game. If you try one, tell us in **Party Playtest** what you tried, on which device, and what happened.

- Pre-match check: level readings from the microphone test outside a call on each platform, the verdict for real voices, loud rooms and a headset muted by its own switch, the microphone-in-use sign going off after a stop, a hidden window or joining, the test sound, what Windows returns with its microphone switch off, the buttons that open system settings, push-to-talk and Game mode lines with a real game, and Narrator, NVDA and TalkBack.
- System-wide voice keys (Windows Raw Input) with real games, including games with anti-cheat, and key presses sent by Stream Deck, AutoHotkey, Steam Input or G Hub.
- The notice for a game running as administrator, with an elevated game or an elevated Notepad in front while in voice with a push-to-talk key. A game whose anti-cheat refuses to be inspected gives no notice.
- Party run as administrator: a `party://` link reaching the running Party, and the tray and taskbar icons coming back after File Explorer restarts.
- Push-to-talk release after lock, sleep, a keyboard unplug and a lost key-up.
- Mouse buttons in games: the middle and side buttons behind borderless and exclusive full-screen games, 1 kHz and 8 kHz mice, vendor software that remaps side buttons, release after a lost button-up, lock, sleep and a receiver unplug, and games with anti-cheat.
- Full-screen detection with exclusive and borderless games, multiple monitors, and Windows quiet hours on Windows 10 and 11.
- Which monitor a full-screen game is on, for unread messages: the game and Party on different monitors, mixed display scaling, and Party straddling two monitors.
- Quick messages on keys: behind borderless, exclusive full-screen, administrator and anti-cheat games and on macOS, no message from the press that recorded a key, no loss of game focus, the two sounds over game audio, Ctrl+Alt keys on AltGr layouts, macro tools, screen readers, a real phone keyboard, and pings, voice channel chats and repeated sends against a live server.
- The Windows call notification while a game runs with Focus Assist on.
- The taskbar flash, the taskbar button mark and the tray icon marks.
- Starting with the computer without taking focus, and the first restore opening maximised.
- Keep Party on top beside windowed and borderless games.
- Away reporting from Windows idle time, including controller-only play in a borderless and an exclusive full-screen game for longer than the timeout.
- Headset and Bluetooth unplug and replug during a call on Windows, and the Android paused-microphone banner.
- Default output on Windows 10 and 11: changing the default device during a call, and USB and Bluetooth headsets becoming the default.
- Phone notification sounds on Android: the Party channels in system settings, the sounds in the foreground and background and in a release build, and existing channel changes being kept.
- Save resources while minimized: display sleep, paused video and memory use over a long session.
- The narrow window at 400 to 720 pixels with 125% and 150% display scaling and app zoom, including the compact voice page: live camera and screen-share video in the list, resizing across 600 to 640 pixels during a call, and Narrator reading the people list and controls. At 400 by 420, the one-row voice panel and how much of the call it leaves visible.
- Measured connection quality: whether each platform fills the round trip, jitter and loss Party reads, what they do while muted or with push-to-talk released, whether Good, Fair and Poor match how choppy voice sounds, and the CPU cost of the extra statistics read every 2 seconds with a game running.
- Windows Animation effects being picked up when Party is focused again (Windows 10 and 11, x64 and arm64), and calm motion with a real full-screen game, including one on a second monitor.
- Show what you're playing: the names reported for Steam, Game Pass and Windows Store, anti-cheat-protected and exclusive full-screen games; set and clear timing seen from a friend's client; restoring a status with an emoji; and the server's content check with an unusual game name.
- The name tag in Android's system picture-in-picture window and on small phones, how legible the server lock is, and what TalkBack, VoiceOver and Narrator say for the voice badges.
- Joining from the first-run panel: pasting an invite from the Android and Windows clipboards, the panel at 400 pixels with 125% and 150% scaling, screen readers reading the invite error, and an invite pasted at sign-in joining after a real registration.
- The channel header's More menu at 400 to 720 pixels with 125% and 150% scaling, what Narrator and NVDA say for it and its unread dot, and pins and notification settings opening from it.
- Highlight words with real chat: clan tags with brackets, names in other scripts, and whether the mention sound and text-to-speech feel right during a match.
- Readability colours with Windows High Contrast on.
- Ctrl+Enter in the quick switcher with real keyboard layouts (AltGr, numpad Enter, IME composition).
- Voice error wording: a firewall or VPN blocking voice, an invalid server certificate on Windows, Android and macOS, and pulling the network before a join; Copy details on each desktop platform.
- Same call on two devices: the echo gone with a PC and a phone in one call, and Leave there on Android and iOS.
- Ready check: several real accounts answering at once, friends on the web or a stock phone app, communities of more than 250 members, the key in a full-screen game, and screen readers on the bar.
- Hear the shot caller over everyone, in a live call with at least three people: no clicks or steps while volumes move, on headphones and Bluetooth; how soon the others drop, on the voice server and in a peer-to-peer call; whether 30% and the three return speeds feel right with a noisy open microphone; volumes back to normal after a network drop, sleep and the phone app going to the background; someone joining, or you undeafening, while others are lowered; the CPU cost with 10 to 25 people and a game running; and screen readers on the menu item and the megaphone.
- Hear who joined or left on Windows 10 and 11: whether the Windows voice speaks at all, any hitch in Party or the game on the first announcement, a PC with no voice or no playback device, Party minimised or in the tray, and changing the Windows default output. On Android, which volume it follows, Bluetooth headsets and Party in the background; on macOS, that the call's sound is not disturbed.
- Hear who joined or left everywhere: whether teammates hear the voice through an open microphone on speakers, or viewers in a screen share with sound; how loud it is next to the game and the call; how real nicknames sound; two voices at once with a screen reader; and no false announcements after a short or long connection loss.
- Squad alerts on Windows 10 and 11: the notification and its **Join** button behind a borderless and an exclusive full-screen game and with Focus Assist or Do Not Disturb on, **Join** and a click on the notification with Party minimised, in the tray and closed, and whether an alert that is taken back also leaves the Action Center. On macOS and Linux, the notification, a click on it and the macOS permission.
- Squad alerts against a live server: how soon one comes for a small server and for a big one that is not open, none after a network drop, sleep or a gateway restart, and whether the 8-second, 2-minute and 10-minute waits feel right; also streamer mode with OBS when the capture starts while an alert is up, and NVDA and Narrator on the two menu items, the list in Settings and the notice inside Party.
- Sending during a network blip: a pulled cable, sleep and resume, Wi-Fi to mobile data, and no message appearing twice on a live server.
- Keybind warnings: whether Windows, Xbox Game Bar and the Steam, Discord, NVIDIA and AMD overlays really keep the listed keys, and the call-screen tooltips at 125% and 150% scaling.
- Any of the desktop features on macOS and Linux.
- Screen readers (NVDA, Narrator and TalkBack) on the narrow drawer, the mention keys, the quick switcher and the voice-state announcements, and the redacted call notification replacing the named one while a call rings.
- `Party-Windows-Setup.exe` installed over a 0.1.0 install.
- The one-time copy of the old Windows database on first start, and signing in again when it is not copied.
- The Android APK installed over 0.1.0 on a phone.
- Browser sign-in on Android, with and without the Fluxer app installed.

## Verified

These are checks on the source, not on a device.

- The full client test suite at commit `b120ba758465057be5bd365431424fb396d7ecfa`, the merged head of pull request 1: 10,236 tests passed, 33 skipped.
- `dart analyze --fatal-infos` is clean.
- The Python release-tooling tests pass.
- CI is green at that commit, including the Windows build and the four client test shards.
- Before publishing, the release workflow re-checks every checksum, the Windows startup evidence and the APK signer.

Upstream licenses and attribution are preserved. See [Upstream and licensing](https://github.com/amirX01/party-platform/blob/main/README.md#upstream-and-licensing) in the repository README for source and licensing information.
