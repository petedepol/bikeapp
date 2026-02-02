// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'alerts_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

String _$componentAlertsHash() => r'5beb0047c2c81ada04662c11572a4fe025c802e9';

/// Provider for component alerts (components needing service)
///
/// Copied from [componentAlerts].
@ProviderFor(componentAlerts)
final componentAlertsProvider =
    AutoDisposeFutureProvider<List<ComponentAlert>>.internal(
      componentAlerts,
      name: r'componentAlertsProvider',
      debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
          ? null
          : _$componentAlertsHash,
      dependencies: null,
      allTransitiveDependencies: null,
    );

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
typedef ComponentAlertsRef = AutoDisposeFutureProviderRef<List<ComponentAlert>>;
String _$alertCountsHash() => r'cc2e4a2f9ca29a7fcfcd96a0d80d377c8f6dbd3f';

/// Provider for alert counts by severity
///
/// Copied from [alertCounts].
@ProviderFor(alertCounts)
final alertCountsProvider =
    AutoDisposeFutureProvider<Map<AlertSeverity, int>>.internal(
      alertCounts,
      name: r'alertCountsProvider',
      debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
          ? null
          : _$alertCountsHash,
      dependencies: null,
      allTransitiveDependencies: null,
    );

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
typedef AlertCountsRef = AutoDisposeFutureProviderRef<Map<AlertSeverity, int>>;
String _$totalAlertCountHash() => r'5a5db7a964df30a2bbdc5dd6a6d495f51334b85b';

/// Provider for total alert count (for badges)
///
/// Copied from [totalAlertCount].
@ProviderFor(totalAlertCount)
final totalAlertCountProvider = AutoDisposeFutureProvider<int>.internal(
  totalAlertCount,
  name: r'totalAlertCountProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$totalAlertCountHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
typedef TotalAlertCountRef = AutoDisposeFutureProviderRef<int>;
// ignore_for_file: type=lint
// ignore_for_file: subtype_of_sealed_class, invalid_use_of_internal_member, invalid_use_of_visible_for_testing_member, deprecated_member_use_from_same_package
