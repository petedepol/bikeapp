// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'components_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

String _$componentWithIntervalHash() =>
    r'1eb0edb1eb14f1bcb6b5f85d82e9400dabff6562';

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

/// Provider for a single component with its service interval
///
/// Copied from [componentWithInterval].
@ProviderFor(componentWithInterval)
const componentWithIntervalProvider = ComponentWithIntervalFamily();

/// Provider for a single component with its service interval
///
/// Copied from [componentWithInterval].
class ComponentWithIntervalFamily
    extends Family<AsyncValue<ComponentWithInterval?>> {
  /// Provider for a single component with its service interval
  ///
  /// Copied from [componentWithInterval].
  const ComponentWithIntervalFamily();

  /// Provider for a single component with its service interval
  ///
  /// Copied from [componentWithInterval].
  ComponentWithIntervalProvider call(String componentId) {
    return ComponentWithIntervalProvider(componentId);
  }

  @override
  ComponentWithIntervalProvider getProviderOverride(
    covariant ComponentWithIntervalProvider provider,
  ) {
    return call(provider.componentId);
  }

  static const Iterable<ProviderOrFamily>? _dependencies = null;

  @override
  Iterable<ProviderOrFamily>? get dependencies => _dependencies;

  static const Iterable<ProviderOrFamily>? _allTransitiveDependencies = null;

  @override
  Iterable<ProviderOrFamily>? get allTransitiveDependencies =>
      _allTransitiveDependencies;

  @override
  String? get name => r'componentWithIntervalProvider';
}

/// Provider for a single component with its service interval
///
/// Copied from [componentWithInterval].
class ComponentWithIntervalProvider
    extends AutoDisposeFutureProvider<ComponentWithInterval?> {
  /// Provider for a single component with its service interval
  ///
  /// Copied from [componentWithInterval].
  ComponentWithIntervalProvider(String componentId)
    : this._internal(
        (ref) =>
            componentWithInterval(ref as ComponentWithIntervalRef, componentId),
        from: componentWithIntervalProvider,
        name: r'componentWithIntervalProvider',
        debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
            ? null
            : _$componentWithIntervalHash,
        dependencies: ComponentWithIntervalFamily._dependencies,
        allTransitiveDependencies:
            ComponentWithIntervalFamily._allTransitiveDependencies,
        componentId: componentId,
      );

  ComponentWithIntervalProvider._internal(
    super._createNotifier, {
    required super.name,
    required super.dependencies,
    required super.allTransitiveDependencies,
    required super.debugGetCreateSourceHash,
    required super.from,
    required this.componentId,
  }) : super.internal();

  final String componentId;

  @override
  Override overrideWith(
    FutureOr<ComponentWithInterval?> Function(ComponentWithIntervalRef provider)
    create,
  ) {
    return ProviderOverride(
      origin: this,
      override: ComponentWithIntervalProvider._internal(
        (ref) => create(ref as ComponentWithIntervalRef),
        from: from,
        name: null,
        dependencies: null,
        allTransitiveDependencies: null,
        debugGetCreateSourceHash: null,
        componentId: componentId,
      ),
    );
  }

  @override
  AutoDisposeFutureProviderElement<ComponentWithInterval?> createElement() {
    return _ComponentWithIntervalProviderElement(this);
  }

  @override
  bool operator ==(Object other) {
    return other is ComponentWithIntervalProvider &&
        other.componentId == componentId;
  }

  @override
  int get hashCode {
    var hash = _SystemHash.combine(0, runtimeType.hashCode);
    hash = _SystemHash.combine(hash, componentId.hashCode);

    return _SystemHash.finish(hash);
  }
}

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
mixin ComponentWithIntervalRef
    on AutoDisposeFutureProviderRef<ComponentWithInterval?> {
  /// The parameter `componentId` of this provider.
  String get componentId;
}

class _ComponentWithIntervalProviderElement
    extends AutoDisposeFutureProviderElement<ComponentWithInterval?>
    with ComponentWithIntervalRef {
  _ComponentWithIntervalProviderElement(super.provider);

  @override
  String get componentId =>
      (origin as ComponentWithIntervalProvider).componentId;
}

String _$serviceHistoryHash() => r'7efcf7808b3f1181e89066915d1c727d33e82887';

/// Provider for service history of a component
///
/// Copied from [serviceHistory].
@ProviderFor(serviceHistory)
const serviceHistoryProvider = ServiceHistoryFamily();

/// Provider for service history of a component
///
/// Copied from [serviceHistory].
class ServiceHistoryFamily
    extends Family<AsyncValue<List<ServiceHistoryModel>>> {
  /// Provider for service history of a component
  ///
  /// Copied from [serviceHistory].
  const ServiceHistoryFamily();

  /// Provider for service history of a component
  ///
  /// Copied from [serviceHistory].
  ServiceHistoryProvider call(String componentId) {
    return ServiceHistoryProvider(componentId);
  }

  @override
  ServiceHistoryProvider getProviderOverride(
    covariant ServiceHistoryProvider provider,
  ) {
    return call(provider.componentId);
  }

  static const Iterable<ProviderOrFamily>? _dependencies = null;

  @override
  Iterable<ProviderOrFamily>? get dependencies => _dependencies;

  static const Iterable<ProviderOrFamily>? _allTransitiveDependencies = null;

  @override
  Iterable<ProviderOrFamily>? get allTransitiveDependencies =>
      _allTransitiveDependencies;

  @override
  String? get name => r'serviceHistoryProvider';
}

/// Provider for service history of a component
///
/// Copied from [serviceHistory].
class ServiceHistoryProvider
    extends AutoDisposeFutureProvider<List<ServiceHistoryModel>> {
  /// Provider for service history of a component
  ///
  /// Copied from [serviceHistory].
  ServiceHistoryProvider(String componentId)
    : this._internal(
        (ref) => serviceHistory(ref as ServiceHistoryRef, componentId),
        from: serviceHistoryProvider,
        name: r'serviceHistoryProvider',
        debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
            ? null
            : _$serviceHistoryHash,
        dependencies: ServiceHistoryFamily._dependencies,
        allTransitiveDependencies:
            ServiceHistoryFamily._allTransitiveDependencies,
        componentId: componentId,
      );

  ServiceHistoryProvider._internal(
    super._createNotifier, {
    required super.name,
    required super.dependencies,
    required super.allTransitiveDependencies,
    required super.debugGetCreateSourceHash,
    required super.from,
    required this.componentId,
  }) : super.internal();

  final String componentId;

  @override
  Override overrideWith(
    FutureOr<List<ServiceHistoryModel>> Function(ServiceHistoryRef provider)
    create,
  ) {
    return ProviderOverride(
      origin: this,
      override: ServiceHistoryProvider._internal(
        (ref) => create(ref as ServiceHistoryRef),
        from: from,
        name: null,
        dependencies: null,
        allTransitiveDependencies: null,
        debugGetCreateSourceHash: null,
        componentId: componentId,
      ),
    );
  }

  @override
  AutoDisposeFutureProviderElement<List<ServiceHistoryModel>> createElement() {
    return _ServiceHistoryProviderElement(this);
  }

  @override
  bool operator ==(Object other) {
    return other is ServiceHistoryProvider && other.componentId == componentId;
  }

  @override
  int get hashCode {
    var hash = _SystemHash.combine(0, runtimeType.hashCode);
    hash = _SystemHash.combine(hash, componentId.hashCode);

    return _SystemHash.finish(hash);
  }
}

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
mixin ServiceHistoryRef
    on AutoDisposeFutureProviderRef<List<ServiceHistoryModel>> {
  /// The parameter `componentId` of this provider.
  String get componentId;
}

class _ServiceHistoryProviderElement
    extends AutoDisposeFutureProviderElement<List<ServiceHistoryModel>>
    with ServiceHistoryRef {
  _ServiceHistoryProviderElement(super.provider);

  @override
  String get componentId => (origin as ServiceHistoryProvider).componentId;
}

String _$componentsNotifierHash() =>
    r'bb8842898d4adf1811d5dd704740ea80612388a0';

abstract class _$ComponentsNotifier
    extends BuildlessAutoDisposeAsyncNotifier<List<ComponentModel>> {
  late final String bikeId;

  FutureOr<List<ComponentModel>> build(String bikeId);
}

/// Provider for components of a specific bike
///
/// Copied from [ComponentsNotifier].
@ProviderFor(ComponentsNotifier)
const componentsNotifierProvider = ComponentsNotifierFamily();

/// Provider for components of a specific bike
///
/// Copied from [ComponentsNotifier].
class ComponentsNotifierFamily
    extends Family<AsyncValue<List<ComponentModel>>> {
  /// Provider for components of a specific bike
  ///
  /// Copied from [ComponentsNotifier].
  const ComponentsNotifierFamily();

  /// Provider for components of a specific bike
  ///
  /// Copied from [ComponentsNotifier].
  ComponentsNotifierProvider call(String bikeId) {
    return ComponentsNotifierProvider(bikeId);
  }

  @override
  ComponentsNotifierProvider getProviderOverride(
    covariant ComponentsNotifierProvider provider,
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
  String? get name => r'componentsNotifierProvider';
}

/// Provider for components of a specific bike
///
/// Copied from [ComponentsNotifier].
class ComponentsNotifierProvider
    extends
        AutoDisposeAsyncNotifierProviderImpl<
          ComponentsNotifier,
          List<ComponentModel>
        > {
  /// Provider for components of a specific bike
  ///
  /// Copied from [ComponentsNotifier].
  ComponentsNotifierProvider(String bikeId)
    : this._internal(
        () => ComponentsNotifier()..bikeId = bikeId,
        from: componentsNotifierProvider,
        name: r'componentsNotifierProvider',
        debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
            ? null
            : _$componentsNotifierHash,
        dependencies: ComponentsNotifierFamily._dependencies,
        allTransitiveDependencies:
            ComponentsNotifierFamily._allTransitiveDependencies,
        bikeId: bikeId,
      );

  ComponentsNotifierProvider._internal(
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
  FutureOr<List<ComponentModel>> runNotifierBuild(
    covariant ComponentsNotifier notifier,
  ) {
    return notifier.build(bikeId);
  }

  @override
  Override overrideWith(ComponentsNotifier Function() create) {
    return ProviderOverride(
      origin: this,
      override: ComponentsNotifierProvider._internal(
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
  AutoDisposeAsyncNotifierProviderElement<
    ComponentsNotifier,
    List<ComponentModel>
  >
  createElement() {
    return _ComponentsNotifierProviderElement(this);
  }

  @override
  bool operator ==(Object other) {
    return other is ComponentsNotifierProvider && other.bikeId == bikeId;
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
mixin ComponentsNotifierRef
    on AutoDisposeAsyncNotifierProviderRef<List<ComponentModel>> {
  /// The parameter `bikeId` of this provider.
  String get bikeId;
}

class _ComponentsNotifierProviderElement
    extends
        AutoDisposeAsyncNotifierProviderElement<
          ComponentsNotifier,
          List<ComponentModel>
        >
    with ComponentsNotifierRef {
  _ComponentsNotifierProviderElement(super.provider);

  @override
  String get bikeId => (origin as ComponentsNotifierProvider).bikeId;
}

String _$serviceActionsHash() => r'40c1592f4f5a201f00e1a14d0f632972d2e6cb6c';

/// Service actions notifier for marking components as serviced/replaced
///
/// Copied from [ServiceActions].
@ProviderFor(ServiceActions)
final serviceActionsProvider =
    AutoDisposeAsyncNotifierProvider<ServiceActions, void>.internal(
      ServiceActions.new,
      name: r'serviceActionsProvider',
      debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
          ? null
          : _$serviceActionsHash,
      dependencies: null,
      allTransitiveDependencies: null,
    );

typedef _$ServiceActions = AutoDisposeAsyncNotifier<void>;
// ignore_for_file: type=lint
// ignore_for_file: subtype_of_sealed_class, invalid_use_of_internal_member, invalid_use_of_visible_for_testing_member, deprecated_member_use_from_same_package
