// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'strava_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

String _$stravaBikesHash() => r'967b6fd38369afd0a6b652aaad1b978b82b52737';

/// Provider for Strava bikes (gear)
///
/// Copied from [stravaBikes].
@ProviderFor(stravaBikes)
final stravaBikesProvider =
    AutoDisposeFutureProvider<List<StravaGear>>.internal(
      stravaBikes,
      name: r'stravaBikesProvider',
      debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
          ? null
          : _$stravaBikesHash,
      dependencies: null,
      allTransitiveDependencies: null,
    );

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
typedef StravaBikesRef = AutoDisposeFutureProviderRef<List<StravaGear>>;
String _$stravaNotifierHash() => r'3a6f903a75ce986106b72bb4e5a1a9c138798a30';

/// Provider for Strava connection status
///
/// Copied from [StravaNotifier].
@ProviderFor(StravaNotifier)
final stravaNotifierProvider =
    AutoDisposeAsyncNotifierProvider<StravaNotifier, StravaStatus>.internal(
      StravaNotifier.new,
      name: r'stravaNotifierProvider',
      debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
          ? null
          : _$stravaNotifierHash,
      dependencies: null,
      allTransitiveDependencies: null,
    );

typedef _$StravaNotifier = AutoDisposeAsyncNotifier<StravaStatus>;
String _$stravaSyncNotifierHash() =>
    r'f91ced474820e7b38e4d0b660eb3cfa23f2f6812';

/// Provider for syncing state
///
/// Copied from [StravaSyncNotifier].
@ProviderFor(StravaSyncNotifier)
final stravaSyncNotifierProvider =
    AutoDisposeNotifierProvider<
      StravaSyncNotifier,
      AsyncValue<StravaSyncResult?>
    >.internal(
      StravaSyncNotifier.new,
      name: r'stravaSyncNotifierProvider',
      debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
          ? null
          : _$stravaSyncNotifierHash,
      dependencies: null,
      allTransitiveDependencies: null,
    );

typedef _$StravaSyncNotifier =
    AutoDisposeNotifier<AsyncValue<StravaSyncResult?>>;
// ignore_for_file: type=lint
// ignore_for_file: subtype_of_sealed_class, invalid_use_of_internal_member, invalid_use_of_visible_for_testing_member, deprecated_member_use_from_same_package
