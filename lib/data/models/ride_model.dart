import 'package:freezed_annotation/freezed_annotation.dart';

part 'ride_model.freezed.dart';
part 'ride_model.g.dart';

@freezed
class RideModel with _$RideModel {
  const factory RideModel({
    required String id,
    @JsonKey(name: 'bike_id') required String bikeId,
    @JsonKey(name: 'ride_date') required DateTime rideDate,
    @JsonKey(name: 'distance_km') @Default(0) double distanceKm,
    @JsonKey(name: 'duration_hours') @Default(0) double durationHours,
    String? title,
    String? notes,
    @JsonKey(name: 'is_from_strava') @Default(false) bool isFromStrava,
    @JsonKey(name: 'strava_activity_id') int? stravaActivityId,
    @JsonKey(name: 'created_at') DateTime? createdAt,
  }) = _RideModel;

  factory RideModel.fromJson(Map<String, dynamic> json) =>
      _$RideModelFromJson(json);
}
