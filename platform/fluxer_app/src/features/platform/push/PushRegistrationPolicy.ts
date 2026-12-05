// SPDX-License-Identifier: AGPL-3.0-or-later

export function shouldAttemptPushRegistration(permission: NotificationPermission): boolean {
	return permission === 'granted';
}
