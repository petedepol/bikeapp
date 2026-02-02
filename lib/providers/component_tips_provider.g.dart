// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'component_tips_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

String _$aiQuestionServiceHash() => r'a2524e188df514fa41c9f9072089c16a76577f6d';

/// Provider for AI question service
///
/// Copied from [aiQuestionService].
@ProviderFor(aiQuestionService)
final aiQuestionServiceProvider =
    AutoDisposeProvider<AIQuestionService>.internal(
      aiQuestionService,
      name: r'aiQuestionServiceProvider',
      debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
          ? null
          : _$aiQuestionServiceHash,
      dependencies: null,
      allTransitiveDependencies: null,
    );

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
typedef AiQuestionServiceRef = AutoDisposeProviderRef<AIQuestionService>;
String _$componentTipHash() => r'ee1ff4b4e0b029ed5141b62dbc3b23fa37da4e84';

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

/// Provider for component tip by service type
///
/// Copied from [componentTip].
@ProviderFor(componentTip)
const componentTipProvider = ComponentTipFamily();

/// Provider for component tip by service type
///
/// Copied from [componentTip].
class ComponentTipFamily extends Family<AsyncValue<ComponentTipModel?>> {
  /// Provider for component tip by service type
  ///
  /// Copied from [componentTip].
  const ComponentTipFamily();

  /// Provider for component tip by service type
  ///
  /// Copied from [componentTip].
  ComponentTipProvider call(String serviceType) {
    return ComponentTipProvider(serviceType);
  }

  @override
  ComponentTipProvider getProviderOverride(
    covariant ComponentTipProvider provider,
  ) {
    return call(provider.serviceType);
  }

  static const Iterable<ProviderOrFamily>? _dependencies = null;

  @override
  Iterable<ProviderOrFamily>? get dependencies => _dependencies;

  static const Iterable<ProviderOrFamily>? _allTransitiveDependencies = null;

  @override
  Iterable<ProviderOrFamily>? get allTransitiveDependencies =>
      _allTransitiveDependencies;

  @override
  String? get name => r'componentTipProvider';
}

/// Provider for component tip by service type
///
/// Copied from [componentTip].
class ComponentTipProvider
    extends AutoDisposeFutureProvider<ComponentTipModel?> {
  /// Provider for component tip by service type
  ///
  /// Copied from [componentTip].
  ComponentTipProvider(String serviceType)
    : this._internal(
        (ref) => componentTip(ref as ComponentTipRef, serviceType),
        from: componentTipProvider,
        name: r'componentTipProvider',
        debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
            ? null
            : _$componentTipHash,
        dependencies: ComponentTipFamily._dependencies,
        allTransitiveDependencies:
            ComponentTipFamily._allTransitiveDependencies,
        serviceType: serviceType,
      );

  ComponentTipProvider._internal(
    super._createNotifier, {
    required super.name,
    required super.dependencies,
    required super.allTransitiveDependencies,
    required super.debugGetCreateSourceHash,
    required super.from,
    required this.serviceType,
  }) : super.internal();

  final String serviceType;

  @override
  Override overrideWith(
    FutureOr<ComponentTipModel?> Function(ComponentTipRef provider) create,
  ) {
    return ProviderOverride(
      origin: this,
      override: ComponentTipProvider._internal(
        (ref) => create(ref as ComponentTipRef),
        from: from,
        name: null,
        dependencies: null,
        allTransitiveDependencies: null,
        debugGetCreateSourceHash: null,
        serviceType: serviceType,
      ),
    );
  }

  @override
  AutoDisposeFutureProviderElement<ComponentTipModel?> createElement() {
    return _ComponentTipProviderElement(this);
  }

  @override
  bool operator ==(Object other) {
    return other is ComponentTipProvider && other.serviceType == serviceType;
  }

  @override
  int get hashCode {
    var hash = _SystemHash.combine(0, runtimeType.hashCode);
    hash = _SystemHash.combine(hash, serviceType.hashCode);

    return _SystemHash.finish(hash);
  }
}

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
mixin ComponentTipRef on AutoDisposeFutureProviderRef<ComponentTipModel?> {
  /// The parameter `serviceType` of this provider.
  String get serviceType;
}

class _ComponentTipProviderElement
    extends AutoDisposeFutureProviderElement<ComponentTipModel?>
    with ComponentTipRef {
  _ComponentTipProviderElement(super.provider);

  @override
  String get serviceType => (origin as ComponentTipProvider).serviceType;
}

String _$allComponentTipsHash() => r'1b84794dcaaf3a7296d714869eb740fdc16150f8';

/// Provider for all component tips
///
/// Copied from [allComponentTips].
@ProviderFor(allComponentTips)
final allComponentTipsProvider =
    AutoDisposeFutureProvider<List<ComponentTipModel>>.internal(
      allComponentTips,
      name: r'allComponentTipsProvider',
      debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
          ? null
          : _$allComponentTipsHash,
      dependencies: null,
      allTransitiveDependencies: null,
    );

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
typedef AllComponentTipsRef =
    AutoDisposeFutureProviderRef<List<ComponentTipModel>>;
String _$aIQuestionNotifierHash() =>
    r'baaf6d20e47964f00aad94998cccbd5c0358f3f6';

/// Notifier for asking AI questions
///
/// Copied from [AIQuestionNotifier].
@ProviderFor(AIQuestionNotifier)
final aIQuestionNotifierProvider =
    AutoDisposeNotifierProvider<AIQuestionNotifier, AIQuestionState>.internal(
      AIQuestionNotifier.new,
      name: r'aIQuestionNotifierProvider',
      debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
          ? null
          : _$aIQuestionNotifierHash,
      dependencies: null,
      allTransitiveDependencies: null,
    );

typedef _$AIQuestionNotifier = AutoDisposeNotifier<AIQuestionState>;
// ignore_for_file: type=lint
// ignore_for_file: subtype_of_sealed_class, invalid_use_of_internal_member, invalid_use_of_visible_for_testing_member, deprecated_member_use_from_same_package
