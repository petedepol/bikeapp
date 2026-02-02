// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'service_interval_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

ServiceIntervalModel _$ServiceIntervalModelFromJson(Map<String, dynamic> json) {
  return _ServiceIntervalModel.fromJson(json);
}

/// @nodoc
mixin _$ServiceIntervalModel {
  String get id => throw _privateConstructorUsedError;
  @JsonKey(name: 'component_id')
  String get componentId => throw _privateConstructorUsedError;
  String get name => throw _privateConstructorUsedError;
  @JsonKey(name: 'interval_type')
  String get intervalType => throw _privateConstructorUsedError;
  @JsonKey(name: 'interval_value')
  int get intervalValue => throw _privateConstructorUsedError;
  @JsonKey(name: 'last_serviced_date')
  DateTime? get lastServicedDate => throw _privateConstructorUsedError;
  @JsonKey(name: 'last_serviced_at_km')
  double? get lastServicedAtKm => throw _privateConstructorUsedError;
  @JsonKey(name: 'last_serviced_at_hours')
  double? get lastServicedAtHours => throw _privateConstructorUsedError;
  @JsonKey(name: 'is_custom')
  bool get isCustom => throw _privateConstructorUsedError;
  @JsonKey(name: 'created_at')
  DateTime? get createdAt => throw _privateConstructorUsedError;
  @JsonKey(name: 'updated_at')
  DateTime? get updatedAt => throw _privateConstructorUsedError;

  /// Serializes this ServiceIntervalModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of ServiceIntervalModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $ServiceIntervalModelCopyWith<ServiceIntervalModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ServiceIntervalModelCopyWith<$Res> {
  factory $ServiceIntervalModelCopyWith(
    ServiceIntervalModel value,
    $Res Function(ServiceIntervalModel) then,
  ) = _$ServiceIntervalModelCopyWithImpl<$Res, ServiceIntervalModel>;
  @useResult
  $Res call({
    String id,
    @JsonKey(name: 'component_id') String componentId,
    String name,
    @JsonKey(name: 'interval_type') String intervalType,
    @JsonKey(name: 'interval_value') int intervalValue,
    @JsonKey(name: 'last_serviced_date') DateTime? lastServicedDate,
    @JsonKey(name: 'last_serviced_at_km') double? lastServicedAtKm,
    @JsonKey(name: 'last_serviced_at_hours') double? lastServicedAtHours,
    @JsonKey(name: 'is_custom') bool isCustom,
    @JsonKey(name: 'created_at') DateTime? createdAt,
    @JsonKey(name: 'updated_at') DateTime? updatedAt,
  });
}

/// @nodoc
class _$ServiceIntervalModelCopyWithImpl<
  $Res,
  $Val extends ServiceIntervalModel
>
    implements $ServiceIntervalModelCopyWith<$Res> {
  _$ServiceIntervalModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of ServiceIntervalModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? componentId = null,
    Object? name = null,
    Object? intervalType = null,
    Object? intervalValue = null,
    Object? lastServicedDate = freezed,
    Object? lastServicedAtKm = freezed,
    Object? lastServicedAtHours = freezed,
    Object? isCustom = null,
    Object? createdAt = freezed,
    Object? updatedAt = freezed,
  }) {
    return _then(
      _value.copyWith(
            id: null == id
                ? _value.id
                : id // ignore: cast_nullable_to_non_nullable
                      as String,
            componentId: null == componentId
                ? _value.componentId
                : componentId // ignore: cast_nullable_to_non_nullable
                      as String,
            name: null == name
                ? _value.name
                : name // ignore: cast_nullable_to_non_nullable
                      as String,
            intervalType: null == intervalType
                ? _value.intervalType
                : intervalType // ignore: cast_nullable_to_non_nullable
                      as String,
            intervalValue: null == intervalValue
                ? _value.intervalValue
                : intervalValue // ignore: cast_nullable_to_non_nullable
                      as int,
            lastServicedDate: freezed == lastServicedDate
                ? _value.lastServicedDate
                : lastServicedDate // ignore: cast_nullable_to_non_nullable
                      as DateTime?,
            lastServicedAtKm: freezed == lastServicedAtKm
                ? _value.lastServicedAtKm
                : lastServicedAtKm // ignore: cast_nullable_to_non_nullable
                      as double?,
            lastServicedAtHours: freezed == lastServicedAtHours
                ? _value.lastServicedAtHours
                : lastServicedAtHours // ignore: cast_nullable_to_non_nullable
                      as double?,
            isCustom: null == isCustom
                ? _value.isCustom
                : isCustom // ignore: cast_nullable_to_non_nullable
                      as bool,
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
abstract class _$$ServiceIntervalModelImplCopyWith<$Res>
    implements $ServiceIntervalModelCopyWith<$Res> {
  factory _$$ServiceIntervalModelImplCopyWith(
    _$ServiceIntervalModelImpl value,
    $Res Function(_$ServiceIntervalModelImpl) then,
  ) = __$$ServiceIntervalModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String id,
    @JsonKey(name: 'component_id') String componentId,
    String name,
    @JsonKey(name: 'interval_type') String intervalType,
    @JsonKey(name: 'interval_value') int intervalValue,
    @JsonKey(name: 'last_serviced_date') DateTime? lastServicedDate,
    @JsonKey(name: 'last_serviced_at_km') double? lastServicedAtKm,
    @JsonKey(name: 'last_serviced_at_hours') double? lastServicedAtHours,
    @JsonKey(name: 'is_custom') bool isCustom,
    @JsonKey(name: 'created_at') DateTime? createdAt,
    @JsonKey(name: 'updated_at') DateTime? updatedAt,
  });
}

/// @nodoc
class __$$ServiceIntervalModelImplCopyWithImpl<$Res>
    extends _$ServiceIntervalModelCopyWithImpl<$Res, _$ServiceIntervalModelImpl>
    implements _$$ServiceIntervalModelImplCopyWith<$Res> {
  __$$ServiceIntervalModelImplCopyWithImpl(
    _$ServiceIntervalModelImpl _value,
    $Res Function(_$ServiceIntervalModelImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of ServiceIntervalModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? componentId = null,
    Object? name = null,
    Object? intervalType = null,
    Object? intervalValue = null,
    Object? lastServicedDate = freezed,
    Object? lastServicedAtKm = freezed,
    Object? lastServicedAtHours = freezed,
    Object? isCustom = null,
    Object? createdAt = freezed,
    Object? updatedAt = freezed,
  }) {
    return _then(
      _$ServiceIntervalModelImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        componentId: null == componentId
            ? _value.componentId
            : componentId // ignore: cast_nullable_to_non_nullable
                  as String,
        name: null == name
            ? _value.name
            : name // ignore: cast_nullable_to_non_nullable
                  as String,
        intervalType: null == intervalType
            ? _value.intervalType
            : intervalType // ignore: cast_nullable_to_non_nullable
                  as String,
        intervalValue: null == intervalValue
            ? _value.intervalValue
            : intervalValue // ignore: cast_nullable_to_non_nullable
                  as int,
        lastServicedDate: freezed == lastServicedDate
            ? _value.lastServicedDate
            : lastServicedDate // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
        lastServicedAtKm: freezed == lastServicedAtKm
            ? _value.lastServicedAtKm
            : lastServicedAtKm // ignore: cast_nullable_to_non_nullable
                  as double?,
        lastServicedAtHours: freezed == lastServicedAtHours
            ? _value.lastServicedAtHours
            : lastServicedAtHours // ignore: cast_nullable_to_non_nullable
                  as double?,
        isCustom: null == isCustom
            ? _value.isCustom
            : isCustom // ignore: cast_nullable_to_non_nullable
                  as bool,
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
class _$ServiceIntervalModelImpl extends _ServiceIntervalModel {
  const _$ServiceIntervalModelImpl({
    required this.id,
    @JsonKey(name: 'component_id') required this.componentId,
    required this.name,
    @JsonKey(name: 'interval_type') required this.intervalType,
    @JsonKey(name: 'interval_value') required this.intervalValue,
    @JsonKey(name: 'last_serviced_date') this.lastServicedDate,
    @JsonKey(name: 'last_serviced_at_km') this.lastServicedAtKm,
    @JsonKey(name: 'last_serviced_at_hours') this.lastServicedAtHours,
    @JsonKey(name: 'is_custom') this.isCustom = false,
    @JsonKey(name: 'created_at') this.createdAt,
    @JsonKey(name: 'updated_at') this.updatedAt,
  }) : super._();

  factory _$ServiceIntervalModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$ServiceIntervalModelImplFromJson(json);

  @override
  final String id;
  @override
  @JsonKey(name: 'component_id')
  final String componentId;
  @override
  final String name;
  @override
  @JsonKey(name: 'interval_type')
  final String intervalType;
  @override
  @JsonKey(name: 'interval_value')
  final int intervalValue;
  @override
  @JsonKey(name: 'last_serviced_date')
  final DateTime? lastServicedDate;
  @override
  @JsonKey(name: 'last_serviced_at_km')
  final double? lastServicedAtKm;
  @override
  @JsonKey(name: 'last_serviced_at_hours')
  final double? lastServicedAtHours;
  @override
  @JsonKey(name: 'is_custom')
  final bool isCustom;
  @override
  @JsonKey(name: 'created_at')
  final DateTime? createdAt;
  @override
  @JsonKey(name: 'updated_at')
  final DateTime? updatedAt;

  @override
  String toString() {
    return 'ServiceIntervalModel(id: $id, componentId: $componentId, name: $name, intervalType: $intervalType, intervalValue: $intervalValue, lastServicedDate: $lastServicedDate, lastServicedAtKm: $lastServicedAtKm, lastServicedAtHours: $lastServicedAtHours, isCustom: $isCustom, createdAt: $createdAt, updatedAt: $updatedAt)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ServiceIntervalModelImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.componentId, componentId) ||
                other.componentId == componentId) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.intervalType, intervalType) ||
                other.intervalType == intervalType) &&
            (identical(other.intervalValue, intervalValue) ||
                other.intervalValue == intervalValue) &&
            (identical(other.lastServicedDate, lastServicedDate) ||
                other.lastServicedDate == lastServicedDate) &&
            (identical(other.lastServicedAtKm, lastServicedAtKm) ||
                other.lastServicedAtKm == lastServicedAtKm) &&
            (identical(other.lastServicedAtHours, lastServicedAtHours) ||
                other.lastServicedAtHours == lastServicedAtHours) &&
            (identical(other.isCustom, isCustom) ||
                other.isCustom == isCustom) &&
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
    componentId,
    name,
    intervalType,
    intervalValue,
    lastServicedDate,
    lastServicedAtKm,
    lastServicedAtHours,
    isCustom,
    createdAt,
    updatedAt,
  );

  /// Create a copy of ServiceIntervalModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ServiceIntervalModelImplCopyWith<_$ServiceIntervalModelImpl>
  get copyWith =>
      __$$ServiceIntervalModelImplCopyWithImpl<_$ServiceIntervalModelImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$ServiceIntervalModelImplToJson(this);
  }
}

abstract class _ServiceIntervalModel extends ServiceIntervalModel {
  const factory _ServiceIntervalModel({
    required final String id,
    @JsonKey(name: 'component_id') required final String componentId,
    required final String name,
    @JsonKey(name: 'interval_type') required final String intervalType,
    @JsonKey(name: 'interval_value') required final int intervalValue,
    @JsonKey(name: 'last_serviced_date') final DateTime? lastServicedDate,
    @JsonKey(name: 'last_serviced_at_km') final double? lastServicedAtKm,
    @JsonKey(name: 'last_serviced_at_hours') final double? lastServicedAtHours,
    @JsonKey(name: 'is_custom') final bool isCustom,
    @JsonKey(name: 'created_at') final DateTime? createdAt,
    @JsonKey(name: 'updated_at') final DateTime? updatedAt,
  }) = _$ServiceIntervalModelImpl;
  const _ServiceIntervalModel._() : super._();

  factory _ServiceIntervalModel.fromJson(Map<String, dynamic> json) =
      _$ServiceIntervalModelImpl.fromJson;

  @override
  String get id;
  @override
  @JsonKey(name: 'component_id')
  String get componentId;
  @override
  String get name;
  @override
  @JsonKey(name: 'interval_type')
  String get intervalType;
  @override
  @JsonKey(name: 'interval_value')
  int get intervalValue;
  @override
  @JsonKey(name: 'last_serviced_date')
  DateTime? get lastServicedDate;
  @override
  @JsonKey(name: 'last_serviced_at_km')
  double? get lastServicedAtKm;
  @override
  @JsonKey(name: 'last_serviced_at_hours')
  double? get lastServicedAtHours;
  @override
  @JsonKey(name: 'is_custom')
  bool get isCustom;
  @override
  @JsonKey(name: 'created_at')
  DateTime? get createdAt;
  @override
  @JsonKey(name: 'updated_at')
  DateTime? get updatedAt;

  /// Create a copy of ServiceIntervalModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ServiceIntervalModelImplCopyWith<_$ServiceIntervalModelImpl>
  get copyWith => throw _privateConstructorUsedError;
}
