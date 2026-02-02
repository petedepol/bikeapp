// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'ride_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

RideModel _$RideModelFromJson(Map<String, dynamic> json) {
  return _RideModel.fromJson(json);
}

/// @nodoc
mixin _$RideModel {
  String get id => throw _privateConstructorUsedError;
  @JsonKey(name: 'bike_id')
  String get bikeId => throw _privateConstructorUsedError;
  @JsonKey(name: 'ride_date')
  DateTime get rideDate => throw _privateConstructorUsedError;
  @JsonKey(name: 'distance_km')
  double get distanceKm => throw _privateConstructorUsedError;
  @JsonKey(name: 'duration_hours')
  double get durationHours => throw _privateConstructorUsedError;
  String? get title => throw _privateConstructorUsedError;
  String? get notes => throw _privateConstructorUsedError;
  @JsonKey(name: 'is_from_strava')
  bool get isFromStrava => throw _privateConstructorUsedError;
  @JsonKey(name: 'strava_activity_id')
  int? get stravaActivityId => throw _privateConstructorUsedError;
  @JsonKey(name: 'created_at')
  DateTime? get createdAt => throw _privateConstructorUsedError;

  /// Serializes this RideModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of RideModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $RideModelCopyWith<RideModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $RideModelCopyWith<$Res> {
  factory $RideModelCopyWith(RideModel value, $Res Function(RideModel) then) =
      _$RideModelCopyWithImpl<$Res, RideModel>;
  @useResult
  $Res call({
    String id,
    @JsonKey(name: 'bike_id') String bikeId,
    @JsonKey(name: 'ride_date') DateTime rideDate,
    @JsonKey(name: 'distance_km') double distanceKm,
    @JsonKey(name: 'duration_hours') double durationHours,
    String? title,
    String? notes,
    @JsonKey(name: 'is_from_strava') bool isFromStrava,
    @JsonKey(name: 'strava_activity_id') int? stravaActivityId,
    @JsonKey(name: 'created_at') DateTime? createdAt,
  });
}

/// @nodoc
class _$RideModelCopyWithImpl<$Res, $Val extends RideModel>
    implements $RideModelCopyWith<$Res> {
  _$RideModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of RideModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? bikeId = null,
    Object? rideDate = null,
    Object? distanceKm = null,
    Object? durationHours = null,
    Object? title = freezed,
    Object? notes = freezed,
    Object? isFromStrava = null,
    Object? stravaActivityId = freezed,
    Object? createdAt = freezed,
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
            rideDate: null == rideDate
                ? _value.rideDate
                : rideDate // ignore: cast_nullable_to_non_nullable
                      as DateTime,
            distanceKm: null == distanceKm
                ? _value.distanceKm
                : distanceKm // ignore: cast_nullable_to_non_nullable
                      as double,
            durationHours: null == durationHours
                ? _value.durationHours
                : durationHours // ignore: cast_nullable_to_non_nullable
                      as double,
            title: freezed == title
                ? _value.title
                : title // ignore: cast_nullable_to_non_nullable
                      as String?,
            notes: freezed == notes
                ? _value.notes
                : notes // ignore: cast_nullable_to_non_nullable
                      as String?,
            isFromStrava: null == isFromStrava
                ? _value.isFromStrava
                : isFromStrava // ignore: cast_nullable_to_non_nullable
                      as bool,
            stravaActivityId: freezed == stravaActivityId
                ? _value.stravaActivityId
                : stravaActivityId // ignore: cast_nullable_to_non_nullable
                      as int?,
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
abstract class _$$RideModelImplCopyWith<$Res>
    implements $RideModelCopyWith<$Res> {
  factory _$$RideModelImplCopyWith(
    _$RideModelImpl value,
    $Res Function(_$RideModelImpl) then,
  ) = __$$RideModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String id,
    @JsonKey(name: 'bike_id') String bikeId,
    @JsonKey(name: 'ride_date') DateTime rideDate,
    @JsonKey(name: 'distance_km') double distanceKm,
    @JsonKey(name: 'duration_hours') double durationHours,
    String? title,
    String? notes,
    @JsonKey(name: 'is_from_strava') bool isFromStrava,
    @JsonKey(name: 'strava_activity_id') int? stravaActivityId,
    @JsonKey(name: 'created_at') DateTime? createdAt,
  });
}

/// @nodoc
class __$$RideModelImplCopyWithImpl<$Res>
    extends _$RideModelCopyWithImpl<$Res, _$RideModelImpl>
    implements _$$RideModelImplCopyWith<$Res> {
  __$$RideModelImplCopyWithImpl(
    _$RideModelImpl _value,
    $Res Function(_$RideModelImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of RideModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? bikeId = null,
    Object? rideDate = null,
    Object? distanceKm = null,
    Object? durationHours = null,
    Object? title = freezed,
    Object? notes = freezed,
    Object? isFromStrava = null,
    Object? stravaActivityId = freezed,
    Object? createdAt = freezed,
  }) {
    return _then(
      _$RideModelImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        bikeId: null == bikeId
            ? _value.bikeId
            : bikeId // ignore: cast_nullable_to_non_nullable
                  as String,
        rideDate: null == rideDate
            ? _value.rideDate
            : rideDate // ignore: cast_nullable_to_non_nullable
                  as DateTime,
        distanceKm: null == distanceKm
            ? _value.distanceKm
            : distanceKm // ignore: cast_nullable_to_non_nullable
                  as double,
        durationHours: null == durationHours
            ? _value.durationHours
            : durationHours // ignore: cast_nullable_to_non_nullable
                  as double,
        title: freezed == title
            ? _value.title
            : title // ignore: cast_nullable_to_non_nullable
                  as String?,
        notes: freezed == notes
            ? _value.notes
            : notes // ignore: cast_nullable_to_non_nullable
                  as String?,
        isFromStrava: null == isFromStrava
            ? _value.isFromStrava
            : isFromStrava // ignore: cast_nullable_to_non_nullable
                  as bool,
        stravaActivityId: freezed == stravaActivityId
            ? _value.stravaActivityId
            : stravaActivityId // ignore: cast_nullable_to_non_nullable
                  as int?,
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
class _$RideModelImpl implements _RideModel {
  const _$RideModelImpl({
    required this.id,
    @JsonKey(name: 'bike_id') required this.bikeId,
    @JsonKey(name: 'ride_date') required this.rideDate,
    @JsonKey(name: 'distance_km') this.distanceKm = 0,
    @JsonKey(name: 'duration_hours') this.durationHours = 0,
    this.title,
    this.notes,
    @JsonKey(name: 'is_from_strava') this.isFromStrava = false,
    @JsonKey(name: 'strava_activity_id') this.stravaActivityId,
    @JsonKey(name: 'created_at') this.createdAt,
  });

  factory _$RideModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$RideModelImplFromJson(json);

  @override
  final String id;
  @override
  @JsonKey(name: 'bike_id')
  final String bikeId;
  @override
  @JsonKey(name: 'ride_date')
  final DateTime rideDate;
  @override
  @JsonKey(name: 'distance_km')
  final double distanceKm;
  @override
  @JsonKey(name: 'duration_hours')
  final double durationHours;
  @override
  final String? title;
  @override
  final String? notes;
  @override
  @JsonKey(name: 'is_from_strava')
  final bool isFromStrava;
  @override
  @JsonKey(name: 'strava_activity_id')
  final int? stravaActivityId;
  @override
  @JsonKey(name: 'created_at')
  final DateTime? createdAt;

  @override
  String toString() {
    return 'RideModel(id: $id, bikeId: $bikeId, rideDate: $rideDate, distanceKm: $distanceKm, durationHours: $durationHours, title: $title, notes: $notes, isFromStrava: $isFromStrava, stravaActivityId: $stravaActivityId, createdAt: $createdAt)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$RideModelImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.bikeId, bikeId) || other.bikeId == bikeId) &&
            (identical(other.rideDate, rideDate) ||
                other.rideDate == rideDate) &&
            (identical(other.distanceKm, distanceKm) ||
                other.distanceKm == distanceKm) &&
            (identical(other.durationHours, durationHours) ||
                other.durationHours == durationHours) &&
            (identical(other.title, title) || other.title == title) &&
            (identical(other.notes, notes) || other.notes == notes) &&
            (identical(other.isFromStrava, isFromStrava) ||
                other.isFromStrava == isFromStrava) &&
            (identical(other.stravaActivityId, stravaActivityId) ||
                other.stravaActivityId == stravaActivityId) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    id,
    bikeId,
    rideDate,
    distanceKm,
    durationHours,
    title,
    notes,
    isFromStrava,
    stravaActivityId,
    createdAt,
  );

  /// Create a copy of RideModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$RideModelImplCopyWith<_$RideModelImpl> get copyWith =>
      __$$RideModelImplCopyWithImpl<_$RideModelImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$RideModelImplToJson(this);
  }
}

abstract class _RideModel implements RideModel {
  const factory _RideModel({
    required final String id,
    @JsonKey(name: 'bike_id') required final String bikeId,
    @JsonKey(name: 'ride_date') required final DateTime rideDate,
    @JsonKey(name: 'distance_km') final double distanceKm,
    @JsonKey(name: 'duration_hours') final double durationHours,
    final String? title,
    final String? notes,
    @JsonKey(name: 'is_from_strava') final bool isFromStrava,
    @JsonKey(name: 'strava_activity_id') final int? stravaActivityId,
    @JsonKey(name: 'created_at') final DateTime? createdAt,
  }) = _$RideModelImpl;

  factory _RideModel.fromJson(Map<String, dynamic> json) =
      _$RideModelImpl.fromJson;

  @override
  String get id;
  @override
  @JsonKey(name: 'bike_id')
  String get bikeId;
  @override
  @JsonKey(name: 'ride_date')
  DateTime get rideDate;
  @override
  @JsonKey(name: 'distance_km')
  double get distanceKm;
  @override
  @JsonKey(name: 'duration_hours')
  double get durationHours;
  @override
  String? get title;
  @override
  String? get notes;
  @override
  @JsonKey(name: 'is_from_strava')
  bool get isFromStrava;
  @override
  @JsonKey(name: 'strava_activity_id')
  int? get stravaActivityId;
  @override
  @JsonKey(name: 'created_at')
  DateTime? get createdAt;

  /// Create a copy of RideModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$RideModelImplCopyWith<_$RideModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
