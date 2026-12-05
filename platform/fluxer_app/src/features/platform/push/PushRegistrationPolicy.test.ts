// SPDX-License-Identifier: AGPL-3.0-or-later

import {describe, expect, it} from 'vitest';
import {shouldAttemptPushRegistration} from './PushRegistrationPolicy';

describe('shouldAttemptPushRegistration', () => {
	it('allows registration after browser permission is granted', () => {
		expect(shouldAttemptPushRegistration('granted')).toBe(true);
	});

	it.each(['default', 'denied'] as const)('skips %s browser permission', (permission) => {
		expect(shouldAttemptPushRegistration(permission)).toBe(false);
	});
});
