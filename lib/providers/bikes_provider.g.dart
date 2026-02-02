// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'bikes_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

String _$bikeByIdHash() => r'8c7bbaba4cf0ba4568e316ad03ca44d41295111c';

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

/// Provider for a single bike by ID
///
/// Copied from [bikeById].
@ProviderFor(bikeById)
const bikeByIdProvider = BikeByIdFamily();

/// Provider for a single bike by ID
///
/// Copied from [bikeById].
class BikeByIdFamily extends Family<AsyncValue<BikeModel?>> {
  /// Provider for a single bike by ID
  ///
  /// Copied from [bikeById].
  const BikeByIdFamily();

  /// Provider for a single bike by ID
  ///
  /// Copied from [bikeById].
  BikeByIdProvider call(String bikeId) {
    return BikeByIdProvider(bikeId);
  }

  @override
  BikeByIdProvider getProviderOverride(covariant BikeByIdProvider provider) {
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
  String? get name => r'bikeByIdProvider';
}

/// Provider for a single bike by ID
///
/// Copied from [bikeById].
class BikeByIdProvider extends AutoDisposeFutureProvider<BikeModel?> {
  /// Provider for a single bike by ID
  ///
  /// Copied from [bikeById].
  BikeByIdProvider(String bikeId)
    : this._internal(
        (ref) => bikeById(ref as BikeByIdRef, bikeId),
        from: bikeByIdProvider,
        name: r'bikeByIdProvider',
        debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
            ? null
            : _$bikeByIdHash,
        dependencies: BikeByIdFamily._dependencies,
        allTransitiveDependencies: BikeByIdFamily._allTransitiveDependencies,
        bikeId: bikeId,
      );

  BikeByIdProvider._internal(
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
  Override overrideWith(
    FutureOr<BikeModel?> Function(BikeByIdRef provider) create,
  ) {
    return ProviderOverride(
      origin: this,
      override: BikeByIdProvider._internal(
        (ref) => create(ref as BikeByIdRef),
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
  AutoDisposeFutureProviderElement<BikeModel?> createElement() {
    return _BikeByIdProviderElement(this);
  }

  @override
  bool operator ==(Object other) {
    return other is BikeByIdProvider && other.bikeId == bikeId;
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
mixin BikeByIdRef on AutoDisposeFutureProviderRef<BikeModel?> {
  /// The parameter `bikeId` of this provider.
  String get bikeId;
}

class _BikeByIdProviderElement
    extends AutoDisposeFutureProviderElement<BikeModel?>
    with BikeByIdRef {
  _BikeByIdProviderElement(super.provider);

  @override
  String get bikeId => (origin as BikeByIdProvider).bikeId;
}

String _$bikesNotifierHash() => r'0f55d8ae01b91b159e0281bbd85a16d1d76c72b2';

/// Provider for the list of bikes
///
/// Copied from [BikesNotifier].
@ProviderFor(BikesNotifier)
final bikesNotifierProvider =
    AutoDisposeAsyncNotifierProvider<BikesNotifier, List<BikeModel>>.internal(
      BikesNotifier.new,
      name: r'bikesNotifierProvider',
      debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
          ? null
          : _$bikesNotifierHash,
      dependencies: null,
      allTransitiveDependencies: null,
    );

typedef _$BikesNotifier = AutoDisposeAsyncNotifier<List<BikeModel>>;
// ignore_for_file: type=lint
// ignore_for_file: subtype_of_sealed_class, invalid_use_of_internal_member, invalid_use_of_visible_for_testing_member, deprecated_member_use_from_same_package
