import 'package:freezed_annotation/freezed_annotation.dart';
import '../../core/constants/component_defaults.dart';

part 'service_interval_model.freezed.dart';
part 'service_interval_model.g.dart';

@freezed
class ServiceIntervalModel with _$ServiceIntervalModel {
  const ServiceIntervalModel._();

  const factory ServiceIntervalModel({
    required String id,
    @JsonKey(name: 'component_id') required String componentId,
    required String name,
    @JsonKey(name: 'interval_type') required String intervalType,
    @JsonKey(name: 'interval_value') required int intervalValue,
    @JsonKey(name: 'last_serviced_date') DateTime? lastServicedDate,
    @JsonKey(name: 'last_serviced_at_km') double? lastServicedAtKm,
    @JsonKey(name: 'last_serviced_at_hours') double? lastServicedAtHours,
    @JsonKey(name: 'is_custom') @Default(false) bool isCustom,
    @JsonKey(name: 'created_at') DateTime? createdAt,
    @JsonKey(name: 'updated_at') DateTime? updatedAt,
  }) = _ServiceIntervalModel;

  factory ServiceIntervalModel.fromJson(Map<String, dynamic> json) =>
      _$ServiceIntervalModelFromJson(json);

  /// Get the typed interval type enum
  IntervalType get type => IntervalType.fromString(intervalType);
}
