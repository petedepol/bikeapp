// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'component_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$ComponentModelImpl _$$ComponentModelImplFromJson(Map<String, dynamic> json) =>
    _$ComponentModelImpl(
      id: json['id'] as String,
      bikeId: json['bike_id'] as String,
      name: json['name'] as String,
      componentType: json['component_type'] as String,
      brand: json['brand'] as String?,
      model: json['model'] as String?,
      installedDate: json['installed_date'] == null
          ? null
          : DateTime.parse(json['installed_date'] as String),
      installedAtKm: (json['installed_at_km'] as num?)?.toDouble() ?? 0,
      installedAtHours: (json['installed_at_hours'] as num?)?.toDouble() ?? 0,
      notes: json['notes'] as String?,
      createdAt: json['created_at'] == null
          ? null
          : DateTime.parse(json['created_at'] as String),
      updatedAt: json['updated_at'] == null
          ? null
          : DateTime.parse(json['updated_at'] as String),
    );

Map<String, dynamic> _$$ComponentModelImplToJson(
  _$ComponentModelImpl instance,
) => <String, dynamic>{
  'id': instance.id,
  'bike_id': instance.bikeId,
  'name': instance.name,
  'component_type': instance.componentType,
  'brand': instance.brand,
  'model': instance.model,
  'installed_date': instance.installedDate?.toIso8601String(),
  'installed_at_km': instance.installedAtKm,
  'installed_at_hours': instance.installedAtHours,
  'notes': instance.notes,
  'created_at': instance.createdAt?.toIso8601String(),
  'updated_at': instance.updatedAt?.toIso8601String(),
};
