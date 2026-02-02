import 'package:freezed_annotation/freezed_annotation.dart';

part 'user_model.freezed.dart';
part 'user_model.g.dart';

@freezed
class UserModel with _$UserModel {
  const factory UserModel({
    required String id,
    String? email,
    @JsonKey(name: 'display_name') String? displayName,
    @JsonKey(name: 'strava_athlete_id') int? stravaAthleteId,
    @JsonKey(name: 'strava_access_token') String? stravaAccessToken,
    @JsonKey(name: 'strava_refresh_token') String? stravaRefreshToken,
    @JsonKey(name: 'strava_token_expires_at') DateTime? stravaTokenExpiresAt,
    @JsonKey(name: 'notification_enabled') @Default(true) bool notificationEnabled,
    @JsonKey(name: 'notification_days_before') @Default(7) int notificationDaysBefore,
    @JsonKey(name: 'distance_unit') @Default('km') String distanceUnit,
    @JsonKey(name: 'created_at') DateTime? createdAt,
    @JsonKey(name: 'updated_at') DateTime? updatedAt,
  }) = _UserModel;

  factory UserModel.fromJson(Map<String, dynamic> json) =>
      _$UserModelFromJson(json);
}
