import 'package:flutter/foundation.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

part 'notification_service.g.dart';

/// Service for handling local notifications
class NotificationService {
  final FlutterLocalNotificationsPlugin _notifications;
  final FlutterSecureStorage _secureStorage;
  bool _initialized = false;

  static const String _notificationsEnabledKey = 'notifications_enabled';
  static const String _reminderDaysKey = 'reminder_days_before';

  NotificationService({
    FlutterLocalNotificationsPlugin? notifications,
    FlutterSecureStorage? secureStorage,
  })  : _notifications = notifications ?? FlutterLocalNotificationsPlugin(),
        _secureStorage = secureStorage ?? const FlutterSecureStorage();

  /// Initialize the notification service
  Future<bool> initialize() async {
    if (_initialized) return true;

    const androidSettings = AndroidInitializationSettings('@mipmap/ic_launcher');
    const iosSettings = DarwinInitializationSettings(
      requestAlertPermission: false,
      requestBadgePermission: false,
      requestSoundPermission: false,
    );

    const initSettings = InitializationSettings(
      android: androidSettings,
      iOS: iosSettings,
    );

    final result = await _notifications.initialize(
      initSettings,
      onDidReceiveNotificationResponse: _onNotificationTapped,
    );

    _initialized = result ?? false;
    return _initialized;
  }

  /// Request notification permissions
  Future<bool> requestPermissions() async {
    // Android 13+ requires explicit permission
    final androidPlugin = _notifications
        .resolvePlatformSpecificImplementation<AndroidFlutterLocalNotificationsPlugin>();

    if (androidPlugin != null) {
      final granted = await androidPlugin.requestNotificationsPermission();
      return granted ?? false;
    }

    // iOS
    final iosPlugin = _notifications
        .resolvePlatformSpecificImplementation<IOSFlutterLocalNotificationsPlugin>();

    if (iosPlugin != null) {
      final granted = await iosPlugin.requestPermissions(
        alert: true,
        badge: true,
        sound: true,
      );
      return granted ?? false;
    }

    return true;
  }

  /// Check if notifications are enabled
  Future<bool> areNotificationsEnabled() async {
    final value = await _secureStorage.read(key: _notificationsEnabledKey);
    return value == 'true';
  }

  /// Set notifications enabled/disabled
  Future<void> setNotificationsEnabled(bool enabled) async {
    await _secureStorage.write(
      key: _notificationsEnabledKey,
      value: enabled.toString(),
    );

    if (!enabled) {
      await cancelAllNotifications();
    }
  }

  /// Get reminder days before service is due
  Future<int> getReminderDays() async {
    final value = await _secureStorage.read(key: _reminderDaysKey);
    return int.tryParse(value ?? '7') ?? 7;
  }

  /// Set reminder days before service is due
  Future<void> setReminderDays(int days) async {
    await _secureStorage.write(
      key: _reminderDaysKey,
      value: days.toString(),
    );
  }

  /// Show a component service due notification
  Future<void> showServiceDueNotification({
    required int id,
    required String componentName,
    required String bikeName,
    required int wearPercentage,
  }) async {
    final enabled = await areNotificationsEnabled();
    if (!enabled) return;

    final androidDetails = AndroidNotificationDetails(
      'service_due',
      'Service Due',
      channelDescription: 'Notifications when components need service',
      importance: Importance.high,
      priority: Priority.high,
      icon: '@mipmap/ic_launcher',
    );

    final iosDetails = DarwinNotificationDetails(
      presentAlert: true,
      presentBadge: true,
      presentSound: true,
    );

    final details = NotificationDetails(
      android: androidDetails,
      iOS: iosDetails,
    );

    String title;
    String body;

    if (wearPercentage >= 100) {
      title = '⚠️ Service Overdue: $componentName';
      body = '$bikeName - This component is past its service interval!';
    } else if (wearPercentage >= 90) {
      title = '🔴 Service Due Soon: $componentName';
      body = '$bikeName - $wearPercentage% wear. Service recommended.';
    } else {
      title = '🟡 Maintenance Reminder: $componentName';
      body = '$bikeName - $wearPercentage% wear. Plan your service.';
    }

    await _notifications.show(id, title, body, details);
  }

  /// Schedule a notification for a future date
  Future<void> scheduleServiceReminder({
    required int id,
    required String componentName,
    required String bikeName,
    required DateTime scheduledDate,
  }) async {
    final enabled = await areNotificationsEnabled();
    if (!enabled) return;

    // For now, we'll use immediate notifications
    // In production, you'd use zonedSchedule with timezone package
    debugPrint('Would schedule notification for $componentName on $scheduledDate');
  }

  /// Cancel a specific notification
  Future<void> cancelNotification(int id) async {
    await _notifications.cancel(id);
  }

  /// Cancel all notifications
  Future<void> cancelAllNotifications() async {
    await _notifications.cancelAll();
  }

  /// Handle notification tap
  void _onNotificationTapped(NotificationResponse response) {
    debugPrint('Notification tapped: ${response.payload}');
    // Navigate to the relevant screen based on payload
    // This would typically use a navigation service or callback
  }
}

/// Provider for NotificationService
@riverpod
NotificationService notificationService(Ref ref) {
  return NotificationService();
}

/// Notification settings state
class NotificationSettings {
  final bool enabled;
  final int reminderDays;

  const NotificationSettings({
    required this.enabled,
    required this.reminderDays,
  });

  NotificationSettings copyWith({
    bool? enabled,
    int? reminderDays,
  }) {
    return NotificationSettings(
      enabled: enabled ?? this.enabled,
      reminderDays: reminderDays ?? this.reminderDays,
    );
  }
}
