// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'ai_scan_result_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$ScannedComponentImpl _$$ScannedComponentImplFromJson(
  Map<String, dynamic> json,
) => _$ScannedComponentImpl(
  rawType: json['rawType'] as String,
  componentType: $enumDecodeNullable(
    _$ComponentTypeEnumMap,
    json['componentType'],
  ),
  brand: json['brand'] as String?,
  model: json['model'] as String?,
  confidence:
      $enumDecodeNullable(_$ScanConfidenceEnumMap, json['confidence']) ??
      ScanConfidence.low,
  isEdited: json['isEdited'] as bool? ?? false,
  isSelected: json['isSelected'] as bool? ?? true,
  serviceIntervalKm: (json['serviceIntervalKm'] as num?)?.toInt(),
  serviceIntervalHours: (json['serviceIntervalHours'] as num?)?.toInt(),
  intervalSource: json['intervalSource'] as String?,
);

Map<String, dynamic> _$$ScannedComponentImplToJson(
  _$ScannedComponentImpl instance,
) => <String, dynamic>{
  'rawType': instance.rawType,
  'componentType': _$ComponentTypeEnumMap[instance.componentType],
  'brand': instance.brand,
  'model': instance.model,
  'confidence': _$ScanConfidenceEnumMap[instance.confidence]!,
  'isEdited': instance.isEdited,
  'isSelected': instance.isSelected,
  'serviceIntervalKm': instance.serviceIntervalKm,
  'serviceIntervalHours': instance.serviceIntervalHours,
  'intervalSource': instance.intervalSource,
};

const _$ComponentTypeEnumMap = {
  ComponentType.forkLowers: 'forkLowers',
  ComponentType.forkFull: 'forkFull',
  ComponentType.shockAirCan: 'shockAirCan',
  ComponentType.shockFull: 'shockFull',
  ComponentType.shockBushes: 'shockBushes',
  ComponentType.dropperService: 'dropperService',
  ComponentType.chain: 'chain',
  ComponentType.cassette: 'cassette',
  ComponentType.chainring: 'chainring',
  ComponentType.rearDerailleurJockeyWheels: 'rearDerailleurJockeyWheels',
  ComponentType.frontDerailleur: 'frontDerailleur',
  ComponentType.crankset: 'crankset',
  ComponentType.brakePadsFront: 'brakePadsFront',
  ComponentType.brakePadsRear: 'brakePadsRear',
  ComponentType.brakeRotorsFront: 'brakeRotorsFront',
  ComponentType.brakeRotorsRear: 'brakeRotorsRear',
  ComponentType.brakeFluid: 'brakeFluid',
  ComponentType.tyreFront: 'tyreFront',
  ComponentType.tyreRear: 'tyreRear',
  ComponentType.sealantFront: 'sealantFront',
  ComponentType.sealantRear: 'sealantRear',
  ComponentType.hubBearingsFront: 'hubBearingsFront',
  ComponentType.hubBearingsRear: 'hubBearingsRear',
  ComponentType.freehub: 'freehub',
  ComponentType.bottomBracket: 'bottomBracket',
  ComponentType.headset: 'headset',
  ComponentType.pivotBearings: 'pivotBearings',
  ComponentType.grips: 'grips',
  ComponentType.barTape: 'barTape',
  ComponentType.cablesHousing: 'cablesHousing',
  ComponentType.pedals: 'pedals',
  ComponentType.fullBikeService: 'fullBikeService',
  ComponentType.safetyCheck: 'safetyCheck',
};

const _$ScanConfidenceEnumMap = {
  ScanConfidence.high: 'high',
  ScanConfidence.medium: 'medium',
  ScanConfidence.low: 'low',
};

_$BikeScanResultImpl _$$BikeScanResultImplFromJson(Map<String, dynamic> json) =>
    _$BikeScanResultImpl(
      components:
          (json['components'] as List<dynamic>?)
              ?.map((e) => ScannedComponent.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const [],
      error: json['error'] as String?,
      isComplete: json['isComplete'] as bool? ?? false,
    );

Map<String, dynamic> _$$BikeScanResultImplToJson(
  _$BikeScanResultImpl instance,
) => <String, dynamic>{
  'components': instance.components,
  'error': instance.error,
  'isComplete': instance.isComplete,
};
