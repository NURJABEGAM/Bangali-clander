import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:flutter_tts/flutter_tts.dart';
import 'package:workmanager/workmanager.dart';
import 'package:riverpod/riverpod.dart';

class NotificationService {
  static final NotificationService _instance = NotificationService._internal();
  factory NotificationService() => _instance;
  NotificationService._internal();

  final FlutterLocalNotificationsPlugin _notifications = FlutterLocalNotificationsPlugin();
  FlutterTts? _tts;

  Future<void> initialize() async {
    const AndroidInitializationSettings androidSettings =
        AndroidInitializationSettings('@mipmap/ic_launcher');
    const DarwinInitializationSettings iosSettings = DarwinInitializationSettings();
    
    const InitializationSettings settings = InitializationSettings(
      android: androidSettings,
      iOS: iosSettings,
    );
    
    await _notifications.initialize(
      settings,
      onDidReceiveNotificationResponse: _onNotificationTap,
    );

    _tts = FlutterTts();
    await _tts?.setLanguage('bn-BD');
    await _tts?.setSpeechRate(0.8);
  }

  Future<void> showCalendarNotification({
    required String title,
    required String body,
    required String payload,
    bool speak = false,
  }) async {
    const AndroidNotificationDetails androidDetails = AndroidNotificationDetails(
      'calendar_notifications',
      'Calendar Notifications',
      channelDescription: 'Important calendar events and festivals',
      importance: Importance.high,
      priority: Priority.high,
      playSound: true,
    );

    const DarwinNotificationDetails iosDetails = DarwinNotificationDetails(
      presentAlert: true,
      presentBadge: true,
      presentSound: true,
    );

    const NotificationDetails notificationDetails = NotificationDetails(
      android: androidDetails,
      iOS: iosDetails,
    );

    await _notifications.show(
      DateTime.now().millisecondsSinceEpoch.remainder(100000),
      title,
      body,
      notificationDetails,
      payload: payload,
    );

    // Speak the notification if enabled
    if (speak && _tts != null) {
      await _tts?.speak('$title. $body');
    }
  }

  Future<void> showFestivalAlert({
    required String festival,
    required String date,
    bool speak = true,
  }) async {
    await showCalendarNotification(
      title: 'আজকের উৎসব',
      body: 'আজ $festival উৎসব। $date তারিখে।',
      payload: 'festival_$festival',
      speak: speak,
    );
  }

  Future<void> showShubhMuhurat({
    required String activity,
    required String time,
    bool speak = true,
  }) async {
    await showCalendarNotification(
      title: 'শুভ মুহূর্ত',
      body: '$activity-এর জন্য শুভ সময় $time।',
      payload: 'muhurat_$activity',
      speak: speak,
    );
  }

  Future<void> scheduleDailyNotifications() async {
    // Schedule daily calendar update at 6 AM
    await Workmanager().registerOneOffTask(
      DateTime.now().add(const Duration(days: 1)).copyWith(hour: 6, minute: 0),
      uniqueName: 'daily_calendar_update',
      existingWorkPolicy: ExistingWorkPolicy.replace,
    );

    // Schedule evening alerts at 6 PM
    await Workmanager().registerOneOffTask(
      DateTime.now().add(const Duration(days: 1)).copyWith(hour: 18, minute: 0),
      uniqueName: 'evening_alerts',
      existingWorkPolicy: ExistingWorkPolicy.replace,
    );
  }

  void _onNotificationTap(NotificationResponse response) {
    // Handle notification tap
    switch (response.notificationResponseType) {
      case NotificationResponseType.selectedNotification:
        // Handle notification selection
        break;
      case NotificationResponseType.dismissedNotification:
        // Handle notification dismissal
        break;
    }
  }

  Future<void> cancelAllNotifications() async {
    await _notifications.cancelAll();
  }
}

// WorkManager callback for background tasks
@pragma('vm:entry-point')
void callbackDispatcher() {
  Workmanager().executeTask((task, inputData) async {
    switch (task) {
      case 'daily_calendar_update':
        // Update calendar data
        break;
      case 'evening_alerts':
        // Check for evening alerts
        break;
    }
    return Future.value(true);
  });
}