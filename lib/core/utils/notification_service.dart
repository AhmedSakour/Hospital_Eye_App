import 'dart:developer';

import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:timezone/data/latest.dart' as tz;
import 'package:timezone/timezone.dart' as tz;

abstract class NotificationService {
  static FlutterLocalNotificationsPlugin flutterLocalNotificationsPlugin =
      FlutterLocalNotificationsPlugin();
  static Future<void> init() async {
    tz.initializeTimeZones();

    const AndroidInitializationSettings initializationSettingsAndroid =
        AndroidInitializationSettings('@mipmap/ic_launcher');

    const InitializationSettings initializationSettings =
        InitializationSettings(
      android: initializationSettingsAndroid,
    );

    await flutterLocalNotificationsPlugin.initialize(initializationSettings);
    log(" Notifications initialized");
  }

  static Future<void> scheduleAppointmentReminder({
    required DateTime date,
    required String doctorName,
  }) async {
    final reminderDate = date.subtract(const Duration(days: 1));
    log('date: ${date.year}/${date.month}/${date.day}/${date.hour}/${date.minute}');
    log('reminderDate: ${reminderDate.year}/${reminderDate.month}/${reminderDate.day}/${reminderDate.hour}/${reminderDate.minute}');
    if (reminderDate.isBefore(DateTime.now())) {
      log(" وقت التذكير قد مضى بالفعل");
      return;
    }

    try {
      await flutterLocalNotificationsPlugin.zonedSchedule(
        0,
        'تذكير بالموعد 📅',
        'لديك غدا موعد مع الدكتور $doctorName الساعة '
            '${date.hour}:${date.minute.toString().padLeft(2, '0')}',
        tz.TZDateTime.from(reminderDate, tz.local),
        const NotificationDetails(
          android: AndroidNotificationDetails(
            'appointment_channel',
            'مواعيد المرضى',
            channelDescription: 'إشعارات تذكير المواعيد',
            importance: Importance.max,
            priority: Priority.high,
          ),
        ),
        androidScheduleMode: AndroidScheduleMode.exactAllowWhileIdle,
      );

      log('إشعار مجدول عند: $reminderDate');
    } catch (e) {
      log(' خطأ: $e');
    }
  }
}
