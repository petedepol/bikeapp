/// All component/service types in the app
enum ComponentType {
  // SUSPENSION
  forkLowers('fork_lowers', 'Fork (Lowers Service)', 'suspension'),
  forkFull('fork_full', 'Fork (Full Service)', 'suspension'),
  shockAirCan('shock_air_can', 'Shock (Air Can Service)', 'suspension'),
  shockFull('shock_full', 'Shock (Full Service)', 'suspension'),
  shockBushes('shock_bushes', 'Shock (Bushes)', 'suspension'),
  dropperService('dropper_service', 'Dropper Post Service', 'suspension'),

  // DRIVETRAIN
  chain('chain', 'Chain', 'drivetrain'),
  cassette('cassette', 'Cassette', 'drivetrain'),
  chainring('chainring', 'Chainring', 'drivetrain'),
  rearDerailleurJockeyWheels('rear_derailleur_jockey_wheels', 'Rear Derailleur (Jockey Wheels)', 'drivetrain'),
  frontDerailleur('front_derailleur', 'Front Derailleur', 'drivetrain', isDisplayOnly: true),
  crankset('crankset', 'Crankset', 'drivetrain', isDisplayOnly: true),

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

  const ComponentType(
    this.value,
    this.displayName,
    this.category, {
    this.isDisplayOnly = false,
  });

  final String value;
  final String displayName;
  final String category;
  final bool isDisplayOnly;

  static ComponentType? fromString(String value) {
    final normalized = value.toLowerCase().trim().replaceAll(' ', '_');
    for (final type in ComponentType.values) {
      if (type.value == normalized) return type;
    }
    return null;
  }

  /// Get all types in a category
  static List<ComponentType> byCategory(String category) {
    return values.where((t) => t.category == category).toList();
  }

  /// Get all trackable types (excludes display only)
  static List<ComponentType> get trackable {
    return values.where((t) => !t.isDisplayOnly).toList();
  }
}

/// Category display info
class ComponentCategory {
  static const Map<String, String> displayNames = {
    'suspension': 'Suspension',
    'drivetrain': 'Drivetrain',
    'brakes': 'Brakes',
    'wheels': 'Wheels',
    'bearings': 'Bearings',
    'controls': 'Controls',
    'general': 'General',
  };

  static const List<String> orderedCategories = [
    'suspension',
    'drivetrain',
    'brakes',
    'wheels',
    'bearings',
    'controls',
    'general',
  ];
}
