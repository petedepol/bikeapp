import 'package:freezed_annotation/freezed_annotation.dart';
import '../../core/constants/component_defaults.dart';

part 'component_model.freezed.dart';
part 'component_model.g.dart';

@freezed
class ComponentModel with _$ComponentModel {
  const ComponentModel._();

  const factory ComponentModel({
    required String id,
    @JsonKey(name: 'bike_id') required String bikeId,
    required String name,
    @JsonKey(name: 'component_type') required String componentType,
    String? brand,
    String? model,
    @JsonKey(name: 'installed_date') DateTime? installedDate,
    @JsonKey(name: 'installed_at_km') @Default(0) double installedAtKm,
    @JsonKey(name: 'installed_at_hours') @Default(0) double installedAtHours,
    String? notes,
    @JsonKey(name: 'created_at') DateTime? createdAt,
    @JsonKey(name: 'updated_at') DateTime? updatedAt,
  }) = _ComponentModel;

  factory ComponentModel.fromJson(Map<String, dynamic> json) =>
      _$ComponentModelFromJson(json);

  /// Get the typed component type enum
  ComponentType get type => ComponentType.fromString(componentType) ?? ComponentType.chain;

  /// Get the default configuration for this component type
  ComponentDefault get defaultConfig => ComponentDefaults.getDefault(type);
}
