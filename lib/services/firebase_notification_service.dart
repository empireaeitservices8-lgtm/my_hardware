import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';

/// Singleton service managing Firebase Cloud Messaging (FCM) and local notifications.
class FirebaseNotificationService {
  FirebaseNotificationService._internal();

  static final FirebaseNotificationService _instance =
      FirebaseNotificationService._internal();

  factory FirebaseNotificationService() => _instance;

  static FirebaseNotificationService get instance => _instance;

  final FlutterLocalNotificationsPlugin _localNotifications =
      FlutterLocalNotificationsPlugin();

  bool _isInitialized = false;

  static const AndroidNotificationChannel _defaultChannel =
      AndroidNotificationChannel(
    'high_importance_channel',
    'High Importance Notifications',
    description: 'Used for important application notifications.',
    importance: Importance.high,
  );

  /// Initializes notification permissions, local notification plugin,
  /// and foreground FCM listeners.
  Future<void> initialize({
    void Function(NotificationResponse response)? onNotificationTap,
    void Function(RemoteMessage message)? onMessageOpenedApp,
  }) async {
    if (_isInitialized) return;

    await _requestPermission();
    await _initLocalNotifications(onNotificationTap: onNotificationTap);
    await _configureForegroundHandling(onMessageOpenedApp: onMessageOpenedApp);

    _isInitialized = true;
  }

  Future<NotificationSettings> _requestPermission() async {
    final messaging = FirebaseMessaging.instance;
    final settings = await messaging.requestPermission(
      alert: true,
      badge: true,
      sound: true,
      provisional: false,
    );

    await messaging.setForegroundNotificationPresentationOptions(
      alert: true,
      badge: true,
      sound: true,
    );

    return settings;
  }

  Future<void> _initLocalNotifications({
    void Function(NotificationResponse response)? onNotificationTap,
  }) async {
    const androidSettings =
        AndroidInitializationSettings('@mipmap/ic_launcher');
    const darwinSettings = DarwinInitializationSettings(
      requestAlertPermission: false,
      requestBadgePermission: false,
      requestSoundPermission: false,
    );

    const initSettings = InitializationSettings(
      android: androidSettings,
      iOS: darwinSettings,
      macOS: darwinSettings,
    );

    await _localNotifications.initialize(
      initSettings,
      onDidReceiveNotificationResponse: onNotificationTap,
    );

    final androidPlugin =
        _localNotifications.resolvePlatformSpecificImplementation<
            AndroidFlutterLocalNotificationsPlugin>();
    await androidPlugin?.createNotificationChannel(_defaultChannel);
  }

  Future<void> _configureForegroundHandling({
    void Function(RemoteMessage message)? onMessageOpenedApp,
  }) async {
    FirebaseMessaging.onMessage.listen((RemoteMessage message) {
      showForegroundNotification(message);
    });

    if (onMessageOpenedApp != null) {
      FirebaseMessaging.onMessageOpenedApp.listen(onMessageOpenedApp);
    }
  }

  /// Displays a local heads-up notification when a push arrives in foreground.
  Future<void> showForegroundNotification(RemoteMessage message) async {
    final notification = message.notification;
    if (notification == null) return;

    final details = NotificationDetails(
      android: AndroidNotificationDetails(
        _defaultChannel.id,
        _defaultChannel.name,
        channelDescription: _defaultChannel.description,
        importance: Importance.high,
        priority: Priority.high,
      ),
      iOS: const DarwinNotificationDetails(
        presentAlert: true,
        presentBadge: true,
        presentSound: true,
      ),
    );

    await _localNotifications.show(
      notification.hashCode,
      notification.title,
      notification.body,
      details,
      payload: message.data.isEmpty ? null : message.data.toString(),
    );
  }

  /// Retrieves the current device FCM registration token.
  Future<String?> getToken() async {
    try {
      return await FirebaseMessaging.instance.getToken();
    } catch (e) {
      if (kDebugMode) {
        debugPrint('[FirebaseNotificationService] Failed to fetch FCM token: $e');
      }
      return null;
    }
  }

  /// Stream of refreshed FCM tokens.
  Stream<String> get onTokenRefresh => FirebaseMessaging.instance.onTokenRefresh;
}
