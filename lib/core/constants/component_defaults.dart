import 'component_type.dart';

export 'component_type.dart';

/// Interval type enum
enum IntervalType {
  km('km'),
  hours('hours'),
  days('days');

  const IntervalType(this.value);
  final String value;

  static IntervalType fromString(String value) {
    return IntervalType.values.firstWhere(
      (e) => e.value == value,
      orElse: () => IntervalType.km,
    );
  }

  String get displayUnit {
    switch (this) {
      case IntervalType.km:
        return 'km';
      case IntervalType.hours:
        return 'hrs';
      case IntervalType.days:
        return 'days';
    }
  }
}

/// Default component configuration
class ComponentDefault {
  final ComponentType type;
  final String displayName;
  final IntervalType intervalType;
  final int intervalValue;
  final String description;
  final String howToTip;

  const ComponentDefault({
    required this.type,
    required this.displayName,
    required this.intervalType,
    required this.intervalValue,
    required this.description,
    required this.howToTip,
  });

  factory ComponentDefault.unknown() {
    return const ComponentDefault(
      type: ComponentType.chain,
      displayName: 'Unknown Component',
      intervalType: IntervalType.km,
      intervalValue: 1000,
      description: 'Unknown component',
      howToTip: 'Check manufacturer recommendations.',
    );
  }
}

/// Default service intervals for all component types
/// Based on pro mechanic expertise
class ComponentDefaults {
  ComponentDefaults._();

  /// Get default interval for a component type
  static ComponentDefault getDefault(ComponentType type) {
    return _defaults[type] ?? ComponentDefault.unknown();
  }

  static final Map<ComponentType, ComponentDefault> _defaults = {
    // Suspension
    ComponentType.forkLowers: const ComponentDefault(
      type: ComponentType.forkLowers,
      displayName: 'Fork (Lowers Service)',
      intervalType: IntervalType.hours,
      intervalValue: 50,
      description: 'Basic lower leg service - clean and lubricate',
      howToTip: 'Clean stanchions with isopropyl alcohol, replace dust wipers and foam rings, add fresh oil to lowers.',
    ),
    ComponentType.forkFull: const ComponentDefault(
      type: ComponentType.forkFull,
      displayName: 'Fork (Full Service)',
      intervalType: IntervalType.hours,
      intervalValue: 200,
      description: 'Complete fork rebuild with oil and seals',
      howToTip: 'Full damper service including oil change, all seals, and bushings inspection.',
    ),
    ComponentType.shockAirCan: const ComponentDefault(
      type: ComponentType.shockAirCan,
      displayName: 'Shock (Air Can Service)',
      intervalType: IntervalType.hours,
      intervalValue: 50,
      description: 'Air can service and seal lubrication',
      howToTip: 'Remove air can, clean and inspect seals, apply Slickoleum or equivalent.',
    ),
    ComponentType.shockFull: const ComponentDefault(
      type: ComponentType.shockFull,
      displayName: 'Shock (Full Service)',
      intervalType: IntervalType.hours,
      intervalValue: 200,
      description: 'Complete shock rebuild',
      howToTip: 'Full damper service including nitrogen recharge. Best sent to manufacturer.',
    ),
    ComponentType.shockBushes: const ComponentDefault(
      type: ComponentType.shockBushes,
      displayName: 'Shock (Bushes)',
      intervalType: IntervalType.hours,
      intervalValue: 400,
      description: 'Replace shock mounting bushes',
      howToTip: 'Check for play in shock mounts. Replace bushes when worn.',
    ),
    ComponentType.dropperService: const ComponentDefault(
      type: ComponentType.dropperService,
      displayName: 'Dropper Post Service',
      intervalType: IntervalType.hours,
      intervalValue: 200,
      description: 'Internal service or cartridge replacement',
      howToTip: 'Service varies by brand. Some have serviceable cartridges.',
    ),

    // Drivetrain
    ComponentType.chain: const ComponentDefault(
      type: ComponentType.chain,
      displayName: 'Chain',
      intervalType: IntervalType.km,
      intervalValue: 2000,
      description: 'Replace when chain checker shows 0.5-0.75% wear',
      howToTip: 'Use a chain checker tool. Replace at 0.5% for 12-speed, 0.75% for 11-speed.',
    ),
    ComponentType.cassette: const ComponentDefault(
      type: ComponentType.cassette,
      displayName: 'Cassette',
      intervalType: IntervalType.km,
      intervalValue: 6000,
      description: 'Replace when teeth show shark-fin wear',
      howToTip: 'If shifting is poor with a new chain, cassette is likely worn.',
    ),
    ComponentType.chainring: const ComponentDefault(
      type: ComponentType.chainring,
      displayName: 'Chainring',
      intervalType: IntervalType.km,
      intervalValue: 8000,
      description: 'Replace when teeth are visibly worn',
      howToTip: 'Look for hooked, pointed, or asymmetric teeth.',
    ),
    ComponentType.rearDerailleurJockeyWheels: const ComponentDefault(
      type: ComponentType.rearDerailleurJockeyWheels,
      displayName: 'Rear Derailleur (Jockey Wheels)',
      intervalType: IntervalType.km,
      intervalValue: 5000,
      description: 'Replace jockey wheels when teeth are worn',
      howToTip: 'Inspect jockey wheel teeth. Check hanger alignment with gauge.',
    ),
    ComponentType.frontDerailleur: const ComponentDefault(
      type: ComponentType.frontDerailleur,
      displayName: 'Front Derailleur',
      intervalType: IntervalType.km,
      intervalValue: 10000,
      description: 'Display only - rarely needs replacement',
      howToTip: 'Check cable tension and limit screws.',
    ),
    ComponentType.crankset: const ComponentDefault(
      type: ComponentType.crankset,
      displayName: 'Crankset',
      intervalType: IntervalType.km,
      intervalValue: 20000,
      description: 'Display only - rarely needs replacement',
      howToTip: 'Check for cracks and damage.',
    ),

    // Brakes
    ComponentType.brakePadsFront: const ComponentDefault(
      type: ComponentType.brakePadsFront,
      displayName: 'Brake Pads (Front)',
      intervalType: IntervalType.km,
      intervalValue: 1500,
      description: 'Replace when pad material below 1mm',
      howToTip: 'Check pad thickness regularly. Replace when compound is less than 1mm.',
    ),
    ComponentType.brakePadsRear: const ComponentDefault(
      type: ComponentType.brakePadsRear,
      displayName: 'Brake Pads (Rear)',
      intervalType: IntervalType.km,
      intervalValue: 1500,
      description: 'Replace when pad material below 1mm',
      howToTip: 'Rear pads often wear faster due to braking habits.',
    ),
    ComponentType.brakeRotorsFront: const ComponentDefault(
      type: ComponentType.brakeRotorsFront,
      displayName: 'Brake Rotors (Front)',
      intervalType: IntervalType.km,
      intervalValue: 10000,
      description: 'Replace when below minimum thickness',
      howToTip: 'Measure rotor thickness with calipers. Minimum is usually 1.5mm.',
    ),
    ComponentType.brakeRotorsRear: const ComponentDefault(
      type: ComponentType.brakeRotorsRear,
      displayName: 'Brake Rotors (Rear)',
      intervalType: IntervalType.km,
      intervalValue: 10000,
      description: 'Replace when below minimum thickness',
      howToTip: 'Measure rotor thickness with calipers. Minimum is usually 1.5mm.',
    ),
    ComponentType.brakeFluid: const ComponentDefault(
      type: ComponentType.brakeFluid,
      displayName: 'Brake Fluid',
      intervalType: IntervalType.days,
      intervalValue: 365,
      description: 'Bleed brakes and replace fluid annually',
      howToTip: 'DOT fluid absorbs moisture. Mineral oil is more stable but still benefits from annual service.',
    ),

    // Wheels
    ComponentType.tyreFront: const ComponentDefault(
      type: ComponentType.tyreFront,
      displayName: 'Tyre (Front)',
      intervalType: IntervalType.km,
      intervalValue: 3000,
      description: 'Replace when tread worn or sidewalls damaged',
      howToTip: 'Check knob height and shape. Look for cuts, bulges, or dry rot.',
    ),
    ComponentType.tyreRear: const ComponentDefault(
      type: ComponentType.tyreRear,
      displayName: 'Tyre (Rear)',
      intervalType: IntervalType.km,
      intervalValue: 2500,
      description: 'Replace when tread worn or sidewalls damaged',
      howToTip: 'Rear tyres wear faster. Consider rotating front to rear.',
    ),
    ComponentType.sealantFront: const ComponentDefault(
      type: ComponentType.sealantFront,
      displayName: 'Sealant (Front)',
      intervalType: IntervalType.days,
      intervalValue: 90,
      description: 'Top up or replace sealant every 3 months',
      howToTip: 'Sealant dries out over time. Shake wheels to check for liquid sound.',
    ),
    ComponentType.sealantRear: const ComponentDefault(
      type: ComponentType.sealantRear,
      displayName: 'Sealant (Rear)',
      intervalType: IntervalType.days,
      intervalValue: 90,
      description: 'Top up or replace sealant every 3 months',
      howToTip: 'Sealant dries out over time. Shake wheels to check for liquid sound.',
    ),
    ComponentType.hubBearingsFront: const ComponentDefault(
      type: ComponentType.hubBearingsFront,
      displayName: 'Hub Bearings (Front)',
      intervalType: IntervalType.km,
      intervalValue: 8000,
      description: 'Service or replace wheel bearings',
      howToTip: 'Spin wheel and check for grinding. Check for lateral play at rim.',
    ),
    ComponentType.hubBearingsRear: const ComponentDefault(
      type: ComponentType.hubBearingsRear,
      displayName: 'Hub Bearings (Rear)',
      intervalType: IntervalType.km,
      intervalValue: 8000,
      description: 'Service or replace wheel bearings',
      howToTip: 'Rear hubs work harder. Check freehub engagement while servicing.',
    ),
    ComponentType.freehub: const ComponentDefault(
      type: ComponentType.freehub,
      displayName: 'Freehub',
      intervalType: IntervalType.km,
      intervalValue: 5000,
      description: 'Service freehub body',
      howToTip: 'Clean and regrease freehub. Check pawls and springs.',
    ),

    // Bearings
    ComponentType.bottomBracket: const ComponentDefault(
      type: ComponentType.bottomBracket,
      displayName: 'Bottom Bracket',
      intervalType: IntervalType.km,
      intervalValue: 4000,
      description: 'Replace when play or grinding detected',
      howToTip: 'Check for lateral play by wiggling cranks. Spin and listen for grinding.',
    ),
    ComponentType.headset: const ComponentDefault(
      type: ComponentType.headset,
      displayName: 'Headset',
      intervalType: IntervalType.km,
      intervalValue: 5000,
      description: 'Clean, inspect, and regrease bearings',
      howToTip: 'Check for play by applying front brake and rocking bike.',
    ),
    ComponentType.pivotBearings: const ComponentDefault(
      type: ComponentType.pivotBearings,
      displayName: 'Pivot Bearings',
      intervalType: IntervalType.hours,
      intervalValue: 200,
      description: 'Inspect and replace worn pivot bearings',
      howToTip: 'Check each pivot for play and roughness. Replace in sets if possible.',
    ),

    // Controls
    ComponentType.grips: const ComponentDefault(
      type: ComponentType.grips,
      displayName: 'Grips',
      intervalType: IntervalType.km,
      intervalValue: 5000,
      description: 'Replace when worn or damaged',
      howToTip: 'Replace when grip pattern is worn smooth or material is degraded.',
    ),
    ComponentType.barTape: const ComponentDefault(
      type: ComponentType.barTape,
      displayName: 'Bar Tape',
      intervalType: IntervalType.km,
      intervalValue: 5000,
      description: 'Replace when worn or dirty',
      howToTip: 'Replace when tape is worn through or grip is compromised.',
    ),
    ComponentType.cablesHousing: const ComponentDefault(
      type: ComponentType.cablesHousing,
      displayName: 'Cables/Housing',
      intervalType: IntervalType.days,
      intervalValue: 365,
      description: 'Replace shift and brake cables annually',
      howToTip: 'Frayed or corroded cables affect shifting and braking.',
    ),
    ComponentType.pedals: const ComponentDefault(
      type: ComponentType.pedals,
      displayName: 'Pedals',
      intervalType: IntervalType.km,
      intervalValue: 5000,
      description: 'Service bearings or replace',
      howToTip: 'Some pedals have serviceable bearings. Check for play and spin.',
    ),

    // General
    ComponentType.fullBikeService: const ComponentDefault(
      type: ComponentType.fullBikeService,
      displayName: 'Full Bike Service',
      intervalType: IntervalType.days,
      intervalValue: 180,
      description: 'Complete bike inspection and service',
      howToTip: 'Full service including all bearings, cables, brakes, and drivetrain.',
    ),
    ComponentType.safetyCheck: const ComponentDefault(
      type: ComponentType.safetyCheck,
      displayName: 'Safety Check',
      intervalType: IntervalType.days,
      intervalValue: 30,
      description: 'Quick safety inspection',
      howToTip: 'Check brakes, tyres, quick releases, and headset.',
    ),
  };
}
