import 'package:freezed_annotation/freezed_annotation.dart';
import '../../core/constants/component_defaults.dart';

part 'ai_scan_result_model.freezed.dart';
part 'ai_scan_result_model.g.dart';

/// Confidence level for AI-identified components
enum ScanConfidence {
  high,
  medium,
  low;

  String get displayName {
    switch (this) {
      case ScanConfidence.high:
        return 'High';
      case ScanConfidence.medium:
        return 'Medium';
      case ScanConfidence.low:
        return 'Low';
    }
  }

  static ScanConfidence fromString(String value) {
    switch (value.toLowerCase()) {
      case 'high':
        return ScanConfidence.high;
      case 'medium':
        return ScanConfidence.medium;
      case 'low':
      default:
        return ScanConfidence.low;
    }
  }
}

/// A single component identified by AI from a bike photo
@freezed
class ScannedComponent with _$ScannedComponent {
  const ScannedComponent._();

  const factory ScannedComponent({
    /// The raw type string from AI
    required String rawType,

    /// Mapped ComponentType (null if unmapped)
    ComponentType? componentType,

    /// Brand name (if identified)
    String? brand,

    /// Model name (if identified)
    String? model,

    /// Confidence level
    @Default(ScanConfidence.low) ScanConfidence confidence,

    /// Whether user has edited this component
    @Default(false) bool isEdited,

    /// Whether to include this component when saving
    @Default(true) bool isSelected,

    /// Service interval in kilometers (from AI suggestion)
    int? serviceIntervalKm,

    /// Service interval in hours (from AI suggestion)
    int? serviceIntervalHours,

    /// Source of the interval suggestion ('manufacturer' or 'industry standard')
    String? intervalSource,
  }) = _ScannedComponent;

  factory ScannedComponent.fromJson(Map<String, dynamic> json) =>
      _$ScannedComponentFromJson(json);

  /// Display name for the component
  String get displayName {
    if (componentType != null) {
      return ComponentDefaults.getDefault(componentType!).displayName;
    }
    // Convert raw type to title case
    return rawType
        .replaceAll('_', ' ')
        .split(' ')
        .map((word) => word.isNotEmpty
            ? '${word[0].toUpperCase()}${word.substring(1).toLowerCase()}'
            : '')
        .join(' ');
  }
}

/// Result of AI bike scan containing all identified components
@freezed
class BikeScanResult with _$BikeScanResult {
  const BikeScanResult._();

  const factory BikeScanResult({
    /// List of identified components
    @Default([]) List<ScannedComponent> components,

    /// Error message if scan failed
    String? error,

    /// Whether scan is complete
    @Default(false) bool isComplete,
  }) = _BikeScanResult;

  factory BikeScanResult.fromJson(Map<String, dynamic> json) =>
      _$BikeScanResultFromJson(json);

  /// Get only selected components
  List<ScannedComponent> get selectedComponents =>
      components.where((c) => c.isSelected).toList();

  /// Check if there are any mapped components
  bool get hasMappedComponents =>
      components.any((c) => c.componentType != null);
}
