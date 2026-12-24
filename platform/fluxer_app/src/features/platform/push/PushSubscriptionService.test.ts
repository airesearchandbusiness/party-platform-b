// SPDX-License-Identifier: AGPL-3.0-or-later

import {beforeEach, describe, expect, it, vi} from 'vitest';

const state = vi.hoisted(() => ({
	current: null as {endpoint: string} | null,
	created: 0,
	server: [] as Array<string>,
}));

vi.mock('@app/features/app/constants/Endpoints', () => ({
	Endpoints: {
		USER_PUSH_SUBSCRIBE: 'subscribe',
		USER_PUSH_ROTATE: 'rotate',
		USER_PUSH_SUBSCRIPTION: (id: string) => id,
	},
}));
vi.mock('@app/features/app/domain_migration/DomainMigrationBrowser', () => ({
	detectDomainMigrationInstallKind: () => 'none',
}));
vi.mock('@app/features/app/state/RuntimeConfig', () => ({
	default: {getSnapshotOrNull: () => ({publicPushVapidKey: 'AQID'})},
}));
vi.mock('@app/features/platform/DesktopLocalAppRuntime', () => ({isDesktopLocalAppDocument: () => false}));
vi.mock('@app/features/platform/state/PersistentStorage', () => ({
	default: {getItem: () => null, setItem: () => {}, removeItem: () => {}},
}));
vi.mock('@app/features/platform/transport/RestTransport', () => ({
	http: {
		post: async (_path: string, {body}: {body: {endpoint: string}}) => {
			state.server.push(body.endpoint);
			return {body: {subscription_id: body.endpoint}};
		},
		delete: async () => {},
	},
}));
vi.mock('@app/features/platform/utils/AppLogger', () => ({
	Logger: class {
		debug() {}
		warn() {}
		error() {}
	},
}));
vi.mock('@app/features/ui/utils/NativeUtils', () => ({
	isElectron: () => false,
	hasUnavailableElectronNativeContext: () => false,
}));
vi.mock('@app/features/ui/utils/PwaUtils', () => ({isInstalledPwa: () => false}));

const nextTask = () => new Promise<void>((resolve) => setTimeout(resolve, 0));
const pushManager = {
	getSubscription: async () => state.current,
	subscribe: async () => {
		state.created += 1;
		const subscription = {
			endpoint: `https://push.example/${state.created}`,
			options: {applicationServerKey: new Uint8Array([1, 2, 3]).buffer},
			getKey: () => new Uint8Array([4]).buffer,
			unsubscribe: async () => {
				await nextTask();
				if (state.current === subscription) state.current = null;
				return true;
			},
		};
		state.current = subscription;
		return subscription;
	},
};
vi.stubGlobal('navigator', {userAgent: 'test', serviceWorker: {getRegistration: async () => ({pushManager})}});
vi.stubGlobal('window', {PushManager: class {}});
vi.stubGlobal('Notification', {permission: 'granted'});

const {registerPushSubscription, unregisterBrowserPushSubscription} = await import('./PushSubscriptionService');

describe('push subscription of a browser tab', () => {
	beforeEach(() => {
		Object.assign(state, {current: null, created: 0, server: []});
	});

	it('merges concurrent registrations', async () => {
		await Promise.all([registerPushSubscription(), registerPushSubscription()]);
		expect(state.server).toEqual(['https://push.example/1']);
	});

	it('is gone after turning notifications off', async () => {
		await registerPushSubscription();
		await unregisterBrowserPushSubscription();
		expect(state.current).toBeNull();
	});

	it('exists after a quick off and on', async () => {
		await registerPushSubscription();
		await Promise.all([unregisterBrowserPushSubscription(), registerPushSubscription()]);
		expect(state.current?.endpoint).toBe('https://push.example/2');
		expect(state.server.at(-1)).toBe('https://push.example/2');
	});

	it('exists after on, off and on while the first registration still runs', async () => {
		await Promise.all([registerPushSubscription(), unregisterBrowserPushSubscription(), registerPushSubscription()]);
		expect(state.current?.endpoint).toBe('https://push.example/2');
		expect(state.server.at(-1)).toBe('https://push.example/2');
	});

	it('is gone after a quick on and off', async () => {
		await Promise.all([registerPushSubscription(), unregisterBrowserPushSubscription()]);
		expect(state.current).toBeNull();
	});
});
