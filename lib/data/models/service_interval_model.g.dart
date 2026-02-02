// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'service_interval_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$ServiceIntervalModelImpl _$$ServiceIntervalModelImplFromJson(
  Map<String, dynamic> json,
) => _$ServiceIntervalModelImpl(
  id: json['id'] as String,
  componentId: json['component_id'] as String,
  name: json['name'] as String,
  intervalType: json['interval_type'] as String,
  intervalValue: (json['interval_value'] as num).toInt(),
  lastServicedDate: json['last_serviced_date'] == null
      ? null
      : DateTime.parse(json['last_serviced_date'] as String),
  lastServicedAtKm: (json['last_serviced_at_km'] as num?)?.toDouble(),
  lastServicedAtHours: (json['last_serviced_at_hours'] as num?)?.toDouble(),
  isCustom: json['is_custom'] as bool? ?? false,
  createdAt: json['created_at'] == null
      ? null
      : DateTime.parse(json['created_at'] as String),
  updatedAt: json['updated_at'] == null
      ? null
      : DateTime.parse(json['updated_at'] as String),
);

Map<String, dynamic> _$$ServiceIntervalModelImplToJson(
  _$ServiceIntervalModelImpl instance,
) => <String, dynamic>{
  'id': instance.id,
  'component_id': instance.componentId,
  'name': instance.name,
  'interval_type': instance.intervalType,
  'interval_value': instance.intervalValue,
  'last_serviced_date': instance.lastServicedDate?.toIso8601String(),
  'last_serviced_at_km': instance.lastServicedAtKm,
  'last_serviced_at_hours': instance.lastServicedAtHours,
  'is_custom': instance.isCustom,
  'created_at': instance.createdAt?.toIso8601String(),
  'updated_at': instance.updatedAt?.toIso8601String(),
};
