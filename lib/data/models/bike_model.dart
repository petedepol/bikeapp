import 'package:freezed_annotation/freezed_annotation.dart';

part 'bike_model.freezed.dart';
part 'bike_model.g.dart';

@freezed
class BikeModel with _$BikeModel {
  const factory BikeModel({
    required String id,
    @JsonKey(name: 'user_id') required String userId,
    required String name,
    @JsonKey(name: 'strava_gear_id') String? stravaGearId,
    @JsonKey(name: 'bike_type') @Default('mountain') String bikeType,
    @JsonKey(name: 'total_distance_km') @Default(0) double totalDistanceKm,
    @JsonKey(name: 'total_hours') @Default(0) double totalHours,
    @JsonKey(name: 'is_primary') @Default(false) bool isPrimary,
    @JsonKey(name: 'image_url') String? imageUrl,
    @JsonKey(name: 'created_at') DateTime? createdAt,
    @JsonKey(name: 'updated_at') DateTime? updatedAt,
  }) = _BikeModel;

  factory BikeModel.fromJson(Map<String, dynamic> json) =>
      _$BikeModelFromJson(json);
}

/// Bike type options
enum BikeType {
  mountain('mountain', 'Mountain'),
  road('road', 'Road'),
  gravel('gravel', 'Gravel'),
  hybrid('hybrid', 'Hybrid'),
  ebike('ebike', 'E-Bike'),
  other('other', 'Other');

  const BikeType(this.value, this.displayName);
  final String value;
  final String displayName;

  static BikeType fromString(String value) {
    return BikeType.values.firstWhere(
      (e) => e.value == value,
      orElse: () => BikeType.mountain,
    );
  }
}
