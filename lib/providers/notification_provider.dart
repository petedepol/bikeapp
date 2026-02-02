import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../data/services/notification_service.dart';

part 'notification_provider.g.dart';

/// Provider for notification settings
@riverpod
class NotificationSettingsNotifier extends _$NotificationSettingsNotifier {
  @override
  Future<NotificationSettings> build() async {
    final service = ref.read(notificationServiceProvider);

    final enabled = await service.areNotificationsEnabled();
    final reminderDays = await service.getReminderDays();

    return NotificationSettings(
      enabled: enabled,
      reminderDays: reminderDays,
    );
  }

  /// Toggle notifications on/off
  Future<void> setEnabled(bool enabled) async {
    final service = ref.read(notificationServiceProvider);

    if (enabled) {
      // Request permissions first
      final granted = await service.requestPermissions();
      if (!granted) {
        // Permission denied, don't enable
        return;
      }
    }

    await service.setNotificationsEnabled(enabled);

    state = AsyncData(
      state.valueOrNull?.copyWith(enabled: enabled) ??
      NotificationSettings(enabled: enabled, reminderDays: 7),
    );
  }

  /// Set reminder days
  Future<void> setReminderDays(int days) async {
    final service = ref.read(notificationServiceProvider);
    await service.setReminderDays(days);

    state = AsyncData(
      state.valueOrNull?.copyWith(reminderDays: days) ??
      NotificationSettings(enabled: false, reminderDays: days),
    );
  }
}

/// Provider to initialize notifications
@riverpod
Future<bool> notificationInit(Ref ref) async {
  final service = ref.read(notificationServiceProvider);
  return service.initialize();
}
