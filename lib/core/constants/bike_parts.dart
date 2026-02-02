import 'component_type.dart';

/// Parts that AI can detect from photos
enum BikePart {
  // SUSPENSION
  fork('fork', 'Fork', 'suspension'),
  rearShock('rear_shock', 'Rear Shock', 'suspension'),
  dropperPost('dropper_post', 'Dropper Post', 'suspension'),

  // DRIVETRAIN
  chain('chain', 'Chain', 'drivetrain'),
  cassette('cassette', 'Cassette', 'drivetrain'),
  rearDerailleur('rear_derailleur', 'Rear Derailleur', 'drivetrain'),
  frontDerailleur('front_derailleur', 'Front Derailleur', 'drivetrain'),
  crankset('crankset', 'Crankset', 'drivetrain'),

  // BRAKES
  brakePadsFront('brake_pads_front', 'Brake Pads (Front)', 'brakes'),
  brakePadsRear('brake_pads_rear', 'Brake Pads (Rear)', 'brakes'),
  brakeRotorsFront('brake_rotors_front', 'Brake Rotors (Front)', 'brakes'),
  brakeRotorsRear('brake_rotors_rear', 'Brake Rotors (Rear)', 'brakes'),
  brakeFluid('brake_fluid', 'Brake Fluid', 'brakes'),

  // WHEELS
  tyreFront('tyre_front', 'Tyre (Front)', 'wheels'),
  tyreRear('tyre_rear', 'Tyre (Rear)', 'wheels'),
  sealantFront('sealant_front', 'Sealant (Front)', 'wheels'),
  sealantRear('sealant_rear', 'Sealant (Rear)', 'wheels'),
  hubBearingsFront('hub_bearings_front', 'Hub Bearings (Front)', 'wheels'),
  hubBearingsRear('hub_bearings_rear', 'Hub Bearings (Rear)', 'wheels'),
  freehub('freehub', 'Freehub', 'wheels'),

  // BEARINGS
  bottomBracket('bottom_bracket', 'Bottom Bracket', 'bearings'),
  headset('headset', 'Headset', 'bearings'),
  pivotBearings('pivot_bearings', 'Pivot Bearings', 'bearings'),

  // CONTROLS
  grips('grips', 'Grips', 'controls'),
  barTape('bar_tape', 'Bar Tape', 'controls'),
  cablesHousing('cables_housing', 'Cables/Housing', 'controls'),
  pedals('pedals', 'Pedals', 'controls'),

  // GENERAL
  fullBikeService('full_bike_service', 'Full Bike Service', 'general'),
  safetyCheck('safety_check', 'Safety Check', 'general');

  const BikePart(this.value, this.displayName, this.category);
  final String value;
  final String displayName;
  final String category;

  static BikePart? fromString(String value) {
    final normalized = value.toLowerCase().trim().replaceAll(' ', '_').replaceAll('-', '_');
    for (final part in BikePart.values) {
      if (part.value == normalized) return part;
    }
    return null;
  }

  /// Get all parts in a category
  static List<BikePart> byCategory(String category) {
    return values.where((p) => p.category == category).toList();
  }
}

/// Service type configuration for a part
class ServiceTypeConfig {
  final ComponentType componentType;
  final bool enabledByDefault;

  const ServiceTypeConfig({
    required this.componentType,
    this.enabledByDefault = true,
  });

  String get displayName => componentType.displayName;
  bool get isDisplayOnly => componentType.isDisplayOnly;
}

/// Mapping from bike parts to their service types
class BikePartsConfig {
  BikePartsConfig._();

  /// Get service types for a bike part
  static List<ServiceTypeConfig> getServiceTypes(BikePart part) {
    return _partToServiceTypes[part] ?? [];
  }

  /// Check if a part is display only (no tracking)
  static bool isDisplayOnly(BikePart part) {
    final types = _partToServiceTypes[part];
    if (types == null || types.isEmpty) return true;
    return types.every((t) => t.isDisplayOnly);
  }

  /// All bike parts in display order (by category)
  static List<BikePart> get allPartsOrdered {
    final result = <BikePart>[];
    for (final category in ComponentCategory.orderedCategories) {
      result.addAll(BikePart.byCategory(category));
    }
    return result;
  }

  /// Part to service types mapping
  static const Map<BikePart, List<ServiceTypeConfig>> _partToServiceTypes = {
    // SUSPENSION
    BikePart.fork: [
      ServiceTypeConfig(componentType: ComponentType.forkLowers),
      ServiceTypeConfig(componentType: ComponentType.forkFull),
    ],
    BikePart.rearShock: [
      ServiceTypeConfig(componentType: ComponentType.shockAirCan),
      ServiceTypeConfig(componentType: ComponentType.shockFull),
      ServiceTypeConfig(componentType: ComponentType.shockBushes, enabledByDefault: false),
    ],
    BikePart.dropperPost: [
      ServiceTypeConfig(componentType: ComponentType.dropperService),
    ],

    // DRIVETRAIN
    BikePart.chain: [
      ServiceTypeConfig(componentType: ComponentType.chain),
    ],
    BikePart.cassette: [
      ServiceTypeConfig(componentType: ComponentType.cassette),
    ],
    BikePart.rearDerailleur: [
      ServiceTypeConfig(componentType: ComponentType.rearDerailleurJockeyWheels),
    ],
    BikePart.frontDerailleur: [
      ServiceTypeConfig(componentType: ComponentType.frontDerailleur), // display only
    ],
    BikePart.crankset: [
      ServiceTypeConfig(componentType: ComponentType.crankset), // display only
      ServiceTypeConfig(componentType: ComponentType.chainring),
    ],

    // BRAKES
    BikePart.brakePadsFront: [
      ServiceTypeConfig(componentType: ComponentType.brakePadsFront),
    ],
    BikePart.brakePadsRear: [
      ServiceTypeConfig(componentType: ComponentType.brakePadsRear),
    ],
    BikePart.brakeRotorsFront: [
      ServiceTypeConfig(componentType: ComponentType.brakeRotorsFront),
    ],
    BikePart.brakeRotorsRear: [
      ServiceTypeConfig(componentType: ComponentType.brakeRotorsRear),
    ],
    BikePart.brakeFluid: [
      ServiceTypeConfig(componentType: ComponentType.brakeFluid),
    ],

    // WHEELS
    BikePart.tyreFront: [
      ServiceTypeConfig(componentType: ComponentType.tyreFront),
    ],
    BikePart.tyreRear: [
      ServiceTypeConfig(componentType: ComponentType.tyreRear),
    ],
    BikePart.sealantFront: [
      ServiceTypeConfig(componentType: ComponentType.sealantFront),
    ],
    BikePart.sealantRear: [
      ServiceTypeConfig(componentType: ComponentType.sealantRear),
    ],
    BikePart.hubBearingsFront: [
      ServiceTypeConfig(componentType: ComponentType.hubBearingsFront),
    ],
    BikePart.hubBearingsRear: [
      ServiceTypeConfig(componentType: ComponentType.hubBearingsRear),
    ],
    BikePart.freehub: [
      ServiceTypeConfig(componentType: ComponentType.freehub),
    ],

    // BEARINGS
    BikePart.bottomBracket: [
      ServiceTypeConfig(componentType: ComponentType.bottomBracket),
    ],
    BikePart.headset: [
      ServiceTypeConfig(componentType: ComponentType.headset),
    ],
    BikePart.pivotBearings: [
      ServiceTypeConfig(componentType: ComponentType.pivotBearings),
    ],

    // CONTROLS
    BikePart.grips: [
      ServiceTypeConfig(componentType: ComponentType.grips),
    ],
    BikePart.barTape: [
      ServiceTypeConfig(componentType: ComponentType.barTape),
    ],
    BikePart.cablesHousing: [
      ServiceTypeConfig(componentType: ComponentType.cablesHousing),
    ],
    BikePart.pedals: [
      ServiceTypeConfig(componentType: ComponentType.pedals),
    ],

    // GENERAL
    BikePart.fullBikeService: [
      ServiceTypeConfig(componentType: ComponentType.fullBikeService),
    ],
    BikePart.safetyCheck: [
      ServiceTypeConfig(componentType: ComponentType.safetyCheck),
    ],
  };
}

/// AI-suggested interval data for a specific service type
class AISuggestedInterval {
  final int? hours;
  final int? km;
  final String? source; // 'manufacturer' or 'industry standard'

  const AISuggestedInterval({this.hours, this.km, this.source});

  int? get value => hours ?? km;
  bool get isHours => hours != null;
  String get unit => isHours ? 'hrs' : 'km';
}

/// Scanned part data from AI or user input
class ScannedPart {
  final BikePart part;
  final String? brand;
  final String? model;
  final String? confidence;
  final bool isIdentified;
  final Map<ComponentType, bool> enabledServiceTypes;
  final Map<ComponentType, int?> customIntervals;
  /// AI-suggested intervals per service type
  final Map<ComponentType, AISuggestedInterval> aiSuggestedIntervals;

  ScannedPart({
    required this.part,
    this.brand,
    this.model,
    this.confidence,
    required this.isIdentified,
    Map<ComponentType, bool>? enabledServiceTypes,
    Map<ComponentType, int?>? customIntervals,
    Map<ComponentType, AISuggestedInterval>? aiSuggestedIntervals,
  })  : enabledServiceTypes = enabledServiceTypes ?? _defaultEnabled(part),
        customIntervals = customIntervals ?? {},
        aiSuggestedIntervals = aiSuggestedIntervals ?? {};

  static Map<ComponentType, bool> _defaultEnabled(BikePart part) {
    final result = <ComponentType, bool>{};
    for (final config in BikePartsConfig.getServiceTypes(part)) {
      result[config.componentType] = config.enabledByDefault;
    }
    return result;
  }

  /// Display name combining brand and model
  String get displayName {
    if (brand != null && model != null) {
      // Avoid duplication if model already contains brand
      if (model!.toLowerCase().contains(brand!.toLowerCase())) {
        return model!;
      }
      return '$brand $model';
    } else if (brand != null) {
      return brand!;
    } else if (model != null) {
      return model!;
    }
    return part.displayName;
  }

  /// Get AI-suggested interval for a specific service type
  AISuggestedInterval? getAISuggestion(ComponentType type) {
    return aiSuggestedIntervals[type];
  }

  /// Copy with modifications
  ScannedPart copyWith({
    String? brand,
    String? model,
    String? confidence,
    bool? isIdentified,
    Map<ComponentType, bool>? enabledServiceTypes,
    Map<ComponentType, int?>? customIntervals,
    Map<ComponentType, AISuggestedInterval>? aiSuggestedIntervals,
  }) {
    return ScannedPart(
      part: part,
      brand: brand ?? this.brand,
      model: model ?? this.model,
      confidence: confidence ?? this.confidence,
      isIdentified: isIdentified ?? this.isIdentified,
      enabledServiceTypes: enabledServiceTypes ?? Map.from(this.enabledServiceTypes),
      customIntervals: customIntervals ?? Map.from(this.customIntervals),
      aiSuggestedIntervals: aiSuggestedIntervals ?? Map.from(this.aiSuggestedIntervals),
    );
  }

  /// Toggle a service type on/off
  ScannedPart toggleServiceType(ComponentType type) {
    final newEnabled = Map<ComponentType, bool>.from(enabledServiceTypes);
    newEnabled[type] = !(newEnabled[type] ?? true);
    return copyWith(enabledServiceTypes: newEnabled);
  }

  /// Set custom interval for a service type
  ScannedPart setInterval(ComponentType type, int? value) {
    final newIntervals = Map<ComponentType, int?>.from(customIntervals);
    newIntervals[type] = value;
    return copyWith(customIntervals: newIntervals);
  }

  /// Set AI-suggested interval for a service type
  ScannedPart setAISuggestion(ComponentType type, AISuggestedInterval suggestion) {
    final newSuggestions = Map<ComponentType, AISuggestedInterval>.from(aiSuggestedIntervals);
    newSuggestions[type] = suggestion;
    return copyWith(aiSuggestedIntervals: newSuggestions);
  }
}
