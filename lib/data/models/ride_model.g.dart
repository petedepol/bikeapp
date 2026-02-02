// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'ride_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$RideModelImpl _$$RideModelImplFromJson(Map<String, dynamic> json) =>
    _$RideModelImpl(
      id: json['id'] as String,
      bikeId: json['bike_id'] as String,
      rideDate: DateTime.parse(json['ride_date'] as String),
      distanceKm: (json['distance_km'] as num?)?.toDouble() ?? 0,
      durationHours: (json['duration_hours'] as num?)?.toDouble() ?? 0,
      title: json['title'] as String?,
      notes: json['notes'] as String?,
      isFromStrava: json['is_from_strava'] as bool? ?? false,
      stravaActivityId: (json['strava_activity_id'] as num?)?.toInt(),
      createdAt: json['created_at'] == null
          ? null
          : DateTime.parse(json['created_at'] as String),
    );

Map<String, dynamic> _$$RideModelImplToJson(_$RideModelImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'bike_id': instance.bikeId,
      'ride_date': instance.rideDate.toIso8601String(),
      'distance_km': instance.distanceKm,
      'duration_hours': instance.durationHours,
      'title': instance.title,
      'notes': instance.notes,
      'is_from_strava': instance.isFromStrava,
      'strava_activity_id': instance.stravaActivityId,
      'created_at': instance.createdAt?.toIso8601String(),
    };
