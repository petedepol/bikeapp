// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'rides_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

String _$recentRidesHash() => r'c5886a4d574f2c74d9f07a34fea5f77b04740921';

/// Copied from Dart SDK
class _SystemHash {
  _SystemHash._();

  static int combine(int hash, int value) {
    // ignore: parameter_assignments
    hash = 0x1fffffff & (hash + value);
    // ignore: parameter_assignments
    hash = 0x1fffffff & (hash + ((0x0007ffff & hash) << 10));
    return hash ^ (hash >> 6);
  }

  static int finish(int hash) {
    // ignore: parameter_assignments
    hash = 0x1fffffff & (hash + ((0x03ffffff & hash) << 3));
    // ignore: parameter_assignments
    hash = hash ^ (hash >> 11);
    return 0x1fffffff & (hash + ((0x00003fff & hash) << 15));
  }
}

/// Provider for recent rides of a bike
///
/// Copied from [recentRides].
@ProviderFor(recentRides)
const recentRidesProvider = RecentRidesFamily();

/// Provider for recent rides of a bike
///
/// Copied from [recentRides].
class RecentRidesFamily extends Family<AsyncValue<List<RideModel>>> {
  /// Provider for recent rides of a bike
  ///
  /// Copied from [recentRides].
  const RecentRidesFamily();

  /// Provider for recent rides of a bike
  ///
  /// Copied from [recentRides].
  RecentRidesProvider call(String bikeId, {int limit = 5}) {
    return RecentRidesProvider(bikeId, limit: limit);
  }

  @override
  RecentRidesProvider getProviderOverride(
    covariant RecentRidesProvider provider,
  ) {
    return call(provider.bikeId, limit: provider.limit);
  }

  static const Iterable<ProviderOrFamily>? _dependencies = null;

  @override
  Iterable<ProviderOrFamily>? get dependencies => _dependencies;

  static const Iterable<ProviderOrFamily>? _allTransitiveDependencies = null;

  @override
  Iterable<ProviderOrFamily>? get allTransitiveDependencies =>
      _allTransitiveDependencies;

  @override
  String? get name => r'recentRidesProvider';
}

/// Provider for recent rides of a bike
///
/// Copied from [recentRides].
class RecentRidesProvider extends AutoDisposeFutureProvider<List<RideModel>> {
  /// Provider for recent rides of a bike
  ///
  /// Copied from [recentRides].
  RecentRidesProvider(String bikeId, {int limit = 5})
    : this._internal(
        (ref) => recentRides(ref as RecentRidesRef, bikeId, limit: limit),
        from: recentRidesProvider,
        name: r'recentRidesProvider',
        debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
            ? null
            : _$recentRidesHash,
        dependencies: RecentRidesFamily._dependencies,
        allTransitiveDependencies: RecentRidesFamily._allTransitiveDependencies,
        bikeId: bikeId,
        limit: limit,
      );

  RecentRidesProvider._internal(
    super._createNotifier, {
    required super.name,
    required super.dependencies,
    required super.allTransitiveDependencies,
    required super.debugGetCreateSourceHash,
    required super.from,
    required this.bikeId,
    required this.limit,
  }) : super.internal();

  final String bikeId;
  final int limit;

  @override
  Override overrideWith(
    FutureOr<List<RideModel>> Function(RecentRidesRef provider) create,
  ) {
    return ProviderOverride(
      origin: this,
      override: RecentRidesProvider._internal(
        (ref) => create(ref as RecentRidesRef),
        from: from,
        name: null,
        dependencies: null,
        allTransitiveDependencies: null,
        debugGetCreateSourceHash: null,
        bikeId: bikeId,
        limit: limit,
      ),
    );
  }

  @override
  AutoDisposeFutureProviderElement<List<RideModel>> createElement() {
    return _RecentRidesProviderElement(this);
  }

  @override
  bool operator ==(Object other) {
    return other is RecentRidesProvider &&
        other.bikeId == bikeId &&
        other.limit == limit;
  }

  @override
  int get hashCode {
    var hash = _SystemHash.combine(0, runtimeType.hashCode);
    hash = _SystemHash.combine(hash, bikeId.hashCode);
    hash = _SystemHash.combine(hash, limit.hashCode);

    return _SystemHash.finish(hash);
  }
}

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
mixin RecentRidesRef on AutoDisposeFutureProviderRef<List<RideModel>> {
  /// The parameter `bikeId` of this provider.
  String get bikeId;

  /// The parameter `limit` of this provider.
  int get limit;
}

class _RecentRidesProviderElement
    extends AutoDisposeFutureProviderElement<List<RideModel>>
    with RecentRidesRef {
  _RecentRidesProviderElement(super.provider);

  @override
  String get bikeId => (origin as RecentRidesProvider).bikeId;
  @override
  int get limit => (origin as RecentRidesProvider).limit;
}

String _$ridesNotifierHash() => r'067753ee9db256a521423cb4440d97c17a4ffae7';

abstract class _$RidesNotifier
    extends BuildlessAutoDisposeAsyncNotifier<List<RideModel>> {
  late final String bikeId;

  FutureOr<List<RideModel>> build(String bikeId);
}

/// Provider for rides of a specific bike
///
/// Copied from [RidesNotifier].
@ProviderFor(RidesNotifier)
const ridesNotifierProvider = RidesNotifierFamily();

/// Provider for rides of a specific bike
///
/// Copied from [RidesNotifier].
class RidesNotifierFamily extends Family<AsyncValue<List<RideModel>>> {
  /// Provider for rides of a specific bike
  ///
  /// Copied from [RidesNotifier].
  const RidesNotifierFamily();

  /// Provider for rides of a specific bike
  ///
  /// Copied from [RidesNotifier].
  RidesNotifierProvider call(String bikeId) {
    return RidesNotifierProvider(bikeId);
  }

  @override
  RidesNotifierProvider getProviderOverride(
    covariant RidesNotifierProvider provider,
  ) {
    return call(provider.bikeId);
  }

  static const Iterable<ProviderOrFamily>? _dependencies = null;

  @override
  Iterable<ProviderOrFamily>? get dependencies => _dependencies;

  static const Iterable<ProviderOrFamily>? _allTransitiveDependencies = null;

  @override
  Iterable<ProviderOrFamily>? get allTransitiveDependencies =>
      _allTransitiveDependencies;

  @override
  String? get name => r'ridesNotifierProvider';
}

/// Provider for rides of a specific bike
///
/// Copied from [RidesNotifier].
class RidesNotifierProvider
    extends
        AutoDisposeAsyncNotifierProviderImpl<RidesNotifier, List<RideModel>> {
  /// Provider for rides of a specific bike
  ///
  /// Copied from [RidesNotifier].
  RidesNotifierProvider(String bikeId)
    : this._internal(
        () => RidesNotifier()..bikeId = bikeId,
        from: ridesNotifierProvider,
        name: r'ridesNotifierProvider',
        debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
            ? null
            : _$ridesNotifierHash,
        dependencies: RidesNotifierFamily._dependencies,
        allTransitiveDependencies:
            RidesNotifierFamily._allTransitiveDependencies,
        bikeId: bikeId,
      );

  RidesNotifierProvider._internal(
    super._createNotifier, {
    required super.name,
    required super.dependencies,
    required super.allTransitiveDependencies,
    required super.debugGetCreateSourceHash,
    required super.from,
    required this.bikeId,
  }) : super.internal();

  final String bikeId;

  @override
  FutureOr<List<RideModel>> runNotifierBuild(covariant RidesNotifier notifier) {
    return notifier.build(bikeId);
  }

  @override
  Override overrideWith(RidesNotifier Function() create) {
    return ProviderOverride(
      origin: this,
      override: RidesNotifierProvider._internal(
        () => create()..bikeId = bikeId,
        from: from,
        name: null,
        dependencies: null,
        allTransitiveDependencies: null,
        debugGetCreateSourceHash: null,
        bikeId: bikeId,
      ),
    );
  }

  @override
  AutoDisposeAsyncNotifierProviderElement<RidesNotifier, List<RideModel>>
  createElement() {
    return _RidesNotifierProviderElement(this);
  }

  @override
  bool operator ==(Object other) {
    return other is RidesNotifierProvider && other.bikeId == bikeId;
  }

  @override
  int get hashCode {
    var hash = _SystemHash.combine(0, runtimeType.hashCode);
    hash = _SystemHash.combine(hash, bikeId.hashCode);

    return _SystemHash.finish(hash);
  }
}

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
mixin RidesNotifierRef on AutoDisposeAsyncNotifierProviderRef<List<RideModel>> {
  /// The parameter `bikeId` of this provider.
  String get bikeId;
}

class _RidesNotifierProviderElement
    extends
        AutoDisposeAsyncNotifierProviderElement<RidesNotifier, List<RideModel>>
    with RidesNotifierRef {
  _RidesNotifierProviderElement(super.provider);

  @override
  String get bikeId => (origin as RidesNotifierProvider).bikeId;
}

// ignore_for_file: type=lint
// ignore_for_file: subtype_of_sealed_class, invalid_use_of_internal_member, invalid_use_of_visible_for_testing_member, deprecated_member_use_from_same_package
