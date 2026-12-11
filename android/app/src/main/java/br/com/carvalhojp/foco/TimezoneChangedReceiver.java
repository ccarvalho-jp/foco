package br.com.carvalhojp.foco;

import android.content.BroadcastReceiver;
import android.content.Context;
import android.content.Intent;

/** Replays the notification plugin's reboot recovery on a system timezone change. */
public final class TimezoneChangedReceiver extends BroadcastReceiver {
  @Override
  public void onReceive(Context context, Intent intent) {
    Intent reschedule = new Intent(context, com.dexterous.flutterlocalnotifications.ScheduledNotificationBootReceiver.class);
    reschedule.setAction(Intent.ACTION_BOOT_COMPLETED);
    context.sendBroadcast(reschedule);
  }
}
