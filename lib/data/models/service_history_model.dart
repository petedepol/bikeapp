import 'package:freezed_annotation/freezed_annotation.dart';

part 'service_history_model.freezed.dart';
part 'service_history_model.g.dart';

@freezed
class ServiceHistoryModel with _$ServiceHistoryModel {
  const ServiceHistoryModel._();

  const factory ServiceHistoryModel({
    required String id,
    @JsonKey(name: 'component_id') required String componentId,
    @JsonKey(name: 'service_interval_id') String? serviceIntervalId,
    required String action,
    @JsonKey(name: 'action_date') required DateTime actionDate,
    @JsonKey(name: 'at_km') double? atKm,
    @JsonKey(name: 'at_hours') double? atHours,
    String? notes,
    double? cost,
    @JsonKey(name: 'created_at') DateTime? createdAt,
  }) = _ServiceHistoryModel;

  factory ServiceHistoryModel.fromJson(Map<String, dynamic> json) =>
      _$ServiceHistoryModelFromJson(json);

  /// Get the typed service action enum
  ServiceAction get actionType => ServiceAction.fromString(action);
}

/// Service action types
enum ServiceAction {
  serviced('serviced', 'Serviced'),
  replaced('replaced', 'Replaced');

  const ServiceAction(this.value, this.displayName);
  final String value;
  final String displayName;

  static ServiceAction fromString(String value) {
    return ServiceAction.values.firstWhere(
      (e) => e.value == value,
      orElse: () => ServiceAction.serviced,
    );
  }
}
