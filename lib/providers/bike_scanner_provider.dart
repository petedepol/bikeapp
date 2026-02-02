import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../core/constants/bike_parts.dart';
import '../core/constants/component_defaults.dart';
import '../data/services/openai_vision_service.dart';

part 'bike_scanner_provider.g.dart';

/// Provider for OpenAI Vision service
@riverpod
OpenAIVisionService openAIVisionService(Ref ref) {
  return OpenAIVisionService();
}

/// State for bike scanning with all parts
class BikeScannerState {
  final List<String> imagePaths;
  final bool isScanning;
  final Map<BikePart, ScannedPart> scannedParts;
  final String? error;
  final bool scanComplete;

  const BikeScannerState({
    this.imagePaths = const [],
    this.isScanning = false,
    this.scannedParts = const {},
    this.error,
    this.scanComplete = false,
  });

  /// Initialize with all parts as unidentified
  factory BikeScannerState.initial() {
    final parts = <BikePart, ScannedPart>{};
    for (final part in BikePart.values) {
      parts[part] = ScannedPart(part: part, isIdentified: false);
    }
    return BikeScannerState(scannedParts: parts);
  }

  BikeScannerState copyWith({
    List<String>? imagePaths,
    bool? isScanning,
    Map<BikePart, ScannedPart>? scannedParts,
    String? error,
    bool? scanComplete,
  }) {
    return BikeScannerState(
      imagePaths: imagePaths ?? this.imagePaths,
      isScanning: isScanning ?? this.isScanning,
      scannedParts: scannedParts ?? this.scannedParts,
      error: error,
      scanComplete: scanComplete ?? this.scanComplete,
    );
  }

  bool get hasImages => imagePaths.isNotEmpty;
  bool get canScan => hasImages && !isScanning;

  /// Get all parts in display order (by category)
  List<ScannedPart> get allParts {
    return BikePartsConfig.allPartsOrdered
        .map((p) => scannedParts[p]!)
        .toList();
  }

  /// Get parts by category
  Map<String, List<ScannedPart>> get partsByCategory {
    final result = <String, List<ScannedPart>>{};
    for (final category in ComponentCategory.orderedCategories) {
      final parts = BikePart.byCategory(category)
          .map((p) => scannedParts[p]!)
          .toList();
      if (parts.isNotEmpty) {
        result[category] = parts;
      }
    }
    return result;
  }

  /// Count of identified parts
  int get identifiedCount => scannedParts.values.where((p) => p.isIdentified).length;

  /// Total parts count
  int get totalCount => scannedParts.length;
}

/// Notifier for managing bike scanning state
@riverpod
class BikeScannerNotifier extends _$BikeScannerNotifier {
  @override
  BikeScannerState build() {
    return BikeScannerState.initial();
  }

  /// Add an image to scan
  void addImage(String path) {
    if (state.imagePaths.length >= 3) return;
    state = state.copyWith(
      imagePaths: [...state.imagePaths, path],
      error: null,
    );
  }

  /// Remove an image
  void removeImage(int index) {
    if (index < 0 || index >= state.imagePaths.length) return;
    final newPaths = List<String>.from(state.imagePaths);
    newPaths.removeAt(index);
    state = state.copyWith(imagePaths: newPaths);
  }

  /// Clear all images and reset state
  void reset() {
    state = BikeScannerState.initial();
  }

  /// Start scanning the images
  Future<void> scan() async {
    if (!state.canScan) return;

    state = state.copyWith(isScanning: true, error: null);

    try {
      final service = ref.read(openAIVisionServiceProvider);
      final result = await service.analyzeImages(state.imagePaths);

      if (result.error != null) {
        state = state.copyWith(
          isScanning: false,
          error: result.error,
        );
        return;
      }

      // Map AI results to our parts
      // Group components by part type to collect all service-type intervals
      final partIntervals = <BikePart, Map<ComponentType, AISuggestedInterval>>{};
      final partData = <BikePart, ({String? brand, String? model, String confidence})>{};

      for (final component in result.components) {
        final part = BikePart.fromString(component.rawType);
        if (part == null) continue;

        // Store part metadata (use first occurrence)
        partData.putIfAbsent(part, () => (
          brand: component.brand,
          model: component.model,
          confidence: component.confidence.name,
        ));

        // Build AI suggestion for this specific service type
        if (component.componentType != null) {
          partIntervals.putIfAbsent(part, () => {});

          // Create AI suggestion from the component's interval data
          if (component.serviceIntervalHours != null || component.serviceIntervalKm != null) {
            partIntervals[part]![component.componentType!] = AISuggestedInterval(
              hours: component.serviceIntervalHours,
              km: component.serviceIntervalKm,
              source: component.intervalSource,
            );
          }
        }
      }

      // Build updated parts with collected interval suggestions
      final updatedParts = Map<BikePart, ScannedPart>.from(state.scannedParts);

      for (final part in partData.keys) {
        final data = partData[part]!;
        final aiSuggestions = partIntervals[part] ?? {};

        updatedParts[part] = ScannedPart(
          part: part,
          brand: data.brand,
          model: data.model,
          confidence: data.confidence,
          isIdentified: true,
          aiSuggestedIntervals: aiSuggestions,
        );
      }

      state = state.copyWith(
        isScanning: false,
        scannedParts: updatedParts,
        scanComplete: true,
      );
    } catch (e) {
      state = state.copyWith(
        isScanning: false,
        error: 'Error: $e',
      );
    }
  }

  /// Update a part's details
  void updatePart(
    BikePart part, {
    String? brand,
    String? model,
    bool? isIdentified,
  }) {
    final currentPart = state.scannedParts[part];
    if (currentPart == null) return;

    final updatedParts = Map<BikePart, ScannedPart>.from(state.scannedParts);
    updatedParts[part] = currentPart.copyWith(
      brand: brand,
      model: model,
      isIdentified: isIdentified ?? currentPart.isIdentified,
    );

    state = state.copyWith(scannedParts: updatedParts);
  }

  /// Toggle a service type for a part
  void toggleServiceType(BikePart part, ComponentType serviceType) {
    final currentPart = state.scannedParts[part];
    if (currentPart == null) return;

    final updatedParts = Map<BikePart, ScannedPart>.from(state.scannedParts);
    updatedParts[part] = currentPart.toggleServiceType(serviceType);

    state = state.copyWith(scannedParts: updatedParts);
  }

  /// Mark a part as identified (for manual entry)
  void markAsIdentified(BikePart part) {
    final currentPart = state.scannedParts[part];
    if (currentPart == null) return;

    final updatedParts = Map<BikePart, ScannedPart>.from(state.scannedParts);
    updatedParts[part] = currentPart.copyWith(isIdentified: true);

    state = state.copyWith(scannedParts: updatedParts);
  }

  /// Mark a part as not identified (remove)
  void markAsNotIdentified(BikePart part) {
    final currentPart = state.scannedParts[part];
    if (currentPart == null) return;

    final updatedParts = Map<BikePart, ScannedPart>.from(state.scannedParts);
    updatedParts[part] = ScannedPart(part: part, isIdentified: false);

    state = state.copyWith(scannedParts: updatedParts);
  }

  /// Set custom interval for a service type
  void setInterval(BikePart part, ComponentType serviceType, int? value) {
    final currentPart = state.scannedParts[part];
    if (currentPart == null) return;

    final updatedParts = Map<BikePart, ScannedPart>.from(state.scannedParts);
    updatedParts[part] = currentPart.setInterval(serviceType, value);

    state = state.copyWith(scannedParts: updatedParts);
  }
}
