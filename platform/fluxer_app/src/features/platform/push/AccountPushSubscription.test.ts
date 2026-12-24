// SPDX-License-Identifier: AGPL-3.0-or-later

import {beforeEach, describe, expect, it, vi} from 'vitest';

const env = vi.hoisted(() => ({installedPwa: false, nativeDesktop: false, granted: true}));
const settings = vi.hoisted(() => ({browserNotificationsEnabled: true}));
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
vi.mock('@app/features/notification/utils/NotificationUtils', () => ({isGranted: async () => env.granted}));
vi.mock('@app/features/ui/state/Notification', () => ({default: settings}));

const {endPushForReplacedAccount, registerPushForActivatedAccount} = await import('./AccountPushSubscription');

describe('web push follows the active account', () => {
	beforeEach(() => {
		vi.clearAllMocks();
		Object.assign(env, {installedPwa: false, nativeDesktop: false, granted: true});
		settings.browserNotificationsEnabled = true;
	});

	it('ends only this browser subscription when a tab leaves an account', async () => {
		await endPushForReplacedAccount();
		expect(push.unregisterBrowserPushSubscription).toHaveBeenCalledTimes(1);
		expect(push.unregisterAllPushSubscriptions).not.toHaveBeenCalled();
	});

	it('ends every subscription when an installed app leaves an account', async () => {
		env.installedPwa = true;
		await endPushForReplacedAccount();
		expect(push.unregisterAllPushSubscriptions).toHaveBeenCalledTimes(1);
		expect(push.unregisterBrowserPushSubscription).not.toHaveBeenCalled();
	});

	it.each([
		{name: 'a tab', registrations: 1},
		{name: 'a tab with notifications off', enabled: false, registrations: 0},
		{name: 'a tab without permission', granted: false, registrations: 0},
		{name: 'an installed app', installedPwa: true, enabled: false, registrations: 1},
		{name: 'the desktop app', nativeDesktop: true, registrations: 0},
	])(
		'registers $registrations times for the new account in $name',
		async ({registrations, enabled = true, ...changes}) => {
			Object.assign(env, changes);
			settings.browserNotificationsEnabled = enabled;
			await registerPushForActivatedAccount();
			expect(push.registerPushSubscription).toHaveBeenCalledTimes(registrations);
		},
	);
});
