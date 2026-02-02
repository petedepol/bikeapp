// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'component_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

ComponentModel _$ComponentModelFromJson(Map<String, dynamic> json) {
  return _ComponentModel.fromJson(json);
}

/// @nodoc
mixin _$ComponentModel {
  String get id => throw _privateConstructorUsedError;
  @JsonKey(name: 'bike_id')
  String get bikeId => throw _privateConstructorUsedError;
  String get name => throw _privateConstructorUsedError;
  @JsonKey(name: 'component_type')
  String get componentType => throw _privateConstructorUsedError;
  String? get brand => throw _privateConstructorUsedError;
  String? get model => throw _privateConstructorUsedError;
  @JsonKey(name: 'installed_date')
  DateTime? get installedDate => throw _privateConstructorUsedError;
  @JsonKey(name: 'installed_at_km')
  double get installedAtKm => throw _privateConstructorUsedError;
  @JsonKey(name: 'installed_at_hours')
  double get installedAtHours => throw _privateConstructorUsedError;
  String? get notes => throw _privateConstructorUsedError;
  @JsonKey(name: 'created_at')
  DateTime? get createdAt => throw _privateConstructorUsedError;
  @JsonKey(name: 'updated_at')
  DateTime? get updatedAt => throw _privateConstructorUsedError;

  /// Serializes this ComponentModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of ComponentModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $ComponentModelCopyWith<ComponentModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ComponentModelCopyWith<$Res> {
  factory $ComponentModelCopyWith(
    ComponentModel value,
    $Res Function(ComponentModel) then,
  ) = _$ComponentModelCopyWithImpl<$Res, ComponentModel>;
  @useResult
  $Res call({
    String id,
    @JsonKey(name: 'bike_id') String bikeId,
    String name,
    @JsonKey(name: 'component_type') String componentType,
    String? brand,
    String? model,
    @JsonKey(name: 'installed_date') DateTime? installedDate,
    @JsonKey(name: 'installed_at_km') double installedAtKm,
    @JsonKey(name: 'installed_at_hours') double installedAtHours,
    String? notes,
    @JsonKey(name: 'created_at') DateTime? createdAt,
    @JsonKey(name: 'updated_at') DateTime? updatedAt,
  });
}

/// @nodoc
class _$ComponentModelCopyWithImpl<$Res, $Val extends ComponentModel>
    implements $ComponentModelCopyWith<$Res> {
  _$ComponentModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of ComponentModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? bikeId = null,
    Object? name = null,
    Object? componentType = null,
    Object? brand = freezed,
    Object? model = freezed,
    Object? installedDate = freezed,
    Object? installedAtKm = null,
    Object? installedAtHours = null,
    Object? notes = freezed,
    Object? createdAt = freezed,
    Object? updatedAt = freezed,
  }) {
    return _then(
      _value.copyWith(
            id: null == id
                ? _value.id
                : id // ignore: cast_nullable_to_non_nullable
                      as String,
            bikeId: null == bikeId
                ? _value.bikeId
                : bikeId // ignore: cast_nullable_to_non_nullable
                      as String,
            name: null == name
                ? _value.name
                : name // ignore: cast_nullable_to_non_nullable
                      as String,
            componentType: null == componentType
                ? _value.componentType
                : componentType // ignore: cast_nullable_to_non_nullable
                      as String,
            brand: freezed == brand
                ? _value.brand
                : brand // ignore: cast_nullable_to_non_nullable
                      as String?,
            model: freezed == model
                ? _value.model
                : model // ignore: cast_nullable_to_non_nullable
                      as String?,
            installedDate: freezed == installedDate
                ? _value.installedDate
                : installedDate // ignore: cast_nullable_to_non_nullable
                      as DateTime?,
            installedAtKm: null == installedAtKm
                ? _value.installedAtKm
                : installedAtKm // ignore: cast_nullable_to_non_nullable
                      as double,
            installedAtHours: null == installedAtHours
                ? _value.installedAtHours
                : installedAtHours // ignore: cast_nullable_to_non_nullable
                      as double,
            notes: freezed == notes
                ? _value.notes
                : notes // ignore: cast_nullable_to_non_nullable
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
abstract class _$$ComponentModelImplCopyWith<$Res>
    implements $ComponentModelCopyWith<$Res> {
  factory _$$ComponentModelImplCopyWith(
    _$ComponentModelImpl value,
    $Res Function(_$ComponentModelImpl) then,
  ) = __$$ComponentModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String id,
    @JsonKey(name: 'bike_id') String bikeId,
    String name,
    @JsonKey(name: 'component_type') String componentType,
    String? brand,
    String? model,
    @JsonKey(name: 'installed_date') DateTime? installedDate,
    @JsonKey(name: 'installed_at_km') double installedAtKm,
    @JsonKey(name: 'installed_at_hours') double installedAtHours,
    String? notes,
    @JsonKey(name: 'created_at') DateTime? createdAt,
    @JsonKey(name: 'updated_at') DateTime? updatedAt,
  });
}

/// @nodoc
class __$$ComponentModelImplCopyWithImpl<$Res>
    extends _$ComponentModelCopyWithImpl<$Res, _$ComponentModelImpl>
    implements _$$ComponentModelImplCopyWith<$Res> {
  __$$ComponentModelImplCopyWithImpl(
    _$ComponentModelImpl _value,
    $Res Function(_$ComponentModelImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of ComponentModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? bikeId = null,
    Object? name = null,
    Object? componentType = null,
    Object? brand = freezed,
    Object? model = freezed,
    Object? installedDate = freezed,
    Object? installedAtKm = null,
    Object? installedAtHours = null,
    Object? notes = freezed,
    Object? createdAt = freezed,
    Object? updatedAt = freezed,
  }) {
    return _then(
      _$ComponentModelImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        bikeId: null == bikeId
            ? _value.bikeId
            : bikeId // ignore: cast_nullable_to_non_nullable
                  as String,
        name: null == name
            ? _value.name
            : name // ignore: cast_nullable_to_non_nullable
                  as String,
        componentType: null == componentType
            ? _value.componentType
            : componentType // ignore: cast_nullable_to_non_nullable
                  as String,
        brand: freezed == brand
            ? _value.brand
            : brand // ignore: cast_nullable_to_non_nullable
                  as String?,
        model: freezed == model
            ? _value.model
            : model // ignore: cast_nullable_to_non_nullable
                  as String?,
        installedDate: freezed == installedDate
            ? _value.installedDate
            : installedDate // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
        installedAtKm: null == installedAtKm
            ? _value.installedAtKm
            : installedAtKm // ignore: cast_nullable_to_non_nullable
                  as double,
        installedAtHours: null == installedAtHours
            ? _value.installedAtHours
            : installedAtHours // ignore: cast_nullable_to_non_nullable
                  as double,
        notes: freezed == notes
            ? _value.notes
            : notes // ignore: cast_nullable_to_non_nullable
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
class _$ComponentModelImpl extends _ComponentModel {
  const _$ComponentModelImpl({
    required this.id,
    @JsonKey(name: 'bike_id') required this.bikeId,
    required this.name,
    @JsonKey(name: 'component_type') required this.componentType,
    this.brand,
    this.model,
    @JsonKey(name: 'installed_date') this.installedDate,
    @JsonKey(name: 'installed_at_km') this.installedAtKm = 0,
    @JsonKey(name: 'installed_at_hours') this.installedAtHours = 0,
    this.notes,
    @JsonKey(name: 'created_at') this.createdAt,
    @JsonKey(name: 'updated_at') this.updatedAt,
  }) : super._();

  factory _$ComponentModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$ComponentModelImplFromJson(json);

  @override
  final String id;
  @override
  @JsonKey(name: 'bike_id')
  final String bikeId;
  @override
  final String name;
  @override
  @JsonKey(name: 'component_type')
  final String componentType;
  @override
  final String? brand;
  @override
  final String? model;
  @override
  @JsonKey(name: 'installed_date')
  final DateTime? installedDate;
  @override
  @JsonKey(name: 'installed_at_km')
  final double installedAtKm;
  @override
  @JsonKey(name: 'installed_at_hours')
  final double installedAtHours;
  @override
  final String? notes;
  @override
  @JsonKey(name: 'created_at')
  final DateTime? createdAt;
  @override
  @JsonKey(name: 'updated_at')
  final DateTime? updatedAt;

  @override
  String toString() {
    return 'ComponentModel(id: $id, bikeId: $bikeId, name: $name, componentType: $componentType, brand: $brand, model: $model, installedDate: $installedDate, installedAtKm: $installedAtKm, installedAtHours: $installedAtHours, notes: $notes, createdAt: $createdAt, updatedAt: $updatedAt)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ComponentModelImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.bikeId, bikeId) || other.bikeId == bikeId) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.componentType, componentType) ||
                other.componentType == componentType) &&
            (identical(other.brand, brand) || other.brand == brand) &&
            (identical(other.model, model) || other.model == model) &&
            (identical(other.installedDate, installedDate) ||
                other.installedDate == installedDate) &&
            (identical(other.installedAtKm, installedAtKm) ||
                other.installedAtKm == installedAtKm) &&
            (identical(other.installedAtHours, installedAtHours) ||
                other.installedAtHours == installedAtHours) &&
            (identical(other.notes, notes) || other.notes == notes) &&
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
    bikeId,
    name,
    componentType,
    brand,
    model,
    installedDate,
    installedAtKm,
    installedAtHours,
    notes,
    createdAt,
    updatedAt,
  );

  /// Create a copy of ComponentModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ComponentModelImplCopyWith<_$ComponentModelImpl> get copyWith =>
      __$$ComponentModelImplCopyWithImpl<_$ComponentModelImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$ComponentModelImplToJson(this);
  }
}

abstract class _ComponentModel extends ComponentModel {
  const factory _ComponentModel({
    required final String id,
    @JsonKey(name: 'bike_id') required final String bikeId,
    required final String name,
    @JsonKey(name: 'component_type') required final String componentType,
    final String? brand,
    final String? model,
    @JsonKey(name: 'installed_date') final DateTime? installedDate,
    @JsonKey(name: 'installed_at_km') final double installedAtKm,
    @JsonKey(name: 'installed_at_hours') final double installedAtHours,
    final String? notes,
    @JsonKey(name: 'created_at') final DateTime? createdAt,
    @JsonKey(name: 'updated_at') final DateTime? updatedAt,
  }) = _$ComponentModelImpl;
  const _ComponentModel._() : super._();

  factory _ComponentModel.fromJson(Map<String, dynamic> json) =
      _$ComponentModelImpl.fromJson;

  @override
  String get id;
  @override
  @JsonKey(name: 'bike_id')
  String get bikeId;
  @override
  String get name;
  @override
  @JsonKey(name: 'component_type')
  String get componentType;
  @override
  String? get brand;
  @override
  String? get model;
  @override
  @JsonKey(name: 'installed_date')
  DateTime? get installedDate;
  @override
  @JsonKey(name: 'installed_at_km')
  double get installedAtKm;
  @override
  @JsonKey(name: 'installed_at_hours')
  double get installedAtHours;
  @override
  String? get notes;
  @override
  @JsonKey(name: 'created_at')
  DateTime? get createdAt;
  @override
  @JsonKey(name: 'updated_at')
  DateTime? get updatedAt;

  /// Create a copy of ComponentModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ComponentModelImplCopyWith<_$ComponentModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
