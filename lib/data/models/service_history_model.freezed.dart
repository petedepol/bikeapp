// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'service_history_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

ServiceHistoryModel _$ServiceHistoryModelFromJson(Map<String, dynamic> json) {
  return _ServiceHistoryModel.fromJson(json);
}

/// @nodoc
mixin _$ServiceHistoryModel {
  String get id => throw _privateConstructorUsedError;
  @JsonKey(name: 'component_id')
  String get componentId => throw _privateConstructorUsedError;
  @JsonKey(name: 'service_interval_id')
  String? get serviceIntervalId => throw _privateConstructorUsedError;
  String get action => throw _privateConstructorUsedError;
  @JsonKey(name: 'action_date')
  DateTime get actionDate => throw _privateConstructorUsedError;
  @JsonKey(name: 'at_km')
  double? get atKm => throw _privateConstructorUsedError;
  @JsonKey(name: 'at_hours')
  double? get atHours => throw _privateConstructorUsedError;
  String? get notes => throw _privateConstructorUsedError;
  double? get cost => throw _privateConstructorUsedError;
  @JsonKey(name: 'created_at')
  DateTime? get createdAt => throw _privateConstructorUsedError;

  /// Serializes this ServiceHistoryModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of ServiceHistoryModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $ServiceHistoryModelCopyWith<ServiceHistoryModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ServiceHistoryModelCopyWith<$Res> {
  factory $ServiceHistoryModelCopyWith(
    ServiceHistoryModel value,
    $Res Function(ServiceHistoryModel) then,
  ) = _$ServiceHistoryModelCopyWithImpl<$Res, ServiceHistoryModel>;
  @useResult
  $Res call({
    String id,
    @JsonKey(name: 'component_id') String componentId,
    @JsonKey(name: 'service_interval_id') String? serviceIntervalId,
    String action,
    @JsonKey(name: 'action_date') DateTime actionDate,
    @JsonKey(name: 'at_km') double? atKm,
    @JsonKey(name: 'at_hours') double? atHours,
    String? notes,
    double? cost,
    @JsonKey(name: 'created_at') DateTime? createdAt,
  });
}

/// @nodoc
class _$ServiceHistoryModelCopyWithImpl<$Res, $Val extends ServiceHistoryModel>
    implements $ServiceHistoryModelCopyWith<$Res> {
  _$ServiceHistoryModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of ServiceHistoryModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? componentId = null,
    Object? serviceIntervalId = freezed,
    Object? action = null,
    Object? actionDate = null,
    Object? atKm = freezed,
    Object? atHours = freezed,
    Object? notes = freezed,
    Object? cost = freezed,
    Object? createdAt = freezed,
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
            serviceIntervalId: freezed == serviceIntervalId
                ? _value.serviceIntervalId
                : serviceIntervalId // ignore: cast_nullable_to_non_nullable
                      as String?,
            action: null == action
                ? _value.action
                : action // ignore: cast_nullable_to_non_nullable
                      as String,
            actionDate: null == actionDate
                ? _value.actionDate
                : actionDate // ignore: cast_nullable_to_non_nullable
                      as DateTime,
            atKm: freezed == atKm
                ? _value.atKm
                : atKm // ignore: cast_nullable_to_non_nullable
                      as double?,
            atHours: freezed == atHours
                ? _value.atHours
                : atHours // ignore: cast_nullable_to_non_nullable
                      as double?,
            notes: freezed == notes
                ? _value.notes
                : notes // ignore: cast_nullable_to_non_nullable
                      as String?,
            cost: freezed == cost
                ? _value.cost
                : cost // ignore: cast_nullable_to_non_nullable
                      as double?,
            createdAt: freezed == createdAt
                ? _value.createdAt
                : createdAt // ignore: cast_nullable_to_non_nullable
                      as DateTime?,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$ServiceHistoryModelImplCopyWith<$Res>
    implements $ServiceHistoryModelCopyWith<$Res> {
  factory _$$ServiceHistoryModelImplCopyWith(
    _$ServiceHistoryModelImpl value,
    $Res Function(_$ServiceHistoryModelImpl) then,
  ) = __$$ServiceHistoryModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String id,
    @JsonKey(name: 'component_id') String componentId,
    @JsonKey(name: 'service_interval_id') String? serviceIntervalId,
    String action,
    @JsonKey(name: 'action_date') DateTime actionDate,
    @JsonKey(name: 'at_km') double? atKm,
    @JsonKey(name: 'at_hours') double? atHours,
    String? notes,
    double? cost,
    @JsonKey(name: 'created_at') DateTime? createdAt,
  });
}

/// @nodoc
class __$$ServiceHistoryModelImplCopyWithImpl<$Res>
    extends _$ServiceHistoryModelCopyWithImpl<$Res, _$ServiceHistoryModelImpl>
    implements _$$ServiceHistoryModelImplCopyWith<$Res> {
  __$$ServiceHistoryModelImplCopyWithImpl(
    _$ServiceHistoryModelImpl _value,
    $Res Function(_$ServiceHistoryModelImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of ServiceHistoryModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? componentId = null,
    Object? serviceIntervalId = freezed,
    Object? action = null,
    Object? actionDate = null,
    Object? atKm = freezed,
    Object? atHours = freezed,
    Object? notes = freezed,
    Object? cost = freezed,
    Object? createdAt = freezed,
  }) {
    return _then(
      _$ServiceHistoryModelImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        componentId: null == componentId
            ? _value.componentId
            : componentId // ignore: cast_nullable_to_non_nullable
                  as String,
        serviceIntervalId: freezed == serviceIntervalId
            ? _value.serviceIntervalId
            : serviceIntervalId // ignore: cast_nullable_to_non_nullable
                  as String?,
        action: null == action
            ? _value.action
            : action // ignore: cast_nullable_to_non_nullable
                  as String,
        actionDate: null == actionDate
            ? _value.actionDate
            : actionDate // ignore: cast_nullable_to_non_nullable
                  as DateTime,
        atKm: freezed == atKm
            ? _value.atKm
            : atKm // ignore: cast_nullable_to_non_nullable
                  as double?,
        atHours: freezed == atHours
            ? _value.atHours
            : atHours // ignore: cast_nullable_to_non_nullable
                  as double?,
        notes: freezed == notes
            ? _value.notes
            : notes // ignore: cast_nullable_to_non_nullable
                  as String?,
        cost: freezed == cost
            ? _value.cost
            : cost // ignore: cast_nullable_to_non_nullable
                  as double?,
        createdAt: freezed == createdAt
            ? _value.createdAt
            : createdAt // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$ServiceHistoryModelImpl extends _ServiceHistoryModel {
  const _$ServiceHistoryModelImpl({
    required this.id,
    @JsonKey(name: 'component_id') required this.componentId,
    @JsonKey(name: 'service_interval_id') this.serviceIntervalId,
    required this.action,
    @JsonKey(name: 'action_date') required this.actionDate,
    @JsonKey(name: 'at_km') this.atKm,
    @JsonKey(name: 'at_hours') this.atHours,
    this.notes,
    this.cost,
    @JsonKey(name: 'created_at') this.createdAt,
  }) : super._();

  factory _$ServiceHistoryModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$ServiceHistoryModelImplFromJson(json);

  @override
  final String id;
  @override
  @JsonKey(name: 'component_id')
  final String componentId;
  @override
  @JsonKey(name: 'service_interval_id')
  final String? serviceIntervalId;
  @override
  final String action;
  @override
  @JsonKey(name: 'action_date')
  final DateTime actionDate;
  @override
  @JsonKey(name: 'at_km')
  final double? atKm;
  @override
  @JsonKey(name: 'at_hours')
  final double? atHours;
  @override
  final String? notes;
  @override
  final double? cost;
  @override
  @JsonKey(name: 'created_at')
  final DateTime? createdAt;

  @override
  String toString() {
    return 'ServiceHistoryModel(id: $id, componentId: $componentId, serviceIntervalId: $serviceIntervalId, action: $action, actionDate: $actionDate, atKm: $atKm, atHours: $atHours, notes: $notes, cost: $cost, createdAt: $createdAt)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ServiceHistoryModelImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.componentId, componentId) ||
                other.componentId == componentId) &&
            (identical(other.serviceIntervalId, serviceIntervalId) ||
                other.serviceIntervalId == serviceIntervalId) &&
            (identical(other.action, action) || other.action == action) &&
            (identical(other.actionDate, actionDate) ||
                other.actionDate == actionDate) &&
            (identical(other.atKm, atKm) || other.atKm == atKm) &&
            (identical(other.atHours, atHours) || other.atHours == atHours) &&
            (identical(other.notes, notes) || other.notes == notes) &&
            (identical(other.cost, cost) || other.cost == cost) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    id,
    componentId,
    serviceIntervalId,
    action,
    actionDate,
    atKm,
    atHours,
    notes,
    cost,
    createdAt,
  );

  /// Create a copy of ServiceHistoryModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ServiceHistoryModelImplCopyWith<_$ServiceHistoryModelImpl> get copyWith =>
      __$$ServiceHistoryModelImplCopyWithImpl<_$ServiceHistoryModelImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$ServiceHistoryModelImplToJson(this);
  }
}

abstract class _ServiceHistoryModel extends ServiceHistoryModel {
  const factory _ServiceHistoryModel({
    required final String id,
    @JsonKey(name: 'component_id') required final String componentId,
    @JsonKey(name: 'service_interval_id') final String? serviceIntervalId,
    required final String action,
    @JsonKey(name: 'action_date') required final DateTime actionDate,
    @JsonKey(name: 'at_km') final double? atKm,
    @JsonKey(name: 'at_hours') final double? atHours,
    final String? notes,
    final double? cost,
    @JsonKey(name: 'created_at') final DateTime? createdAt,
  }) = _$ServiceHistoryModelImpl;
  const _ServiceHistoryModel._() : super._();

  factory _ServiceHistoryModel.fromJson(Map<String, dynamic> json) =
      _$ServiceHistoryModelImpl.fromJson;

  @override
  String get id;
  @override
  @JsonKey(name: 'component_id')
  String get componentId;
  @override
  @JsonKey(name: 'service_interval_id')
  String? get serviceIntervalId;
  @override
  String get action;
  @override
  @JsonKey(name: 'action_date')
  DateTime get actionDate;
  @override
  @JsonKey(name: 'at_km')
  double? get atKm;
  @override
  @JsonKey(name: 'at_hours')
  double? get atHours;
  @override
  String? get notes;
  @override
  double? get cost;
  @override
  @JsonKey(name: 'created_at')
  DateTime? get createdAt;

  /// Create a copy of ServiceHistoryModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ServiceHistoryModelImplCopyWith<_$ServiceHistoryModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
