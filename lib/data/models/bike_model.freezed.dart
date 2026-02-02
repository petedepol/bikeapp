// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'bike_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

BikeModel _$BikeModelFromJson(Map<String, dynamic> json) {
  return _BikeModel.fromJson(json);
}

/// @nodoc
mixin _$BikeModel {
  String get id => throw _privateConstructorUsedError;
  @JsonKey(name: 'user_id')
  String get userId => throw _privateConstructorUsedError;
  String get name => throw _privateConstructorUsedError;
  @JsonKey(name: 'strava_gear_id')
  String? get stravaGearId => throw _privateConstructorUsedError;
  @JsonKey(name: 'bike_type')
  String get bikeType => throw _privateConstructorUsedError;
  @JsonKey(name: 'total_distance_km')
  double get totalDistanceKm => throw _privateConstructorUsedError;
  @JsonKey(name: 'total_hours')
  double get totalHours => throw _privateConstructorUsedError;
  @JsonKey(name: 'is_primary')
  bool get isPrimary => throw _privateConstructorUsedError;
  @JsonKey(name: 'image_url')
  String? get imageUrl => throw _privateConstructorUsedError;
  @JsonKey(name: 'created_at')
  DateTime? get createdAt => throw _privateConstructorUsedError;
  @JsonKey(name: 'updated_at')
  DateTime? get updatedAt => throw _privateConstructorUsedError;

  /// Serializes this BikeModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of BikeModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $BikeModelCopyWith<BikeModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $BikeModelCopyWith<$Res> {
  factory $BikeModelCopyWith(BikeModel value, $Res Function(BikeModel) then) =
      _$BikeModelCopyWithImpl<$Res, BikeModel>;
  @useResult
  $Res call({
    String id,
    @JsonKey(name: 'user_id') String userId,
    String name,
    @JsonKey(name: 'strava_gear_id') String? stravaGearId,
    @JsonKey(name: 'bike_type') String bikeType,
    @JsonKey(name: 'total_distance_km') double totalDistanceKm,
    @JsonKey(name: 'total_hours') double totalHours,
    @JsonKey(name: 'is_primary') bool isPrimary,
    @JsonKey(name: 'image_url') String? imageUrl,
    @JsonKey(name: 'created_at') DateTime? createdAt,
    @JsonKey(name: 'updated_at') DateTime? updatedAt,
  });
}

/// @nodoc
class _$BikeModelCopyWithImpl<$Res, $Val extends BikeModel>
    implements $BikeModelCopyWith<$Res> {
  _$BikeModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of BikeModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? userId = null,
    Object? name = null,
    Object? stravaGearId = freezed,
    Object? bikeType = null,
    Object? totalDistanceKm = null,
    Object? totalHours = null,
    Object? isPrimary = null,
    Object? imageUrl = freezed,
    Object? createdAt = freezed,
    Object? updatedAt = freezed,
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
            name: null == name
                ? _value.name
                : name // ignore: cast_nullable_to_non_nullable
                      as String,
            stravaGearId: freezed == stravaGearId
                ? _value.stravaGearId
                : stravaGearId // ignore: cast_nullable_to_non_nullable
                      as String?,
            bikeType: null == bikeType
                ? _value.bikeType
                : bikeType // ignore: cast_nullable_to_non_nullable
                      as String,
            totalDistanceKm: null == totalDistanceKm
                ? _value.totalDistanceKm
                : totalDistanceKm // ignore: cast_nullable_to_non_nullable
                      as double,
            totalHours: null == totalHours
                ? _value.totalHours
                : totalHours // ignore: cast_nullable_to_non_nullable
                      as double,
            isPrimary: null == isPrimary
                ? _value.isPrimary
                : isPrimary // ignore: cast_nullable_to_non_nullable
                      as bool,
            imageUrl: freezed == imageUrl
                ? _value.imageUrl
                : imageUrl // ignore: cast_nullable_to_non_nullable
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
abstract class _$$BikeModelImplCopyWith<$Res>
    implements $BikeModelCopyWith<$Res> {
  factory _$$BikeModelImplCopyWith(
    _$BikeModelImpl value,
    $Res Function(_$BikeModelImpl) then,
  ) = __$$BikeModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String id,
    @JsonKey(name: 'user_id') String userId,
    String name,
    @JsonKey(name: 'strava_gear_id') String? stravaGearId,
    @JsonKey(name: 'bike_type') String bikeType,
    @JsonKey(name: 'total_distance_km') double totalDistanceKm,
    @JsonKey(name: 'total_hours') double totalHours,
    @JsonKey(name: 'is_primary') bool isPrimary,
    @JsonKey(name: 'image_url') String? imageUrl,
    @JsonKey(name: 'created_at') DateTime? createdAt,
    @JsonKey(name: 'updated_at') DateTime? updatedAt,
  });
}

/// @nodoc
class __$$BikeModelImplCopyWithImpl<$Res>
    extends _$BikeModelCopyWithImpl<$Res, _$BikeModelImpl>
    implements _$$BikeModelImplCopyWith<$Res> {
  __$$BikeModelImplCopyWithImpl(
    _$BikeModelImpl _value,
    $Res Function(_$BikeModelImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of BikeModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? userId = null,
    Object? name = null,
    Object? stravaGearId = freezed,
    Object? bikeType = null,
    Object? totalDistanceKm = null,
    Object? totalHours = null,
    Object? isPrimary = null,
    Object? imageUrl = freezed,
    Object? createdAt = freezed,
    Object? updatedAt = freezed,
  }) {
    return _then(
      _$BikeModelImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        userId: null == userId
            ? _value.userId
            : userId // ignore: cast_nullable_to_non_nullable
                  as String,
        name: null == name
            ? _value.name
            : name // ignore: cast_nullable_to_non_nullable
                  as String,
        stravaGearId: freezed == stravaGearId
            ? _value.stravaGearId
            : stravaGearId // ignore: cast_nullable_to_non_nullable
                  as String?,
        bikeType: null == bikeType
            ? _value.bikeType
            : bikeType // ignore: cast_nullable_to_non_nullable
                  as String,
        totalDistanceKm: null == totalDistanceKm
            ? _value.totalDistanceKm
            : totalDistanceKm // ignore: cast_nullable_to_non_nullable
                  as double,
        totalHours: null == totalHours
            ? _value.totalHours
            : totalHours // ignore: cast_nullable_to_non_nullable
                  as double,
        isPrimary: null == isPrimary
            ? _value.isPrimary
            : isPrimary // ignore: cast_nullable_to_non_nullable
                  as bool,
        imageUrl: freezed == imageUrl
            ? _value.imageUrl
            : imageUrl // ignore: cast_nullable_to_non_nullable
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
class _$BikeModelImpl implements _BikeModel {
  const _$BikeModelImpl({
    required this.id,
    @JsonKey(name: 'user_id') required this.userId,
    required this.name,
    @JsonKey(name: 'strava_gear_id') this.stravaGearId,
    @JsonKey(name: 'bike_type') this.bikeType = 'mountain',
    @JsonKey(name: 'total_distance_km') this.totalDistanceKm = 0,
    @JsonKey(name: 'total_hours') this.totalHours = 0,
    @JsonKey(name: 'is_primary') this.isPrimary = false,
    @JsonKey(name: 'image_url') this.imageUrl,
    @JsonKey(name: 'created_at') this.createdAt,
    @JsonKey(name: 'updated_at') this.updatedAt,
  });

  factory _$BikeModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$BikeModelImplFromJson(json);

  @override
  final String id;
  @override
  @JsonKey(name: 'user_id')
  final String userId;
  @override
  final String name;
  @override
  @JsonKey(name: 'strava_gear_id')
  final String? stravaGearId;
  @override
  @JsonKey(name: 'bike_type')
  final String bikeType;
  @override
  @JsonKey(name: 'total_distance_km')
  final double totalDistanceKm;
  @override
  @JsonKey(name: 'total_hours')
  final double totalHours;
  @override
  @JsonKey(name: 'is_primary')
  final bool isPrimary;
  @override
  @JsonKey(name: 'image_url')
  final String? imageUrl;
  @override
  @JsonKey(name: 'created_at')
  final DateTime? createdAt;
  @override
  @JsonKey(name: 'updated_at')
  final DateTime? updatedAt;

  @override
  String toString() {
    return 'BikeModel(id: $id, userId: $userId, name: $name, stravaGearId: $stravaGearId, bikeType: $bikeType, totalDistanceKm: $totalDistanceKm, totalHours: $totalHours, isPrimary: $isPrimary, imageUrl: $imageUrl, createdAt: $createdAt, updatedAt: $updatedAt)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$BikeModelImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.userId, userId) || other.userId == userId) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.stravaGearId, stravaGearId) ||
                other.stravaGearId == stravaGearId) &&
            (identical(other.bikeType, bikeType) ||
                other.bikeType == bikeType) &&
            (identical(other.totalDistanceKm, totalDistanceKm) ||
                other.totalDistanceKm == totalDistanceKm) &&
            (identical(other.totalHours, totalHours) ||
                other.totalHours == totalHours) &&
            (identical(other.isPrimary, isPrimary) ||
                other.isPrimary == isPrimary) &&
            (identical(other.imageUrl, imageUrl) ||
                other.imageUrl == imageUrl) &&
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
    userId,
    name,
    stravaGearId,
    bikeType,
    totalDistanceKm,
    totalHours,
    isPrimary,
    imageUrl,
    createdAt,
    updatedAt,
  );

  /// Create a copy of BikeModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$BikeModelImplCopyWith<_$BikeModelImpl> get copyWith =>
      __$$BikeModelImplCopyWithImpl<_$BikeModelImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$BikeModelImplToJson(this);
  }
}

abstract class _BikeModel implements BikeModel {
  const factory _BikeModel({
    required final String id,
    @JsonKey(name: 'user_id') required final String userId,
    required final String name,
    @JsonKey(name: 'strava_gear_id') final String? stravaGearId,
    @JsonKey(name: 'bike_type') final String bikeType,
    @JsonKey(name: 'total_distance_km') final double totalDistanceKm,
    @JsonKey(name: 'total_hours') final double totalHours,
    @JsonKey(name: 'is_primary') final bool isPrimary,
    @JsonKey(name: 'image_url') final String? imageUrl,
    @JsonKey(name: 'created_at') final DateTime? createdAt,
    @JsonKey(name: 'updated_at') final DateTime? updatedAt,
  }) = _$BikeModelImpl;

  factory _BikeModel.fromJson(Map<String, dynamic> json) =
      _$BikeModelImpl.fromJson;

  @override
  String get id;
  @override
  @JsonKey(name: 'user_id')
  String get userId;
  @override
  String get name;
  @override
  @JsonKey(name: 'strava_gear_id')
  String? get stravaGearId;
  @override
  @JsonKey(name: 'bike_type')
  String get bikeType;
  @override
  @JsonKey(name: 'total_distance_km')
  double get totalDistanceKm;
  @override
  @JsonKey(name: 'total_hours')
  double get totalHours;
  @override
  @JsonKey(name: 'is_primary')
  bool get isPrimary;
  @override
  @JsonKey(name: 'image_url')
  String? get imageUrl;
  @override
  @JsonKey(name: 'created_at')
  DateTime? get createdAt;
  @override
  @JsonKey(name: 'updated_at')
  DateTime? get updatedAt;

  /// Create a copy of BikeModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$BikeModelImplCopyWith<_$BikeModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
