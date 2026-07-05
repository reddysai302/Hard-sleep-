import 'package:android_alarm_manager_plus/android_alarm_manager_plus.dart';

class AlarmService {
  static Future<void> scheduleAlarm(int id, DateTime when) async {
    final int alarmId = id;
    await AndroidAlarmManager.oneShotAt(when, alarmId, _alarmCallback, exact: true, wakeup: true);
  }

  static void _alarmCallback() {
    // In a full app: show notification, launch Activity via platform channel, etc.
    // For scaffold: log or call platform-specific handler.
    // This callback runs in a separate isolate on Android.
  }
}
