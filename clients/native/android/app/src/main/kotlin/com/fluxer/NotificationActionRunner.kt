package com.fluxer

import android.app.NotificationManager
import android.app.PendingIntent
import android.content.BroadcastReceiver
import android.content.Context
import android.os.PowerManager
import androidx.core.app.NotificationCompat
import kotlin.concurrent.thread

private const val WAKE_LOCK_MS = 30_000L

// Where flutter_local_notifications looks for the payload of a tap.
private const val LOCAL_NOTIFICATION_PAYLOAD_EXTRA = "payload"

internal fun BroadcastReceiver.runNotificationAction(
    context: Context,
    name: String,
    action: (Context) -> Unit,
) {
    val pending = goAsync()
    val appContext = context.applicationContext
    val wakeLock = partialWakeLock(appContext, name)
    thread(name = "fluxer-$name") {
        try {
            action(appContext)
        } catch (error: Exception) {
            FluxerNativeMeasure.reportHandled(error, source = name, context = "dispatch")
        } finally {
            releaseWakeLock(wakeLock)
            pending.finish()
        }
    }
}

internal fun showNotificationActionFailure(
    context: Context,
    id: Int,
    tag: String,
    title: String,
    body: String,
    unsentText: String? = null,
    contentIntent: PendingIntent? = null,
) {
    val manager = context.getSystemService(NotificationManager::class.java) ?: return
    val builder = NotificationCompat.Builder(context, MESSAGE_NOTIFICATION_CHANNEL_ID)
        .setSmallIcon(R.drawable.ic_stat_fluxer)
        .setColor(PUSH_ACCENT_COLOR)
        .setContentTitle(title)
        .setContentText(body)
        .setSilent(true)
        .setOnlyAlertOnce(true)
        .setPriority(NotificationCompat.PRIORITY_LOW)
    if (unsentText != null) {
        builder
            .setStyle(NotificationCompat.BigTextStyle().bigText("$body\n$unsentText"))
            .setVisibility(NotificationCompat.VISIBILITY_PRIVATE)
    }
    if (contentIntent != null) {
        builder.setContentIntent(contentIntent).setAutoCancel(true)
    }
    manager.notify(tag, id, builder.build())
}

/** Opens Party as a tap on the message notification with this payload would. */
internal fun notificationTapIntent(
    context: Context,
    requestCode: Int,
    payload: String?,
): PendingIntent? {
    val intent = context.packageManager.getLaunchIntentForPackage(context.packageName)
        ?: return null
    intent.action = NotificationLaunchIntent.SELECT_NOTIFICATION_ACTION
    intent.putExtra(LOCAL_NOTIFICATION_PAYLOAD_EXTRA, payload)
    return PendingIntent.getActivity(
        context,
        requestCode,
        intent,
        PendingIntent.FLAG_UPDATE_CURRENT or PendingIntent.FLAG_IMMUTABLE,
    )
}

private fun partialWakeLock(context: Context, name: String): PowerManager.WakeLock? {
    val power = context.getSystemService(Context.POWER_SERVICE) as? PowerManager ?: return null
    return try {
        power.newWakeLock(PowerManager.PARTIAL_WAKE_LOCK, "fluxer:$name").apply {
            setReferenceCounted(false)
            acquire(WAKE_LOCK_MS)
        }
    } catch (_: Exception) {
        null
    }
}

private fun releaseWakeLock(wakeLock: PowerManager.WakeLock?) {
    if (wakeLock == null || !wakeLock.isHeld) {
        return
    }
    try {
        wakeLock.release()
    } catch (_: Exception) {
    }
}
