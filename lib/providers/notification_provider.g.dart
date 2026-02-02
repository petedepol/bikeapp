// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'notification_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

String _$notificationInitHash() => r'd3c7660a0565a605b7444304bdfb507295c7cc29';

/// Provider to initialize notifications
///
/// Copied from [notificationInit].
@ProviderFor(notificationInit)
final notificationInitProvider = AutoDisposeFutureProvider<bool>.internal(
  notificationInit,
  name: r'notificationInitProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$notificationInitHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
typedef NotificationInitRef = AutoDisposeFutureProviderRef<bool>;
String _$notificationSettingsNotifierHash() =>
    r'a4eaca7a3dfe664318dfbbcdc2580b7b9f7a5e5a';

/// Provider for notification settings
///
/// Copied from [NotificationSettingsNotifier].
@ProviderFor(NotificationSettingsNotifier)
final notificationSettingsNotifierProvider =
    AutoDisposeAsyncNotifierProvider<
      NotificationSettingsNotifier,
      NotificationSettings
    >.internal(
      NotificationSettingsNotifier.new,
      name: r'notificationSettingsNotifierProvider',
      debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
          ? null
          : _$notificationSettingsNotifierHash,
      dependencies: null,
      allTransitiveDependencies: null,
    );

typedef _$NotificationSettingsNotifier =
    AutoDisposeAsyncNotifier<NotificationSettings>;
// ignore_for_file: type=lint
// ignore_for_file: subtype_of_sealed_class, invalid_use_of_internal_member, invalid_use_of_visible_for_testing_member, deprecated_member_use_from_same_package
