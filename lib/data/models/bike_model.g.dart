// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'bike_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$BikeModelImpl _$$BikeModelImplFromJson(Map<String, dynamic> json) =>
    _$BikeModelImpl(
      id: json['id'] as String,
      userId: json['user_id'] as String,
      name: json['name'] as String,
      stravaGearId: json['strava_gear_id'] as String?,
      bikeType: json['bike_type'] as String? ?? 'mountain',
      totalDistanceKm: (json['total_distance_km'] as num?)?.toDouble() ?? 0,
      totalHours: (json['total_hours'] as num?)?.toDouble() ?? 0,
      isPrimary: json['is_primary'] as bool? ?? false,
      imageUrl: json['image_url'] as String?,
      createdAt: json['created_at'] == null
          ? null
          : DateTime.parse(json['created_at'] as String),
      updatedAt: json['updated_at'] == null
          ? null
          : DateTime.parse(json['updated_at'] as String),
    );

Map<String, dynamic> _$$BikeModelImplToJson(_$BikeModelImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'user_id': instance.userId,
      'name': instance.name,
      'strava_gear_id': instance.stravaGearId,
      'bike_type': instance.bikeType,
      'total_distance_km': instance.totalDistanceKm,
      'total_hours': instance.totalHours,
      'is_primary': instance.isPrimary,
      'image_url': instance.imageUrl,
      'created_at': instance.createdAt?.toIso8601String(),
      'updated_at': instance.updatedAt?.toIso8601String(),
    };
