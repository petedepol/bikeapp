import '../constants/component_defaults.dart';
import '../../data/services/openai_vision_service.dart' show ServiceIntervalData;

/// Expanded component with service interval info
class ExpandedComponent {
  final ComponentType type;
  final String? brand;
  final String? model;
  final String confidence;
  final int? serviceIntervalKm;
  final int? serviceIntervalHours;
  final String? intervalSource;

  const ExpandedComponent({
    required this.type,
    this.brand,
    this.model,
    this.confidence = 'medium',
    this.serviceIntervalKm,
    this.serviceIntervalHours,
    this.intervalSource,
  });

  /// Get display name from ComponentDefaults
  String get displayName => ComponentDefaults.getDefault(type).displayName;
}

/// Default service intervals for each component type
class ServiceIntervalDefaults {
  ServiceIntervalDefaults._();

  static const Map<ComponentType, ({int? km, int? hours})> _defaults = {
    // Drivetrain
    ComponentType.chain: (km: 1500, hours: null),
    ComponentType.cassette: (km: 5000, hours: null),
    ComponentType.chainring: (km: 10000, hours: null),
    ComponentType.rearDerailleurJockeyWheels: (km: 3000, hours: null),

    // Brakes
    ComponentType.brakePadsFront: (km: 1500, hours: null),
    ComponentType.brakePadsRear: (km: 1500, hours: null),
    ComponentType.brakeFluid: (km: null, hours: null), // yearly
    ComponentType.brakeRotorsFront: (km: 10000, hours: null),
    ComponentType.brakeRotorsRear: (km: 10000, hours: null),

    // Tyres
    ComponentType.tyreFront: (km: 5000, hours: null),
    ComponentType.tyreRear: (km: 3000, hours: null),
    ComponentType.sealantFront: (km: null, hours: null), // 90 days
    ComponentType.sealantRear: (km: null, hours: null), // 90 days

    // Suspension
    ComponentType.forkLowers: (km: null, hours: 50),
    ComponentType.forkFull: (km: null, hours: 200),
    ComponentType.shockAirCan: (km: null, hours: 50),
    ComponentType.shockFull: (km: null, hours: 200),
    ComponentType.shockBushes: (km: null, hours: 400),
    ComponentType.dropperService: (km: null, hours: 200),

    // Bearings
    ComponentType.hubBearingsFront: (km: 5000, hours: null),
    ComponentType.hubBearingsRear: (km: 5000, hours: null),
    ComponentType.bottomBracket: (km: 5000, hours: null),
    ComponentType.headset: (km: 5000, hours: null),
    ComponentType.pivotBearings: (km: null, hours: 200),
    ComponentType.freehub: (km: 5000, hours: null),

    // Controls
    ComponentType.grips: (km: 5000, hours: null),
    ComponentType.barTape: (km: 5000, hours: null),
    ComponentType.cablesHousing: (km: null, hours: null), // yearly
    ComponentType.pedals: (km: 5000, hours: null),

    // General
    ComponentType.fullBikeService: (km: null, hours: null), // 180 days
    ComponentType.safetyCheck: (km: null, hours: null), // 30 days
  };

  static int? getDefaultKm(ComponentType type) => _defaults[type]?.km;
  static int? getDefaultHours(ComponentType type) => _defaults[type]?.hours;
}

/// Maps AI-identified component type strings to expanded service types
class ComponentTypeMapper {
  ComponentTypeMapper._();

  /// Expansion rules: AI type → list of service ComponentTypes
  static const Map<String, List<ComponentType>> _expansionRules = {
    // Fork expands to lowers + full service
    'fork': [ComponentType.forkLowers, ComponentType.forkFull],

    // Rear shock expands to air can + full service
    'rear_shock': [ComponentType.shockAirCan, ComponentType.shockFull],

    // Crankset includes chainring service
    'crankset': [ComponentType.chainring],
  };

  /// Single mappings for specific component types (no expansion)
  static final Map<String, ComponentType> _singleMappings = {
    // Specific fork types
    'fork_lowers': ComponentType.forkLowers,
    'fork_full': ComponentType.forkFull,

    // Specific shock types
    'shock_air_can': ComponentType.shockAirCan,
    'shock_full': ComponentType.shockFull,
    'shock_bushes': ComponentType.shockBushes,

    // Drivetrain
    'chain': ComponentType.chain,
    'cassette': ComponentType.cassette,
    'chainring': ComponentType.chainring,
    'rear_derailleur': ComponentType.rearDerailleurJockeyWheels,
    'rear_derailleur_jockey_wheels': ComponentType.rearDerailleurJockeyWheels,
    'derailleur': ComponentType.rearDerailleurJockeyWheels,

    // Brakes
    'brake_pads_front': ComponentType.brakePadsFront,
    'brake_pads_rear': ComponentType.brakePadsRear,
    'brake_fluid': ComponentType.brakeFluid,
    'brake_rotors_front': ComponentType.brakeRotorsFront,
    'brake_rotors_rear': ComponentType.brakeRotorsRear,

    // Tyres
    'tyre_front': ComponentType.tyreFront,
    'tyre_rear': ComponentType.tyreRear,
    'front_tyre': ComponentType.tyreFront,
    'rear_tyre': ComponentType.tyreRear,
    'sealant_front': ComponentType.sealantFront,
    'sealant_rear': ComponentType.sealantRear,

    // Bearings
    'hub_bearings_front': ComponentType.hubBearingsFront,
    'hub_bearings_rear': ComponentType.hubBearingsRear,
    'pivot_bearings': ComponentType.pivotBearings,
    'bottom_bracket': ComponentType.bottomBracket,
    'headset': ComponentType.headset,
    'freehub': ComponentType.freehub,

    // Controls
    'grips': ComponentType.grips,
    'bar_tape': ComponentType.barTape,
    'cables': ComponentType.cablesHousing,
    'cables_housing': ComponentType.cablesHousing,
    'pedals': ComponentType.pedals,

    // Dropper
    'dropper_post': ComponentType.dropperService,
    'dropper_service': ComponentType.dropperService,

    // General
    'full_bike_service': ComponentType.fullBikeService,
    'safety_check': ComponentType.safetyCheck,
  };

  /// Normalize a raw type string
  static String _normalize(String rawType) {
    return rawType
        .toLowerCase()
        .trim()
        .replaceAll('-', '_')
        .replaceAll(' ', '_');
  }

  /// Expand an AI-identified component into multiple service types
  /// Returns a list of ExpandedComponent with appropriate service intervals
  static List<ExpandedComponent> expand({
    required String rawType,
    String? brand,
    String? model,
    String confidence = 'medium',
    int? serviceIntervalKm,
    int? serviceIntervalHours,
    Map<String, ServiceIntervalData>? typeSpecificIntervals,
  }) {
    final normalized = _normalize(rawType);

    // Check if this is an expandable type
    if (_expansionRules.containsKey(normalized)) {
      final types = _expansionRules[normalized]!;
      return types.map((type) {
        // Priority: type-specific interval > legacy single value > defaults
        final typeKey = type.value;
        final specificInterval = typeSpecificIntervals?[typeKey];

        final km = specificInterval?.km ??
            serviceIntervalKm ??
            ServiceIntervalDefaults.getDefaultKm(type);
        final hours = specificInterval?.hours ??
            serviceIntervalHours ??
            ServiceIntervalDefaults.getDefaultHours(type);
        final source = specificInterval?.source;

        return ExpandedComponent(
          type: type,
          brand: brand,
          model: model,
          confidence: confidence,
          serviceIntervalKm: km,
          serviceIntervalHours: hours,
          intervalSource: source,
        );
      }).toList();
    }

    // Check single mappings
    if (_singleMappings.containsKey(normalized)) {
      final type = _singleMappings[normalized]!;
      final typeKey = type.value;
      final specificInterval = typeSpecificIntervals?[typeKey];

      final km = specificInterval?.km ??
          serviceIntervalKm ??
          ServiceIntervalDefaults.getDefaultKm(type);
      final hours = specificInterval?.hours ??
          serviceIntervalHours ??
          ServiceIntervalDefaults.getDefaultHours(type);
      final source = specificInterval?.source;

      return [
        ExpandedComponent(
          type: type,
          brand: brand,
          model: model,
          confidence: confidence,
          serviceIntervalKm: km,
          serviceIntervalHours: hours,
          intervalSource: source,
        ),
      ];
    }

    // No mapping found - return empty list
    return [];
  }

  /// Simple map function for backward compatibility
  /// Returns the first/primary ComponentType for a raw type
  static ComponentType? map(String? rawType) {
    if (rawType == null || rawType.isEmpty) return null;

    final normalized = _normalize(rawType);

    // Check expansion rules first (return first type)
    if (_expansionRules.containsKey(normalized)) {
      return _expansionRules[normalized]!.first;
    }

    // Check single mappings
    if (_singleMappings.containsKey(normalized)) {
      return _singleMappings[normalized];
    }

    // Try partial match in single mappings
    for (final entry in _singleMappings.entries) {
      if (normalized.contains(entry.key) || entry.key.contains(normalized)) {
        return entry.value;
      }
    }

    return null;
  }

  /// Check if a raw type should be expanded into multiple components
  static bool shouldExpand(String? rawType) {
    if (rawType == null || rawType.isEmpty) return false;
    final normalized = _normalize(rawType);
    return _expansionRules.containsKey(normalized);
  }

  /// Get all possible ComponentType values for display in picker
  static List<ComponentType> get allTypes => ComponentType.values;
}
