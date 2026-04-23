import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:timezone/timezone.dart' as tz;
import 'package:timezone/data/latest.dart' as tz;

class NotificationService {
  static final _plugin = FlutterLocalNotificationsPlugin();

  Future<void> initialize() async {
    tz.initializeTimeZones();

    const androidSettings = AndroidInitializationSettings('@mipmap/ic_launcher');
    const iosSettings = DarwinInitializationSettings(
      requestAlertPermission: true,
      requestBadgePermission: true,
      requestSoundPermission: true,
    );
    const settings = InitializationSettings(
      android: androidSettings,
      iOS: iosSettings,
    );
    await _plugin.initialize(settings);
  }

  Future<void> scheduleRepeating(int intervalMinutes) async {
    await _plugin.cancelAll();

    const details = NotificationDetails(
      android: AndroidNotificationDetails(
        'radhajap_channel',
        'Chant Reminders',
        channelDescription: 'Radha Naam chanting reminders',
        importance: Importance.high,
        priority: Priority.high,
      ),
      iOS: DarwinNotificationDetails(),
    );

    // Schedule for the next N intervals throughout the day
    final now = DateTime.now();
    for (int i = 1; i <= (16 * 60 ~/ intervalMinutes); i++) {
      final scheduledTime = now.add(Duration(minutes: intervalMinutes * i));
      await _plugin.zonedSchedule(
        i,
        '🌸 Radha Naam Smaran',
        'Time to chant! Radhe Radhe 🙏',
        _toTZDateTime(scheduledTime),
        details,
        androidScheduleMode: AndroidScheduleMode.exactAllowWhileIdle,
        uiLocalNotificationDateInterpretation:
            UILocalNotificationDateInterpretation.absoluteTime,
      );
    }
  }

  tz.TZDateTime _toTZDateTime(DateTime dt) {
    return tz.TZDateTime.from(dt, tz.local);
  }

  Future<void> cancelAll() => _plugin.cancelAll();
}