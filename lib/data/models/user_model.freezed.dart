// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'user_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

UserModel _$UserModelFromJson(Map<String, dynamic> json) {
  return _UserModel.fromJson(json);
}

/// @nodoc
mixin _$UserModel {
  String get id => throw _privateConstructorUsedError;
  String? get email => throw _privateConstructorUsedError;
  @JsonKey(name: 'display_name')
  String? get displayName => throw _privateConstructorUsedError;
  @JsonKey(name: 'strava_athlete_id')
  int? get stravaAthleteId => throw _privateConstructorUsedError;
  @JsonKey(name: 'strava_access_token')
  String? get stravaAccessToken => throw _privateConstructorUsedError;
  @JsonKey(name: 'strava_refresh_token')
  String? get stravaRefreshToken => throw _privateConstructorUsedError;
  @JsonKey(name: 'strava_token_expires_at')
  DateTime? get stravaTokenExpiresAt => throw _privateConstructorUsedError;
  @JsonKey(name: 'notification_enabled')
  bool get notificationEnabled => throw _privateConstructorUsedError;
  @JsonKey(name: 'notification_days_before')
  int get notificationDaysBefore => throw _privateConstructorUsedError;
  @JsonKey(name: 'distance_unit')
  String get distanceUnit => throw _privateConstructorUsedError;
  @JsonKey(name: 'created_at')
  DateTime? get createdAt => throw _privateConstructorUsedError;
  @JsonKey(name: 'updated_at')
  DateTime? get updatedAt => throw _privateConstructorUsedError;

  /// Serializes this UserModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of UserModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $UserModelCopyWith<UserModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $UserModelCopyWith<$Res> {
  factory $UserModelCopyWith(UserModel value, $Res Function(UserModel) then) =
      _$UserModelCopyWithImpl<$Res, UserModel>;
  @useResult
  $Res call({
    String id,
    String? email,
    @JsonKey(name: 'display_name') String? displayName,
    @JsonKey(name: 'strava_athlete_id') int? stravaAthleteId,
    @JsonKey(name: 'strava_access_token') String? stravaAccessToken,
    @JsonKey(name: 'strava_refresh_token') String? stravaRefreshToken,
    @JsonKey(name: 'strava_token_expires_at') DateTime? stravaTokenExpiresAt,
    @JsonKey(name: 'notification_enabled') bool notificationEnabled,
    @JsonKey(name: 'notification_days_before') int notificationDaysBefore,
    @JsonKey(name: 'distance_unit') String distanceUnit,
    @JsonKey(name: 'created_at') DateTime? createdAt,
    @JsonKey(name: 'updated_at') DateTime? updatedAt,
  });
}

/// @nodoc
class _$UserModelCopyWithImpl<$Res, $Val extends UserModel>
    implements $UserModelCopyWith<$Res> {
  _$UserModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of UserModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? email = freezed,
    Object? displayName = freezed,
    Object? stravaAthleteId = freezed,
    Object? stravaAccessToken = freezed,
    Object? stravaRefreshToken = freezed,
    Object? stravaTokenExpiresAt = freezed,
    Object? notificationEnabled = null,
    Object? notificationDaysBefore = null,
    Object? distanceUnit = null,
    Object? createdAt = freezed,
    Object? updatedAt = freezed,
  }) {
    return _then(
      _value.copyWith(
            id: null == id
                ? _value.id
                : id // ignore: cast_nullable_to_non_nullable
                      as String,
            email: freezed == email
                ? _value.email
                : email // ignore: cast_nullable_to_non_nullable
                      as String?,
            displayName: freezed == displayName
                ? _value.displayName
                : displayName // ignore: cast_nullable_to_non_nullable
                      as String?,
            stravaAthleteId: freezed == stravaAthleteId
                ? _value.stravaAthleteId
                : stravaAthleteId // ignore: cast_nullable_to_non_nullable
                      as int?,
            stravaAccessToken: freezed == stravaAccessToken
                ? _value.stravaAccessToken
                : stravaAccessToken // ignore: cast_nullable_to_non_nullable
                      as String?,
            stravaRefreshToken: freezed == stravaRefreshToken
                ? _value.stravaRefreshToken
                : stravaRefreshToken // ignore: cast_nullable_to_non_nullable
                      as String?,
            stravaTokenExpiresAt: freezed == stravaTokenExpiresAt
                ? _value.stravaTokenExpiresAt
                : stravaTokenExpiresAt // ignore: cast_nullable_to_non_nullable
                      as DateTime?,
            notificationEnabled: null == notificationEnabled
                ? _value.notificationEnabled
                : notificationEnabled // ignore: cast_nullable_to_non_nullable
                      as bool,
            notificationDaysBefore: null == notificationDaysBefore
                ? _value.notificationDaysBefore
                : notificationDaysBefore // ignore: cast_nullable_to_non_nullable
                      as int,
            distanceUnit: null == distanceUnit
                ? _value.distanceUnit
                : distanceUnit // ignore: cast_nullable_to_non_nullable
                      as String,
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
abstract class _$$UserModelImplCopyWith<$Res>
    implements $UserModelCopyWith<$Res> {
  factory _$$UserModelImplCopyWith(
    _$UserModelImpl value,
    $Res Function(_$UserModelImpl) then,
  ) = __$$UserModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String id,
    String? email,
    @JsonKey(name: 'display_name') String? displayName,
    @JsonKey(name: 'strava_athlete_id') int? stravaAthleteId,
    @JsonKey(name: 'strava_access_token') String? stravaAccessToken,
    @JsonKey(name: 'strava_refresh_token') String? stravaRefreshToken,
    @JsonKey(name: 'strava_token_expires_at') DateTime? stravaTokenExpiresAt,
    @JsonKey(name: 'notification_enabled') bool notificationEnabled,
    @JsonKey(name: 'notification_days_before') int notificationDaysBefore,
    @JsonKey(name: 'distance_unit') String distanceUnit,
    @JsonKey(name: 'created_at') DateTime? createdAt,
    @JsonKey(name: 'updated_at') DateTime? updatedAt,
  });
}

/// @nodoc
class __$$UserModelImplCopyWithImpl<$Res>
    extends _$UserModelCopyWithImpl<$Res, _$UserModelImpl>
    implements _$$UserModelImplCopyWith<$Res> {
  __$$UserModelImplCopyWithImpl(
    _$UserModelImpl _value,
    $Res Function(_$UserModelImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of UserModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? email = freezed,
    Object? displayName = freezed,
    Object? stravaAthleteId = freezed,
    Object? stravaAccessToken = freezed,
    Object? stravaRefreshToken = freezed,
    Object? stravaTokenExpiresAt = freezed,
    Object? notificationEnabled = null,
    Object? notificationDaysBefore = null,
    Object? distanceUnit = null,
    Object? createdAt = freezed,
    Object? updatedAt = freezed,
  }) {
    return _then(
      _$UserModelImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        email: freezed == email
            ? _value.email
            : email // ignore: cast_nullable_to_non_nullable
                  as String?,
        displayName: freezed == displayName
            ? _value.displayName
            : displayName // ignore: cast_nullable_to_non_nullable
                  as String?,
        stravaAthleteId: freezed == stravaAthleteId
            ? _value.stravaAthleteId
            : stravaAthleteId // ignore: cast_nullable_to_non_nullable
                  as int?,
        stravaAccessToken: freezed == stravaAccessToken
            ? _value.stravaAccessToken
            : stravaAccessToken // ignore: cast_nullable_to_non_nullable
                  as String?,
        stravaRefreshToken: freezed == stravaRefreshToken
            ? _value.stravaRefreshToken
            : stravaRefreshToken // ignore: cast_nullable_to_non_nullable
                  as String?,
        stravaTokenExpiresAt: freezed == stravaTokenExpiresAt
            ? _value.stravaTokenExpiresAt
            : stravaTokenExpiresAt // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
        notificationEnabled: null == notificationEnabled
            ? _value.notificationEnabled
            : notificationEnabled // ignore: cast_nullable_to_non_nullable
                  as bool,
        notificationDaysBefore: null == notificationDaysBefore
            ? _value.notificationDaysBefore
            : notificationDaysBefore // ignore: cast_nullable_to_non_nullable
                  as int,
        distanceUnit: null == distanceUnit
            ? _value.distanceUnit
            : distanceUnit // ignore: cast_nullable_to_non_nullable
                  as String,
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
class _$UserModelImpl implements _UserModel {
  const _$UserModelImpl({
    required this.id,
    this.email,
    @JsonKey(name: 'display_name') this.displayName,
    @JsonKey(name: 'strava_athlete_id') this.stravaAthleteId,
    @JsonKey(name: 'strava_access_token') this.stravaAccessToken,
    @JsonKey(name: 'strava_refresh_token') this.stravaRefreshToken,
    @JsonKey(name: 'strava_token_expires_at') this.stravaTokenExpiresAt,
    @JsonKey(name: 'notification_enabled') this.notificationEnabled = true,
    @JsonKey(name: 'notification_days_before') this.notificationDaysBefore = 7,
    @JsonKey(name: 'distance_unit') this.distanceUnit = 'km',
    @JsonKey(name: 'created_at') this.createdAt,
    @JsonKey(name: 'updated_at') this.updatedAt,
  });

  factory _$UserModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$UserModelImplFromJson(json);

  @override
  final String id;
  @override
  final String? email;
  @override
  @JsonKey(name: 'display_name')
  final String? displayName;
  @override
  @JsonKey(name: 'strava_athlete_id')
  final int? stravaAthleteId;
  @override
  @JsonKey(name: 'strava_access_token')
  final String? stravaAccessToken;
  @override
  @JsonKey(name: 'strava_refresh_token')
  final String? stravaRefreshToken;
  @override
  @JsonKey(name: 'strava_token_expires_at')
  final DateTime? stravaTokenExpiresAt;
  @override
  @JsonKey(name: 'notification_enabled')
  final bool notificationEnabled;
  @override
  @JsonKey(name: 'notification_days_before')
  final int notificationDaysBefore;
  @override
  @JsonKey(name: 'distance_unit')
  final String distanceUnit;
  @override
  @JsonKey(name: 'created_at')
  final DateTime? createdAt;
  @override
  @JsonKey(name: 'updated_at')
  final DateTime? updatedAt;

  @override
  String toString() {
    return 'UserModel(id: $id, email: $email, displayName: $displayName, stravaAthleteId: $stravaAthleteId, stravaAccessToken: $stravaAccessToken, stravaRefreshToken: $stravaRefreshToken, stravaTokenExpiresAt: $stravaTokenExpiresAt, notificationEnabled: $notificationEnabled, notificationDaysBefore: $notificationDaysBefore, distanceUnit: $distanceUnit, createdAt: $createdAt, updatedAt: $updatedAt)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$UserModelImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.email, email) || other.email == email) &&
            (identical(other.displayName, displayName) ||
                other.displayName == displayName) &&
            (identical(other.stravaAthleteId, stravaAthleteId) ||
                other.stravaAthleteId == stravaAthleteId) &&
            (identical(other.stravaAccessToken, stravaAccessToken) ||
                other.stravaAccessToken == stravaAccessToken) &&
            (identical(other.stravaRefreshToken, stravaRefreshToken) ||
                other.stravaRefreshToken == stravaRefreshToken) &&
            (identical(other.stravaTokenExpiresAt, stravaTokenExpiresAt) ||
                other.stravaTokenExpiresAt == stravaTokenExpiresAt) &&
            (identical(other.notificationEnabled, notificationEnabled) ||
                other.notificationEnabled == notificationEnabled) &&
            (identical(other.notificationDaysBefore, notificationDaysBefore) ||
                other.notificationDaysBefore == notificationDaysBefore) &&
            (identical(other.distanceUnit, distanceUnit) ||
                other.distanceUnit == distanceUnit) &&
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
    email,
    displayName,
    stravaAthleteId,
    stravaAccessToken,
    stravaRefreshToken,
    stravaTokenExpiresAt,
    notificationEnabled,
    notificationDaysBefore,
    distanceUnit,
    createdAt,
    updatedAt,
  );

  /// Create a copy of UserModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$UserModelImplCopyWith<_$UserModelImpl> get copyWith =>
      __$$UserModelImplCopyWithImpl<_$UserModelImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$UserModelImplToJson(this);
  }
}

abstract class _UserModel implements UserModel {
  const factory _UserModel({
    required final String id,
    final String? email,
    @JsonKey(name: 'display_name') final String? displayName,
    @JsonKey(name: 'strava_athlete_id') final int? stravaAthleteId,
    @JsonKey(name: 'strava_access_token') final String? stravaAccessToken,
    @JsonKey(name: 'strava_refresh_token') final String? stravaRefreshToken,
    @JsonKey(name: 'strava_token_expires_at')
    final DateTime? stravaTokenExpiresAt,
    @JsonKey(name: 'notification_enabled') final bool notificationEnabled,
    @JsonKey(name: 'notification_days_before') final int notificationDaysBefore,
    @JsonKey(name: 'distance_unit') final String distanceUnit,
    @JsonKey(name: 'created_at') final DateTime? createdAt,
    @JsonKey(name: 'updated_at') final DateTime? updatedAt,
  }) = _$UserModelImpl;

  factory _UserModel.fromJson(Map<String, dynamic> json) =
      _$UserModelImpl.fromJson;

  @override
  String get id;
  @override
  String? get email;
  @override
  @JsonKey(name: 'display_name')
  String? get displayName;
  @override
  @JsonKey(name: 'strava_athlete_id')
  int? get stravaAthleteId;
  @override
  @JsonKey(name: 'strava_access_token')
  String? get stravaAccessToken;
  @override
  @JsonKey(name: 'strava_refresh_token')
  String? get stravaRefreshToken;
  @override
  @JsonKey(name: 'strava_token_expires_at')
  DateTime? get stravaTokenExpiresAt;
  @override
  @JsonKey(name: 'notification_enabled')
  bool get notificationEnabled;
  @override
  @JsonKey(name: 'notification_days_before')
  int get notificationDaysBefore;
  @override
  @JsonKey(name: 'distance_unit')
  String get distanceUnit;
  @override
  @JsonKey(name: 'created_at')
  DateTime? get createdAt;
  @override
  @JsonKey(name: 'updated_at')
  DateTime? get updatedAt;

  /// Create a copy of UserModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$UserModelImplCopyWith<_$UserModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
