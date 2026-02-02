// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$UserModelImpl _$$UserModelImplFromJson(Map<String, dynamic> json) =>
    _$UserModelImpl(
      id: json['id'] as String,
      email: json['email'] as String?,
      displayName: json['display_name'] as String?,
      stravaAthleteId: (json['strava_athlete_id'] as num?)?.toInt(),
      stravaAccessToken: json['strava_access_token'] as String?,
      stravaRefreshToken: json['strava_refresh_token'] as String?,
      stravaTokenExpiresAt: json['strava_token_expires_at'] == null
          ? null
          : DateTime.parse(json['strava_token_expires_at'] as String),
      notificationEnabled: json['notification_enabled'] as bool? ?? true,
      notificationDaysBefore:
          (json['notification_days_before'] as num?)?.toInt() ?? 7,
      distanceUnit: json['distance_unit'] as String? ?? 'km',
      createdAt: json['created_at'] == null
          ? null
          : DateTime.parse(json['created_at'] as String),
      updatedAt: json['updated_at'] == null
          ? null
          : DateTime.parse(json['updated_at'] as String),
    );

Map<String, dynamic> _$$UserModelImplToJson(
  _$UserModelImpl instance,
) => <String, dynamic>{
  'id': instance.id,
  'email': instance.email,
  'display_name': instance.displayName,
  'strava_athlete_id': instance.stravaAthleteId,
  'strava_access_token': instance.stravaAccessToken,
  'strava_refresh_token': instance.stravaRefreshToken,
  'strava_token_expires_at': instance.stravaTokenExpiresAt?.toIso8601String(),
  'notification_enabled': instance.notificationEnabled,
  'notification_days_before': instance.notificationDaysBefore,
  'distance_unit': instance.distanceUnit,
  'created_at': instance.createdAt?.toIso8601String(),
  'updated_at': instance.updatedAt?.toIso8601String(),
};
