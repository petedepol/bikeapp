// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'bike_scanner_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

String _$openAIVisionServiceHash() =>
    r'ef5d67863f8fc2ef587c5d32afab7c0c06d8ecb1';

/// Provider for OpenAI Vision service
///
/// Copied from [openAIVisionService].
@ProviderFor(openAIVisionService)
final openAIVisionServiceProvider =
    AutoDisposeProvider<OpenAIVisionService>.internal(
      openAIVisionService,
      name: r'openAIVisionServiceProvider',
      debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
          ? null
          : _$openAIVisionServiceHash,
      dependencies: null,
      allTransitiveDependencies: null,
    );

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
typedef OpenAIVisionServiceRef = AutoDisposeProviderRef<OpenAIVisionService>;
String _$bikeScannerNotifierHash() =>
    r'ccbcfec9741aa4c8548ab1ff8e4acb1268f680dd';

/// Notifier for managing bike scanning state
///
/// Copied from [BikeScannerNotifier].
@ProviderFor(BikeScannerNotifier)
final bikeScannerNotifierProvider =
    AutoDisposeNotifierProvider<BikeScannerNotifier, BikeScannerState>.internal(
      BikeScannerNotifier.new,
      name: r'bikeScannerNotifierProvider',
      debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
          ? null
          : _$bikeScannerNotifierHash,
      dependencies: null,
      allTransitiveDependencies: null,
    );

typedef _$BikeScannerNotifier = AutoDisposeNotifier<BikeScannerState>;
// ignore_for_file: type=lint
// ignore_for_file: subtype_of_sealed_class, invalid_use_of_internal_member, invalid_use_of_visible_for_testing_member, deprecated_member_use_from_same_package
