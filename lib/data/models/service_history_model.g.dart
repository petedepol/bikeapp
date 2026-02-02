// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'service_history_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$ServiceHistoryModelImpl _$$ServiceHistoryModelImplFromJson(
  Map<String, dynamic> json,
) => _$ServiceHistoryModelImpl(
  id: json['id'] as String,
  componentId: json['component_id'] as String,
  serviceIntervalId: json['service_interval_id'] as String?,
  action: json['action'] as String,
  actionDate: DateTime.parse(json['action_date'] as String),
  atKm: (json['at_km'] as num?)?.toDouble(),
  atHours: (json['at_hours'] as num?)?.toDouble(),
  notes: json['notes'] as String?,
  cost: (json['cost'] as num?)?.toDouble(),
  createdAt: json['created_at'] == null
      ? null
      : DateTime.parse(json['created_at'] as String),
);

Map<String, dynamic> _$$ServiceHistoryModelImplToJson(
  _$ServiceHistoryModelImpl instance,
) => <String, dynamic>{
  'id': instance.id,
  'component_id': instance.componentId,
  'service_interval_id': instance.serviceIntervalId,
  'action': instance.action,
  'action_date': instance.actionDate.toIso8601String(),
  'at_km': instance.atKm,
  'at_hours': instance.atHours,
  'notes': instance.notes,
  'cost': instance.cost,
  'created_at': instance.createdAt?.toIso8601String(),
};
