import 'dart:io';
import 'package:beltei_is_app/configs/globle_config.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:get/get.dart';
import 'package:timezone/timezone.dart' as tz;
import 'package:timezone/data/latest.dart' as tz;
import 'package:flutter_timezone/flutter_timezone.dart';

class NotiService {
  final notificationsPlugin = FlutterLocalNotificationsPlugin();
  bool _isInitialized = false;
  bool get isInitialized => _isInitialized;

  // Initialize notifications
  Future<void> initNotification() async {
    if (_isInitialized) return;

    tz.initializeTimeZones();
    final TimezoneInfo currentTimeZone = await FlutterTimezone.getLocalTimezone();
    tz.setLocalLocation(tz.getLocation(currentTimeZone.identifier));
    debugPrint('Current Time Zone: ${currentTimeZone.identifier}');

    // Android initialization settings
    const initSettingsAndroid = AndroidInitializationSettings('@mipmap/ic_launcher');

    // iOS initialization settings
    const initSettingsIOS = DarwinInitializationSettings(
      requestAlertPermission: true,
      requestBadgePermission: true,
      requestSoundPermission: true,
    );

    // Initialization settings
    const initSettings = InitializationSettings(
      android: initSettingsAndroid,
      iOS: initSettingsIOS,
    );

    // Initialize with tap handler
    await notificationsPlugin.initialize(
      initSettings,
      onDidReceiveNotificationResponse: onDidReceiveNotificationResponse,
      onDidReceiveBackgroundNotificationResponse: notificationTapBackground,
    );

    // Handle app launched from terminated state via notification
    final details = await notificationsPlugin.getNotificationAppLaunchDetails();
    final response = details?.notificationResponse;
    final didLaunchFromNotification = details?.didNotificationLaunchApp ?? false;

    if (didLaunchFromNotification && response?.payload != null) {
      onDidReceiveNotificationResponse(response!); // Trigger manually
    }

    _isInitialized = true;

    // Check permission status for iOS
    if (Platform.isIOS) {
      final iosImplementation = notificationsPlugin.resolvePlatformSpecificImplementation<IOSFlutterLocalNotificationsPlugin>();
      final granted = await iosImplementation?.checkPermissions();
      if (granted?.isProvisionalEnabled == false && granted?.isAlertEnabled == false) {
        // Request permissions if not granted
        await iosImplementation?.requestPermissions(
          alert: true,
          badge: true,
          sound: true,
        );
      }
    }
  }

  // Notification details
  NotificationDetails notificationDetails() {
    const androidPlatformChannelSpecifics = AndroidNotificationDetails(
      'task_reminders',
      'Task Reminders',
      channelDescription: 'Notifications for task reminders and due dates',
      importance: Importance.max,
      priority: Priority.high,
      playSound: true,
      enableVibration: true,
      channelShowBadge: true,
    );

    const iOSPlatformChannelSpecifics = DarwinNotificationDetails(
      presentAlert: true,
      presentBadge: true,
      presentSound: true,
    );

    return NotificationDetails(
      android: androidPlatformChannelSpecifics,
      iOS: iOSPlatformChannelSpecifics,
    );
  }

  // Show notification
  Future<void> showNotification({
    int id = 0,
    String? title,
    String? body,
  }) async {
    if (!_isInitialized) {
      await initNotification();
    }
    await notificationsPlugin.show(
      id,
      title,
      body,
      notificationDetails(),
      payload: 'todo',
    );
  }

  // Schedule a notification for a task
  Future<void> scheduleTaskNotification({
    required int id,
    required String title,
    required String body,
    required String date,
    required String time,
    required String payload,
  }) async {
    if (!_isInitialized) {
      await initNotification();
    }

    final dateParts = date.split('-');
    if (dateParts.length != 3) {
      debugPrint('Invalid date format: $date');
      return;
    }
    final timeParts = time.split(':');
    if (timeParts.length != 2) {
      debugPrint('Invalid time format: $time');
      return;
    }

    try {
      final scheduledDate = DateTime(
        int.parse(dateParts[2]), // Year
        int.parse(dateParts[1]), // Month
        int.parse(dateParts[0]), // Day
        int.parse(timeParts[0]), // Hour
        int.parse(timeParts[1]), // Minute
      );
      final tzScheduledDate = tz.TZDateTime.from(scheduledDate, tz.local);
      final now = tz.TZDateTime.now(tz.local);
      debugPrint('Scheduling notification for task $id: $title at $tzScheduledDate');
      debugPrint('Current time: $now');

      if (tzScheduledDate.isBefore(now)) {
        debugPrint('Scheduled time $tzScheduledDate is in the past, skipping');
        return;
      }

      await notificationsPlugin.zonedSchedule(
        id,
        title,
        body,
        tzScheduledDate,
        notificationDetails(),
        androidScheduleMode: AndroidScheduleMode.inexactAllowWhileIdle,
        // uiLocalNotificationDateInterpretation: UILocalNotificationDateInterpretation.absoluteTime,
        matchDateTimeComponents: DateTimeComponents.dateAndTime,
        payload: 'todo', // add payload
      );
      debugPrint('Notification scheduled successfully for task $id at $tzScheduledDate');
    } catch (e) {
      debugPrint('Error scheduling notification for task $id: $e');
    }
  }

  // Cancel a specific notification
  Future<void> cancelNotification() async {
    await notificationsPlugin.cancelAll();
  }

  void onDidReceiveNotificationResponse(NotificationResponse notificationResponse) async {
    final String? payload = notificationResponse.payload;
    if (notificationResponse.payload != null) {
      debugPrint('notification payload: $payload');
    }
    await Get.toNamed('/todolist');
  }

  @pragma('vm:entry-point')
  static void notificationTapBackground(NotificationResponse notificationResponse) {
    final String? payload = notificationResponse.payload;
    if (notificationResponse.payload != null) {
      debugPrint('notification payload: $payload');
    }
    Get.toNamed('/todolist');
  }
}

class FirebaseNotificationService {
  final FirebaseMessaging _messaging = FirebaseMessaging.instance;
  final storage = GlobalConfig();

  Future<void> initNotification() async {
    // final accessToken = GlobalConfig.accessToken;
    // final refreshToken = GlobalConfig.refreshToken;
    // final smsRefreshToken = GlobalConfig.smsRefreshToken;

    // print("📞 Notification: \n Access($accessToken), \n SMS($smsRefreshToken), \n Refresh($refreshToken)");

    NotificationSettings settings = await _messaging.requestPermission(
      alert: true,
      badge: true,
      sound: true,
    );

    if (settings.authorizationStatus == AuthorizationStatus.authorized) {
      debugPrint('User granted permission');

      String? token;

      if (Platform.isIOS) {
        String? apnsToken = await _messaging.getAPNSToken();

        if (apnsToken == null) {
          await Future.delayed(const Duration(seconds: 3));
          apnsToken = await _messaging.getAPNSToken();
        }

        if (apnsToken != null) {
          token = await _messaging.getToken();
        } else {
          debugPrint("APNS Token still null - Check Xcode Capabilities & Certificates");
        }
      } else {
        token = await _messaging.getToken();
      }

      if (token != null) {
        await GlobalConfig.saveTokens(valueFcm: token);
      } else {
        debugPrint("មិនទាន់អាចយក FCM Token បានទេ");
      }

      _initPushNotifications();
    } else {
      debugPrint('User declined or has not accepted permission');
    }
  }

  void _initPushNotifications() {
    // Handle notification when app is in foreground
    FirebaseMessaging.onMessage.listen((RemoteMessage message) {
      debugPrint("Received foreground message: ${message.notification?.title}");
    });
  }
}
