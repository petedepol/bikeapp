// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'component_tip_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$ComponentTipModelImpl _$$ComponentTipModelImplFromJson(
  Map<String, dynamic> json,
) => _$ComponentTipModelImpl(
  id: json['id'] as String,
  serviceType: json['service_type'] as String,
  tip: json['tip'] as String,
  videoUrl: json['video_url'] as String?,
  videoTitle: json['video_title'] as String?,
  createdAt: json['created_at'] == null
      ? null
      : DateTime.parse(json['created_at'] as String),
  updatedAt: json['updated_at'] == null
      ? null
      : DateTime.parse(json['updated_at'] as String),
);

Map<String, dynamic> _$$ComponentTipModelImplToJson(
  _$ComponentTipModelImpl instance,
) => <String, dynamic>{
  'id': instance.id,
  'service_type': instance.serviceType,
  'tip': instance.tip,
  'video_url': instance.videoUrl,
  'video_title': instance.videoTitle,
  'created_at': instance.createdAt?.toIso8601String(),
  'updated_at': instance.updatedAt?.toIso8601String(),
};

_$UserAIQuestionModelImpl _$$UserAIQuestionModelImplFromJson(
  Map<String, dynamic> json,
) => _$UserAIQuestionModelImpl(
  id: json['id'] as String,
  userId: json['user_id'] as String,
  componentType: json['component_type'] as String,
  question: json['question'] as String,
  answer: json['answer'] as String?,
  askedAt: json['asked_at'] == null
      ? null
      : DateTime.parse(json['asked_at'] as String),
);

Map<String, dynamic> _$$UserAIQuestionModelImplToJson(
  _$UserAIQuestionModelImpl instance,
) => <String, dynamic>{
  'id': instance.id,
  'user_id': instance.userId,
  'component_type': instance.componentType,
  'question': instance.question,
  'answer': instance.answer,
  'asked_at': instance.askedAt?.toIso8601String(),
};
