// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'component_tip_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

ComponentTipModel _$ComponentTipModelFromJson(Map<String, dynamic> json) {
  return _ComponentTipModel.fromJson(json);
}

/// @nodoc
mixin _$ComponentTipModel {
  String get id => throw _privateConstructorUsedError;
  @JsonKey(name: 'service_type')
  String get serviceType => throw _privateConstructorUsedError;
  String get tip => throw _privateConstructorUsedError;
  @JsonKey(name: 'video_url')
  String? get videoUrl => throw _privateConstructorUsedError;
  @JsonKey(name: 'video_title')
  String? get videoTitle => throw _privateConstructorUsedError;
  @JsonKey(name: 'created_at')
  DateTime? get createdAt => throw _privateConstructorUsedError;
  @JsonKey(name: 'updated_at')
  DateTime? get updatedAt => throw _privateConstructorUsedError;

  /// Serializes this ComponentTipModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of ComponentTipModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $ComponentTipModelCopyWith<ComponentTipModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ComponentTipModelCopyWith<$Res> {
  factory $ComponentTipModelCopyWith(
    ComponentTipModel value,
    $Res Function(ComponentTipModel) then,
  ) = _$ComponentTipModelCopyWithImpl<$Res, ComponentTipModel>;
  @useResult
  $Res call({
    String id,
    @JsonKey(name: 'service_type') String serviceType,
    String tip,
    @JsonKey(name: 'video_url') String? videoUrl,
    @JsonKey(name: 'video_title') String? videoTitle,
    @JsonKey(name: 'created_at') DateTime? createdAt,
    @JsonKey(name: 'updated_at') DateTime? updatedAt,
  });
}

/// @nodoc
class _$ComponentTipModelCopyWithImpl<$Res, $Val extends ComponentTipModel>
    implements $ComponentTipModelCopyWith<$Res> {
  _$ComponentTipModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of ComponentTipModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? serviceType = null,
    Object? tip = null,
    Object? videoUrl = freezed,
    Object? videoTitle = freezed,
    Object? createdAt = freezed,
    Object? updatedAt = freezed,
  }) {
    return _then(
      _value.copyWith(
            id: null == id
                ? _value.id
                : id // ignore: cast_nullable_to_non_nullable
                      as String,
            serviceType: null == serviceType
                ? _value.serviceType
                : serviceType // ignore: cast_nullable_to_non_nullable
                      as String,
            tip: null == tip
                ? _value.tip
                : tip // ignore: cast_nullable_to_non_nullable
                      as String,
            videoUrl: freezed == videoUrl
                ? _value.videoUrl
                : videoUrl // ignore: cast_nullable_to_non_nullable
                      as String?,
            videoTitle: freezed == videoTitle
                ? _value.videoTitle
                : videoTitle // ignore: cast_nullable_to_non_nullable
                      as String?,
            createdAt: freezed == createdAt
                ? _value.createdAt
                : createdAt // ignore: cast_nullable_to_non_nullable
                      as DateTime?,
            updatedAt: freezed == updatedAt
                ? _value.updatedAt
                : updatedAt // ignore: cast_nullable_to_non_nullable
                      as DateTime?,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$ComponentTipModelImplCopyWith<$Res>
    implements $ComponentTipModelCopyWith<$Res> {
  factory _$$ComponentTipModelImplCopyWith(
    _$ComponentTipModelImpl value,
    $Res Function(_$ComponentTipModelImpl) then,
  ) = __$$ComponentTipModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String id,
    @JsonKey(name: 'service_type') String serviceType,
    String tip,
    @JsonKey(name: 'video_url') String? videoUrl,
    @JsonKey(name: 'video_title') String? videoTitle,
    @JsonKey(name: 'created_at') DateTime? createdAt,
    @JsonKey(name: 'updated_at') DateTime? updatedAt,
  });
}

/// @nodoc
class __$$ComponentTipModelImplCopyWithImpl<$Res>
    extends _$ComponentTipModelCopyWithImpl<$Res, _$ComponentTipModelImpl>
    implements _$$ComponentTipModelImplCopyWith<$Res> {
  __$$ComponentTipModelImplCopyWithImpl(
    _$ComponentTipModelImpl _value,
    $Res Function(_$ComponentTipModelImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of ComponentTipModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? serviceType = null,
    Object? tip = null,
    Object? videoUrl = freezed,
    Object? videoTitle = freezed,
    Object? createdAt = freezed,
    Object? updatedAt = freezed,
  }) {
    return _then(
      _$ComponentTipModelImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        serviceType: null == serviceType
            ? _value.serviceType
            : serviceType // ignore: cast_nullable_to_non_nullable
                  as String,
        tip: null == tip
            ? _value.tip
            : tip // ignore: cast_nullable_to_non_nullable
                  as String,
        videoUrl: freezed == videoUrl
            ? _value.videoUrl
            : videoUrl // ignore: cast_nullable_to_non_nullable
                  as String?,
        videoTitle: freezed == videoTitle
            ? _value.videoTitle
            : videoTitle // ignore: cast_nullable_to_non_nullable
                  as String?,
        createdAt: freezed == createdAt
            ? _value.createdAt
            : createdAt // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
        updatedAt: freezed == updatedAt
            ? _value.updatedAt
            : updatedAt // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$ComponentTipModelImpl extends _ComponentTipModel {
  const _$ComponentTipModelImpl({
    required this.id,
    @JsonKey(name: 'service_type') required this.serviceType,
    required this.tip,
    @JsonKey(name: 'video_url') this.videoUrl,
    @JsonKey(name: 'video_title') this.videoTitle,
    @JsonKey(name: 'created_at') this.createdAt,
    @JsonKey(name: 'updated_at') this.updatedAt,
  }) : super._();

  factory _$ComponentTipModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$ComponentTipModelImplFromJson(json);

  @override
  final String id;
  @override
  @JsonKey(name: 'service_type')
  final String serviceType;
  @override
  final String tip;
  @override
  @JsonKey(name: 'video_url')
  final String? videoUrl;
  @override
  @JsonKey(name: 'video_title')
  final String? videoTitle;
  @override
  @JsonKey(name: 'created_at')
  final DateTime? createdAt;
  @override
  @JsonKey(name: 'updated_at')
  final DateTime? updatedAt;

  @override
  String toString() {
    return 'ComponentTipModel(id: $id, serviceType: $serviceType, tip: $tip, videoUrl: $videoUrl, videoTitle: $videoTitle, createdAt: $createdAt, updatedAt: $updatedAt)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ComponentTipModelImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.serviceType, serviceType) ||
                other.serviceType == serviceType) &&
            (identical(other.tip, tip) || other.tip == tip) &&
            (identical(other.videoUrl, videoUrl) ||
                other.videoUrl == videoUrl) &&
            (identical(other.videoTitle, videoTitle) ||
                other.videoTitle == videoTitle) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.updatedAt, updatedAt) ||
                other.updatedAt == updatedAt));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    id,
    serviceType,
    tip,
    videoUrl,
    videoTitle,
    createdAt,
    updatedAt,
  );

  /// Create a copy of ComponentTipModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ComponentTipModelImplCopyWith<_$ComponentTipModelImpl> get copyWith =>
      __$$ComponentTipModelImplCopyWithImpl<_$ComponentTipModelImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$ComponentTipModelImplToJson(this);
  }
}

abstract class _ComponentTipModel extends ComponentTipModel {
  const factory _ComponentTipModel({
    required final String id,
    @JsonKey(name: 'service_type') required final String serviceType,
    required final String tip,
    @JsonKey(name: 'video_url') final String? videoUrl,
    @JsonKey(name: 'video_title') final String? videoTitle,
    @JsonKey(name: 'created_at') final DateTime? createdAt,
    @JsonKey(name: 'updated_at') final DateTime? updatedAt,
  }) = _$ComponentTipModelImpl;
  const _ComponentTipModel._() : super._();

  factory _ComponentTipModel.fromJson(Map<String, dynamic> json) =
      _$ComponentTipModelImpl.fromJson;

  @override
  String get id;
  @override
  @JsonKey(name: 'service_type')
  String get serviceType;
  @override
  String get tip;
  @override
  @JsonKey(name: 'video_url')
  String? get videoUrl;
  @override
  @JsonKey(name: 'video_title')
  String? get videoTitle;
  @override
  @JsonKey(name: 'created_at')
  DateTime? get createdAt;
  @override
  @JsonKey(name: 'updated_at')
  DateTime? get updatedAt;

  /// Create a copy of ComponentTipModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ComponentTipModelImplCopyWith<_$ComponentTipModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

UserAIQuestionModel _$UserAIQuestionModelFromJson(Map<String, dynamic> json) {
  return _UserAIQuestionModel.fromJson(json);
}

/// @nodoc
mixin _$UserAIQuestionModel {
  String get id => throw _privateConstructorUsedError;
  @JsonKey(name: 'user_id')
  String get userId => throw _privateConstructorUsedError;
  @JsonKey(name: 'component_type')
  String get componentType => throw _privateConstructorUsedError;
  String get question => throw _privateConstructorUsedError;
  String? get answer => throw _privateConstructorUsedError;
  @JsonKey(name: 'asked_at')
  DateTime? get askedAt => throw _privateConstructorUsedError;

  /// Serializes this UserAIQuestionModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of UserAIQuestionModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $UserAIQuestionModelCopyWith<UserAIQuestionModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $UserAIQuestionModelCopyWith<$Res> {
  factory $UserAIQuestionModelCopyWith(
    UserAIQuestionModel value,
    $Res Function(UserAIQuestionModel) then,
  ) = _$UserAIQuestionModelCopyWithImpl<$Res, UserAIQuestionModel>;
  @useResult
  $Res call({
    String id,
    @JsonKey(name: 'user_id') String userId,
    @JsonKey(name: 'component_type') String componentType,
    String question,
    String? answer,
    @JsonKey(name: 'asked_at') DateTime? askedAt,
  });
}

/// @nodoc
class _$UserAIQuestionModelCopyWithImpl<$Res, $Val extends UserAIQuestionModel>
    implements $UserAIQuestionModelCopyWith<$Res> {
  _$UserAIQuestionModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of UserAIQuestionModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? userId = null,
    Object? componentType = null,
    Object? question = null,
    Object? answer = freezed,
    Object? askedAt = freezed,
  }) {
    return _then(
      _value.copyWith(
            id: null == id
                ? _value.id
                : id // ignore: cast_nullable_to_non_nullable
                      as String,
            userId: null == userId
                ? _value.userId
                : userId // ignore: cast_nullable_to_non_nullable
                      as String,
            componentType: null == componentType
                ? _value.componentType
                : componentType // ignore: cast_nullable_to_non_nullable
                      as String,
            question: null == question
                ? _value.question
                : question // ignore: cast_nullable_to_non_nullable
                      as String,
            answer: freezed == answer
                ? _value.answer
                : answer // ignore: cast_nullable_to_non_nullable
                      as String?,
            askedAt: freezed == askedAt
                ? _value.askedAt
                : askedAt // ignore: cast_nullable_to_non_nullable
                      as DateTime?,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$UserAIQuestionModelImplCopyWith<$Res>
    implements $UserAIQuestionModelCopyWith<$Res> {
  factory _$$UserAIQuestionModelImplCopyWith(
    _$UserAIQuestionModelImpl value,
    $Res Function(_$UserAIQuestionModelImpl) then,
  ) = __$$UserAIQuestionModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String id,
    @JsonKey(name: 'user_id') String userId,
    @JsonKey(name: 'component_type') String componentType,
    String question,
    String? answer,
    @JsonKey(name: 'asked_at') DateTime? askedAt,
  });
}

/// @nodoc
class __$$UserAIQuestionModelImplCopyWithImpl<$Res>
    extends _$UserAIQuestionModelCopyWithImpl<$Res, _$UserAIQuestionModelImpl>
    implements _$$UserAIQuestionModelImplCopyWith<$Res> {
  __$$UserAIQuestionModelImplCopyWithImpl(
    _$UserAIQuestionModelImpl _value,
    $Res Function(_$UserAIQuestionModelImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of UserAIQuestionModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? userId = null,
    Object? componentType = null,
    Object? question = null,
    Object? answer = freezed,
    Object? askedAt = freezed,
  }) {
    return _then(
      _$UserAIQuestionModelImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        userId: null == userId
            ? _value.userId
            : userId // ignore: cast_nullable_to_non_nullable
                  as String,
        componentType: null == componentType
            ? _value.componentType
            : componentType // ignore: cast_nullable_to_non_nullable
                  as String,
        question: null == question
            ? _value.question
            : question // ignore: cast_nullable_to_non_nullable
                  as String,
        answer: freezed == answer
            ? _value.answer
            : answer // ignore: cast_nullable_to_non_nullable
                  as String?,
        askedAt: freezed == askedAt
            ? _value.askedAt
            : askedAt // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$UserAIQuestionModelImpl implements _UserAIQuestionModel {
  const _$UserAIQuestionModelImpl({
    required this.id,
    @JsonKey(name: 'user_id') required this.userId,
    @JsonKey(name: 'component_type') required this.componentType,
    required this.question,
    this.answer,
    @JsonKey(name: 'asked_at') this.askedAt,
  });

  factory _$UserAIQuestionModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$UserAIQuestionModelImplFromJson(json);

  @override
  final String id;
  @override
  @JsonKey(name: 'user_id')
  final String userId;
  @override
  @JsonKey(name: 'component_type')
  final String componentType;
  @override
  final String question;
  @override
  final String? answer;
  @override
  @JsonKey(name: 'asked_at')
  final DateTime? askedAt;

  @override
  String toString() {
    return 'UserAIQuestionModel(id: $id, userId: $userId, componentType: $componentType, question: $question, answer: $answer, askedAt: $askedAt)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$UserAIQuestionModelImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.userId, userId) || other.userId == userId) &&
            (identical(other.componentType, componentType) ||
                other.componentType == componentType) &&
            (identical(other.question, question) ||
                other.question == question) &&
            (identical(other.answer, answer) || other.answer == answer) &&
            (identical(other.askedAt, askedAt) || other.askedAt == askedAt));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    id,
    userId,
    componentType,
    question,
    answer,
    askedAt,
  );

  /// Create a copy of UserAIQuestionModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$UserAIQuestionModelImplCopyWith<_$UserAIQuestionModelImpl> get copyWith =>
      __$$UserAIQuestionModelImplCopyWithImpl<_$UserAIQuestionModelImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$UserAIQuestionModelImplToJson(this);
  }
}

abstract class _UserAIQuestionModel implements UserAIQuestionModel {
  const factory _UserAIQuestionModel({
    required final String id,
    @JsonKey(name: 'user_id') required final String userId,
    @JsonKey(name: 'component_type') required final String componentType,
    required final String question,
    final String? answer,
    @JsonKey(name: 'asked_at') final DateTime? askedAt,
  }) = _$UserAIQuestionModelImpl;

  factory _UserAIQuestionModel.fromJson(Map<String, dynamic> json) =
      _$UserAIQuestionModelImpl.fromJson;

  @override
  String get id;
  @override
  @JsonKey(name: 'user_id')
  String get userId;
  @override
  @JsonKey(name: 'component_type')
  String get componentType;
  @override
  String get question;
  @override
  String? get answer;
  @override
  @JsonKey(name: 'asked_at')
  DateTime? get askedAt;

  /// Create a copy of UserAIQuestionModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$UserAIQuestionModelImplCopyWith<_$UserAIQuestionModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
