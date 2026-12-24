// SPDX-License-Identifier: AGPL-3.0-or-later

import {beforeEach, describe, expect, it, vi} from 'vitest';

const env = vi.hoisted(() => ({installedPwa: false, nativeDesktop: false, granted: true}));
const push = vi.hoisted(() => ({
	registerPushSubscription: vi.fn(async () => 'id'),
	unregisterBrowserPushSubscription: vi.fn(async () => {}),
	unregisterAllPushSubscriptions: vi.fn(async () => {}),
}));

vi.mock('@app/features/platform/push/PushSubscriptionService', () => ({
	...push,
	isWebPushBlockedForNativeDesktop: () => env.nativeDesktop,
}));
vi.mock('@app/features/ui/utils/PwaUtils', () => ({isInstalledPwa: () => env.installedPwa}));
vi.mock('@app/features/notification/utils/NotificationUtils', () => ({
	ensureDesktopNotificationClickHandler: () => {},
	isGranted: async () => env.granted,
}));
vi.mock('@app/features/platform/utils/StoreInitialization', () => ({initializeStore: () => {}}));
vi.mock('@app/features/platform/utils/MobXPersistence', () => ({
	makePersistent: async () => {},
	stopPersistent: () => {},
}));
vi.mock('@app/features/platform/utils/AppLogger', () => ({
	Logger: class {
		debug() {}
		warn() {}
		error() {}
	},
}));
vi.mock('@app/features/platform/types/Env', () => ({IS_DEV: false}));
vi.mock('@app/features/auth/state/Accounts', () => ({default: {currentUserId: null}}));
vi.mock('@app/features/notification/utils/AccountEngineNotifications', () => ({
	startAccountEngineNotifications: () => {},
}));
vi.mock('@app/features/notification/utils/NotificationTracker', () => ({}));
vi.mock('@app/features/notification/utils/MessageNotificationPreview', () => ({}));
vi.mock('@app/features/notification/utils/NotificationIconURL', () => ({}));
vi.mock('@app/features/i18n/utils/CommonMessageDescriptors', () => ({}));
vi.mock('@app/features/relationship/utils/RelationshipMessageDescriptors', () => ({}));
vi.mock('@app/features/forum/utils/ForumNotificationUtils', () => ({}));
vi.mock('@app/features/threads/utils/ThreadNotificationUtils', () => ({}));
vi.mock('@app/features/messaging/models/MessagingMessage', () => ({}));
vi.mock('@app/features/messaging/utils/MessageUtils', () => ({}));
vi.mock('@app/features/user/utils/NicknameUtils', () => ({}));
vi.mock('@app/app/Routes', () => ({}));
vi.mock('@app/features/app/state/RuntimeConfig', () => ({default: {}}));
vi.mock('@app/features/auth/state/Authentication', () => ({default: {}}));
vi.mock('@app/features/channel/state/Channels', () => ({default: {}}));
vi.mock('@app/features/guild/state/GuildMatureContentAgree', () => ({default: {}}));
vi.mock('@app/features/guild/state/Guilds', () => ({default: {}}));
vi.mock('@app/features/navigation/state/Navigation', () => ({default: {}}));
vi.mock('@app/features/navigation/state/SelectedChannel', () => ({default: {}}));
vi.mock('@app/features/presence/state/LocalPresence', () => ({default: {}}));
vi.mock('@app/features/relationship/state/FriendsTab', () => ({default: {}}));
vi.mock('@app/features/relationship/state/Relationships', () => ({default: {}}));
vi.mock('@app/features/streamer_mode/state/StreamerMode', () => ({default: {}}));
vi.mock('@app/features/threads/state/ThreadMemberships', () => ({default: {}}));
vi.mock('@app/features/ui/state/Modal', () => ({default: {}}));
vi.mock('@app/features/user/state/UserGuildSettings', () => ({default: {}}));
vi.mock('@app/features/user/state/Users', () => ({default: {}}));
vi.mock('@lingui/core/macro', () => ({msg: (descriptor: unknown) => descriptor}));
vi.stubGlobal('document', {hasFocus: () => true});
vi.stubGlobal('window', {});

const {default: Notification} = await import('./Notification');

describe('web push follows the notification switch', () => {
	beforeEach(() => {
		vi.clearAllMocks();
		Object.assign(env, {installedPwa: false, nativeDesktop: false, granted: true});
		Notification.browserNotificationsEnabled = false;
	});

	it('registers a plain browser tab again after off and on', () => {
		Notification.handleNotificationPermissionDenied();
		expect(push.unregisterBrowserPushSubscription).toHaveBeenCalledTimes(1);
		expect(push.unregisterAllPushSubscriptions).not.toHaveBeenCalled();
		Notification.handleNotificationPermissionGranted();
		expect(Notification.browserNotificationsEnabled).toBe(true);
		expect(push.registerPushSubscription).toHaveBeenCalledTimes(1);
	});

	it('registers an installed app and ends push on every device when turned off', () => {
		env.installedPwa = true;
		Notification.handleNotificationPermissionGranted();
		expect(push.registerPushSubscription).toHaveBeenCalledTimes(1);
		Notification.handleNotificationPermissionDenied();
		expect(push.unregisterAllPushSubscriptions).toHaveBeenCalledTimes(1);
		expect(push.unregisterBrowserPushSubscription).not.toHaveBeenCalled();
	});

	it('never registers in the desktop app', async () => {
		env.nativeDesktop = true;
		Notification.handleNotificationPermissionGranted();
		await Notification.refreshPermission();
		expect(Notification.browserNotificationsEnabled).toBe(true);
		expect(push.registerPushSubscription).not.toHaveBeenCalled();
	});

	it.each([
		{enabled: true, granted: true, registrations: 1, enabledAfter: true},
		{enabled: false, granted: true, registrations: 0, enabledAfter: false},
		{enabled: true, granted: false, registrations: 0, enabledAfter: false},
	])('on load with the switch $enabled and permission $granted registers $registrations times', async (state) => {
		Notification.browserNotificationsEnabled = state.enabled;
		env.granted = state.granted;
		await Notification.refreshPermission();
		expect(push.registerPushSubscription).toHaveBeenCalledTimes(state.registrations);
		expect(Notification.browserNotificationsEnabled).toBe(state.enabledAfter);
	});
});
