// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'stats_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

String _$userStatsHash() => r'74b68a804be14f811b5116f89ae9b02555dd8fcf';

/// Provider for user statistics
///
/// Copied from [userStats].
@ProviderFor(userStats)
final userStatsProvider = AutoDisposeFutureProvider<UserStats>.internal(
  userStats,
  name: r'userStatsProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$userStatsHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
typedef UserStatsRef = AutoDisposeFutureProviderRef<UserStats>;
String _$monthlyRidingDataHash() => r'765fb3a4f6fa1f284c137139fb434292910a29b9';

/// Provider for monthly riding data (last 6 months)
///
/// Copied from [monthlyRidingData].
@ProviderFor(monthlyRidingData)
final monthlyRidingDataProvider =
    AutoDisposeFutureProvider<List<MonthlyData>>.internal(
      monthlyRidingData,
      name: r'monthlyRidingDataProvider',
      debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
          ? null
          : _$monthlyRidingDataHash,
      dependencies: null,
      allTransitiveDependencies: null,
    );

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
typedef MonthlyRidingDataRef = AutoDisposeFutureProviderRef<List<MonthlyData>>;
// ignore_for_file: type=lint
// ignore_for_file: subtype_of_sealed_class, invalid_use_of_internal_member, invalid_use_of_visible_for_testing_member, deprecated_member_use_from_same_package
