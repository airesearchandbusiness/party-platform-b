// SPDX-License-Identifier: AGPL-3.0-or-later

import * as NotificationUtils from '@app/features/notification/utils/NotificationUtils';
import * as PushSubscriptionService from '@app/features/platform/push/PushSubscriptionService';
import {isInstalledPwa} from '@app/features/ui/utils/PwaUtils';

// Call while the account being left is still signed in: the server deletes its row
// with that account's credentials. A plain browser tab ends only its own subscription.
export async function endPushForReplacedAccount(): Promise<void> {
	if (isInstalledPwa()) {
		await PushSubscriptionService.unregisterAllPushSubscriptions();
		return;
	}
	await PushSubscriptionService.unregisterBrowserPushSubscription();
}

// Call once the account is active, so that its own notification switch is loaded.
export async function registerPushForActivatedAccount(): Promise<void> {
	if (!isInstalledPwa()) {
		if (PushSubscriptionService.isWebPushBlockedForNativeDesktop()) return;
		// Loaded here because that store imports the accounts.
		const {default: NotificationSettings} = await import('@app/features/ui/state/Notification');
		if (!NotificationSettings.browserNotificationsEnabled) return;
	}
	if (await NotificationUtils.isGranted()) {
		await PushSubscriptionService.registerPushSubscription();
	}
}
