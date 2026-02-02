// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'ai_scan_result_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

ScannedComponent _$ScannedComponentFromJson(Map<String, dynamic> json) {
  return _ScannedComponent.fromJson(json);
}

/// @nodoc
mixin _$ScannedComponent {
  /// The raw type string from AI
  String get rawType => throw _privateConstructorUsedError;

  /// Mapped ComponentType (null if unmapped)
  ComponentType? get componentType => throw _privateConstructorUsedError;

  /// Brand name (if identified)
  String? get brand => throw _privateConstructorUsedError;

  /// Model name (if identified)
  String? get model => throw _privateConstructorUsedError;

  /// Confidence level
  ScanConfidence get confidence => throw _privateConstructorUsedError;

  /// Whether user has edited this component
  bool get isEdited => throw _privateConstructorUsedError;

  /// Whether to include this component when saving
  bool get isSelected => throw _privateConstructorUsedError;

  /// Service interval in kilometers (from AI suggestion)
  int? get serviceIntervalKm => throw _privateConstructorUsedError;

  /// Service interval in hours (from AI suggestion)
  int? get serviceIntervalHours => throw _privateConstructorUsedError;

  /// Source of the interval suggestion ('manufacturer' or 'industry standard')
  String? get intervalSource => throw _privateConstructorUsedError;

  /// Serializes this ScannedComponent to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of ScannedComponent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $ScannedComponentCopyWith<ScannedComponent> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ScannedComponentCopyWith<$Res> {
  factory $ScannedComponentCopyWith(
    ScannedComponent value,
    $Res Function(ScannedComponent) then,
  ) = _$ScannedComponentCopyWithImpl<$Res, ScannedComponent>;
  @useResult
  $Res call({
    String rawType,
    ComponentType? componentType,
    String? brand,
    String? model,
    ScanConfidence confidence,
    bool isEdited,
    bool isSelected,
    int? serviceIntervalKm,
    int? serviceIntervalHours,
    String? intervalSource,
  });
}

/// @nodoc
class _$ScannedComponentCopyWithImpl<$Res, $Val extends ScannedComponent>
    implements $ScannedComponentCopyWith<$Res> {
  _$ScannedComponentCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of ScannedComponent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? rawType = null,
    Object? componentType = freezed,
    Object? brand = freezed,
    Object? model = freezed,
    Object? confidence = null,
    Object? isEdited = null,
    Object? isSelected = null,
    Object? serviceIntervalKm = freezed,
    Object? serviceIntervalHours = freezed,
    Object? intervalSource = freezed,
  }) {
    return _then(
      _value.copyWith(
            rawType: null == rawType
                ? _value.rawType
                : rawType // ignore: cast_nullable_to_non_nullable
                      as String,
            componentType: freezed == componentType
                ? _value.componentType
                : componentType // ignore: cast_nullable_to_non_nullable
                      as ComponentType?,
            brand: freezed == brand
                ? _value.brand
                : brand // ignore: cast_nullable_to_non_nullable
                      as String?,
            model: freezed == model
                ? _value.model
                : model // ignore: cast_nullable_to_non_nullable
                      as String?,
            confidence: null == confidence
                ? _value.confidence
                : confidence // ignore: cast_nullable_to_non_nullable
                      as ScanConfidence,
            isEdited: null == isEdited
                ? _value.isEdited
                : isEdited // ignore: cast_nullable_to_non_nullable
                      as bool,
            isSelected: null == isSelected
                ? _value.isSelected
                : isSelected // ignore: cast_nullable_to_non_nullable
                      as bool,
            serviceIntervalKm: freezed == serviceIntervalKm
                ? _value.serviceIntervalKm
                : serviceIntervalKm // ignore: cast_nullable_to_non_nullable
                      as int?,
            serviceIntervalHours: freezed == serviceIntervalHours
                ? _value.serviceIntervalHours
                : serviceIntervalHours // ignore: cast_nullable_to_non_nullable
                      as int?,
            intervalSource: freezed == intervalSource
                ? _value.intervalSource
                : intervalSource // ignore: cast_nullable_to_non_nullable
                      as String?,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$ScannedComponentImplCopyWith<$Res>
    implements $ScannedComponentCopyWith<$Res> {
  factory _$$ScannedComponentImplCopyWith(
    _$ScannedComponentImpl value,
    $Res Function(_$ScannedComponentImpl) then,
  ) = __$$ScannedComponentImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String rawType,
    ComponentType? componentType,
    String? brand,
    String? model,
    ScanConfidence confidence,
    bool isEdited,
    bool isSelected,
    int? serviceIntervalKm,
    int? serviceIntervalHours,
    String? intervalSource,
  });
}

/// @nodoc
class __$$ScannedComponentImplCopyWithImpl<$Res>
    extends _$ScannedComponentCopyWithImpl<$Res, _$ScannedComponentImpl>
    implements _$$ScannedComponentImplCopyWith<$Res> {
  __$$ScannedComponentImplCopyWithImpl(
    _$ScannedComponentImpl _value,
    $Res Function(_$ScannedComponentImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of ScannedComponent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? rawType = null,
    Object? componentType = freezed,
    Object? brand = freezed,
    Object? model = freezed,
    Object? confidence = null,
    Object? isEdited = null,
    Object? isSelected = null,
    Object? serviceIntervalKm = freezed,
    Object? serviceIntervalHours = freezed,
    Object? intervalSource = freezed,
  }) {
    return _then(
      _$ScannedComponentImpl(
        rawType: null == rawType
            ? _value.rawType
            : rawType // ignore: cast_nullable_to_non_nullable
                  as String,
        componentType: freezed == componentType
            ? _value.componentType
            : componentType // ignore: cast_nullable_to_non_nullable
                  as ComponentType?,
        brand: freezed == brand
            ? _value.brand
            : brand // ignore: cast_nullable_to_non_nullable
                  as String?,
        model: freezed == model
            ? _value.model
            : model // ignore: cast_nullable_to_non_nullable
                  as String?,
        confidence: null == confidence
            ? _value.confidence
            : confidence // ignore: cast_nullable_to_non_nullable
                  as ScanConfidence,
        isEdited: null == isEdited
            ? _value.isEdited
            : isEdited // ignore: cast_nullable_to_non_nullable
                  as bool,
        isSelected: null == isSelected
            ? _value.isSelected
            : isSelected // ignore: cast_nullable_to_non_nullable
                  as bool,
        serviceIntervalKm: freezed == serviceIntervalKm
            ? _value.serviceIntervalKm
            : serviceIntervalKm // ignore: cast_nullable_to_non_nullable
                  as int?,
        serviceIntervalHours: freezed == serviceIntervalHours
            ? _value.serviceIntervalHours
            : serviceIntervalHours // ignore: cast_nullable_to_non_nullable
                  as int?,
        intervalSource: freezed == intervalSource
            ? _value.intervalSource
            : intervalSource // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$ScannedComponentImpl extends _ScannedComponent {
  const _$ScannedComponentImpl({
    required this.rawType,
    this.componentType,
    this.brand,
    this.model,
    this.confidence = ScanConfidence.low,
    this.isEdited = false,
    this.isSelected = true,
    this.serviceIntervalKm,
    this.serviceIntervalHours,
    this.intervalSource,
  }) : super._();

  factory _$ScannedComponentImpl.fromJson(Map<String, dynamic> json) =>
      _$$ScannedComponentImplFromJson(json);

  /// The raw type string from AI
  @override
  final String rawType;

  /// Mapped ComponentType (null if unmapped)
  @override
  final ComponentType? componentType;

  /// Brand name (if identified)
  @override
  final String? brand;

  /// Model name (if identified)
  @override
  final String? model;

  /// Confidence level
  @override
  @JsonKey()
  final ScanConfidence confidence;

  /// Whether user has edited this component
  @override
  @JsonKey()
  final bool isEdited;

  /// Whether to include this component when saving
  @override
  @JsonKey()
  final bool isSelected;

  /// Service interval in kilometers (from AI suggestion)
  @override
  final int? serviceIntervalKm;

  /// Service interval in hours (from AI suggestion)
  @override
  final int? serviceIntervalHours;

  /// Source of the interval suggestion ('manufacturer' or 'industry standard')
  @override
  final String? intervalSource;

  @override
  String toString() {
    return 'ScannedComponent(rawType: $rawType, componentType: $componentType, brand: $brand, model: $model, confidence: $confidence, isEdited: $isEdited, isSelected: $isSelected, serviceIntervalKm: $serviceIntervalKm, serviceIntervalHours: $serviceIntervalHours, intervalSource: $intervalSource)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ScannedComponentImpl &&
            (identical(other.rawType, rawType) || other.rawType == rawType) &&
            (identical(other.componentType, componentType) ||
                other.componentType == componentType) &&
            (identical(other.brand, brand) || other.brand == brand) &&
            (identical(other.model, model) || other.model == model) &&
            (identical(other.confidence, confidence) ||
                other.confidence == confidence) &&
            (identical(other.isEdited, isEdited) ||
                other.isEdited == isEdited) &&
            (identical(other.isSelected, isSelected) ||
                other.isSelected == isSelected) &&
            (identical(other.serviceIntervalKm, serviceIntervalKm) ||
                other.serviceIntervalKm == serviceIntervalKm) &&
            (identical(other.serviceIntervalHours, serviceIntervalHours) ||
                other.serviceIntervalHours == serviceIntervalHours) &&
            (identical(other.intervalSource, intervalSource) ||
                other.intervalSource == intervalSource));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    rawType,
    componentType,
    brand,
    model,
    confidence,
    isEdited,
    isSelected,
    serviceIntervalKm,
    serviceIntervalHours,
    intervalSource,
  );

  /// Create a copy of ScannedComponent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ScannedComponentImplCopyWith<_$ScannedComponentImpl> get copyWith =>
      __$$ScannedComponentImplCopyWithImpl<_$ScannedComponentImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$ScannedComponentImplToJson(this);
  }
}

abstract class _ScannedComponent extends ScannedComponent {
  const factory _ScannedComponent({
    required final String rawType,
    final ComponentType? componentType,
    final String? brand,
    final String? model,
    final ScanConfidence confidence,
    final bool isEdited,
    final bool isSelected,
    final int? serviceIntervalKm,
    final int? serviceIntervalHours,
    final String? intervalSource,
  }) = _$ScannedComponentImpl;
  const _ScannedComponent._() : super._();

  factory _ScannedComponent.fromJson(Map<String, dynamic> json) =
      _$ScannedComponentImpl.fromJson;

  /// The raw type string from AI
  @override
  String get rawType;

  /// Mapped ComponentType (null if unmapped)
  @override
  ComponentType? get componentType;

  /// Brand name (if identified)
  @override
  String? get brand;

  /// Model name (if identified)
  @override
  String? get model;

  /// Confidence level
  @override
  ScanConfidence get confidence;

  /// Whether user has edited this component
  @override
  bool get isEdited;

  /// Whether to include this component when saving
  @override
  bool get isSelected;

  /// Service interval in kilometers (from AI suggestion)
  @override
  int? get serviceIntervalKm;

  /// Service interval in hours (from AI suggestion)
  @override
  int? get serviceIntervalHours;

  /// Source of the interval suggestion ('manufacturer' or 'industry standard')
  @override
  String? get intervalSource;

  /// Create a copy of ScannedComponent
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ScannedComponentImplCopyWith<_$ScannedComponentImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

BikeScanResult _$BikeScanResultFromJson(Map<String, dynamic> json) {
  return _BikeScanResult.fromJson(json);
}

/// @nodoc
mixin _$BikeScanResult {
  /// List of identified components
  List<ScannedComponent> get components => throw _privateConstructorUsedError;

  /// Error message if scan failed
  String? get error => throw _privateConstructorUsedError;

  /// Whether scan is complete
  bool get isComplete => throw _privateConstructorUsedError;

  /// Serializes this BikeScanResult to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of BikeScanResult
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $BikeScanResultCopyWith<BikeScanResult> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $BikeScanResultCopyWith<$Res> {
  factory $BikeScanResultCopyWith(
    BikeScanResult value,
    $Res Function(BikeScanResult) then,
  ) = _$BikeScanResultCopyWithImpl<$Res, BikeScanResult>;
  @useResult
  $Res call({
    List<ScannedComponent> components,
    String? error,
    bool isComplete,
  });
}

/// @nodoc
class _$BikeScanResultCopyWithImpl<$Res, $Val extends BikeScanResult>
    implements $BikeScanResultCopyWith<$Res> {
  _$BikeScanResultCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of BikeScanResult
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? components = null,
    Object? error = freezed,
    Object? isComplete = null,
  }) {
    return _then(
      _value.copyWith(
            components: null == components
                ? _value.components
                : components // ignore: cast_nullable_to_non_nullable
                      as List<ScannedComponent>,
            error: freezed == error
                ? _value.error
                : error // ignore: cast_nullable_to_non_nullable
                      as String?,
            isComplete: null == isComplete
                ? _value.isComplete
                : isComplete // ignore: cast_nullable_to_non_nullable
                      as bool,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$BikeScanResultImplCopyWith<$Res>
    implements $BikeScanResultCopyWith<$Res> {
  factory _$$BikeScanResultImplCopyWith(
    _$BikeScanResultImpl value,
    $Res Function(_$BikeScanResultImpl) then,
  ) = __$$BikeScanResultImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    List<ScannedComponent> components,
    String? error,
    bool isComplete,
  });
}

/// @nodoc
class __$$BikeScanResultImplCopyWithImpl<$Res>
    extends _$BikeScanResultCopyWithImpl<$Res, _$BikeScanResultImpl>
    implements _$$BikeScanResultImplCopyWith<$Res> {
  __$$BikeScanResultImplCopyWithImpl(
    _$BikeScanResultImpl _value,
    $Res Function(_$BikeScanResultImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of BikeScanResult
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? components = null,
    Object? error = freezed,
    Object? isComplete = null,
  }) {
    return _then(
      _$BikeScanResultImpl(
        components: null == components
            ? _value._components
            : components // ignore: cast_nullable_to_non_nullable
                  as List<ScannedComponent>,
        error: freezed == error
            ? _value.error
            : error // ignore: cast_nullable_to_non_nullable
                  as String?,
        isComplete: null == isComplete
            ? _value.isComplete
            : isComplete // ignore: cast_nullable_to_non_nullable
                  as bool,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$BikeScanResultImpl extends _BikeScanResult {
  const _$BikeScanResultImpl({
    final List<ScannedComponent> components = const [],
    this.error,
    this.isComplete = false,
  }) : _components = components,
       super._();

  factory _$BikeScanResultImpl.fromJson(Map<String, dynamic> json) =>
      _$$BikeScanResultImplFromJson(json);

  /// List of identified components
  final List<ScannedComponent> _components;

  /// List of identified components
  @override
  @JsonKey()
  List<ScannedComponent> get components {
    if (_components is EqualUnmodifiableListView) return _components;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_components);
  }

  /// Error message if scan failed
  @override
  final String? error;

  /// Whether scan is complete
  @override
  @JsonKey()
  final bool isComplete;

  @override
  String toString() {
    return 'BikeScanResult(components: $components, error: $error, isComplete: $isComplete)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$BikeScanResultImpl &&
            const DeepCollectionEquality().equals(
              other._components,
              _components,
            ) &&
            (identical(other.error, error) || other.error == error) &&
            (identical(other.isComplete, isComplete) ||
                other.isComplete == isComplete));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    const DeepCollectionEquality().hash(_components),
    error,
    isComplete,
  );

  /// Create a copy of BikeScanResult
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$BikeScanResultImplCopyWith<_$BikeScanResultImpl> get copyWith =>
      __$$BikeScanResultImplCopyWithImpl<_$BikeScanResultImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$BikeScanResultImplToJson(this);
  }
}

abstract class _BikeScanResult extends BikeScanResult {
  const factory _BikeScanResult({
    final List<ScannedComponent> components,
    final String? error,
    final bool isComplete,
  }) = _$BikeScanResultImpl;
  const _BikeScanResult._() : super._();

  factory _BikeScanResult.fromJson(Map<String, dynamic> json) =
      _$BikeScanResultImpl.fromJson;

  /// List of identified components
  @override
  List<ScannedComponent> get components;

  /// Error message if scan failed
  @override
  String? get error;

  /// Whether scan is complete
  @override
  bool get isComplete;

  /// Create a copy of BikeScanResult
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$BikeScanResultImplCopyWith<_$BikeScanResultImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
