import '../constants/component_defaults.dart';

/// Calculates component wear percentage based on usage since last service or installation
class WearCalculator {
  WearCalculator._();

  /// Calculate wear percentage for a component
  ///
  /// Returns a value from 0 to potentially >100 (overdue)
  /// - 0-69%: Good (green)
  /// - 70-89%: Due soon (amber)
  /// - 90%+: Due now / Overdue (red)
  static double calculateWearPercentage({
    required IntervalType intervalType,
    required int intervalValue,
    required double currentBikeKm,
    required double currentBikeHours,
    DateTime? lastServicedDate,
    double? lastServicedAtKm,
    double? lastServicedAtHours,
    required DateTime installedDate,
    required double installedAtKm,
    required double installedAtHours,
  }) {
    if (intervalValue <= 0) return 0;

    switch (intervalType) {
      case IntervalType.km:
        final startKm = lastServicedAtKm ?? installedAtKm;
        final usedKm = currentBikeKm - startKm;
        return (usedKm / intervalValue) * 100;

      case IntervalType.hours:
        final startHours = lastServicedAtHours ?? installedAtHours;
        final usedHours = currentBikeHours - startHours;
        return (usedHours / intervalValue) * 100;

      case IntervalType.days:
        final startDate = lastServicedDate ?? installedDate;
        final daysPassed = DateTime.now().difference(startDate).inDays;
        return (daysPassed / intervalValue) * 100;
    }
  }

  /// Calculate remaining distance/hours/days until service is due
  static WearRemaining calculateRemaining({
    required IntervalType intervalType,
    required int intervalValue,
    required double currentBikeKm,
    required double currentBikeHours,
    DateTime? lastServicedDate,
    double? lastServicedAtKm,
    double? lastServicedAtHours,
    required DateTime installedDate,
    required double installedAtKm,
    required double installedAtHours,
  }) {
    switch (intervalType) {
      case IntervalType.km:
        final startKm = lastServicedAtKm ?? installedAtKm;
        final usedKm = currentBikeKm - startKm;
        final remaining = intervalValue - usedKm;
        return WearRemaining(
          value: remaining,
          unit: 'km',
          isOverdue: remaining < 0,
        );

      case IntervalType.hours:
        final startHours = lastServicedAtHours ?? installedAtHours;
        final usedHours = currentBikeHours - startHours;
        final remaining = intervalValue - usedHours;
        return WearRemaining(
          value: remaining,
          unit: 'hrs',
          isOverdue: remaining < 0,
        );

      case IntervalType.days:
        final startDate = lastServicedDate ?? installedDate;
        final daysPassed = DateTime.now().difference(startDate).inDays;
        final remaining = intervalValue - daysPassed;
        return WearRemaining(
          value: remaining.toDouble(),
          unit: 'days',
          isOverdue: remaining < 0,
        );
    }
  }

  /// Get the current usage value (km, hours, or days since install/service)
  static double getCurrentUsage({
    required IntervalType intervalType,
    required double currentBikeKm,
    required double currentBikeHours,
    DateTime? lastServicedDate,
    double? lastServicedAtKm,
    double? lastServicedAtHours,
    required DateTime installedDate,
    required double installedAtKm,
    required double installedAtHours,
  }) {
    switch (intervalType) {
      case IntervalType.km:
        final startKm = lastServicedAtKm ?? installedAtKm;
        return currentBikeKm - startKm;

      case IntervalType.hours:
        final startHours = lastServicedAtHours ?? installedAtHours;
        return currentBikeHours - startHours;

      case IntervalType.days:
        final startDate = lastServicedDate ?? installedDate;
        return DateTime.now().difference(startDate).inDays.toDouble();
    }
  }

  /// Format the usage string for display (e.g., "1,234 / 2,000 km")
  static String formatUsageDisplay({
    required IntervalType intervalType,
    required int intervalValue,
    required double currentBikeKm,
    required double currentBikeHours,
    DateTime? lastServicedDate,
    double? lastServicedAtKm,
    double? lastServicedAtHours,
    required DateTime installedDate,
    required double installedAtKm,
    required double installedAtHours,
  }) {
    final current = getCurrentUsage(
      intervalType: intervalType,
      currentBikeKm: currentBikeKm,
      currentBikeHours: currentBikeHours,
      lastServicedDate: lastServicedDate,
      lastServicedAtKm: lastServicedAtKm,
      lastServicedAtHours: lastServicedAtHours,
      installedDate: installedDate,
      installedAtKm: installedAtKm,
      installedAtHours: installedAtHours,
    );

    final unit = intervalType.displayUnit;

    if (intervalType == IntervalType.days) {
      return '${current.toInt()} / $intervalValue $unit';
    }

    return '${_formatNumber(current)} / ${_formatNumber(intervalValue.toDouble())} $unit';
  }

  static String _formatNumber(double value) {
    if (value >= 1000) {
      return value.toStringAsFixed(0).replaceAllMapped(
        RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))'),
        (match) => '${match[1]},',
      );
    }
    return value.toStringAsFixed(value % 1 == 0 ? 0 : 1);
  }
}

/// Represents the remaining service interval
class WearRemaining {
  final double value;
  final String unit;
  final bool isOverdue;

  const WearRemaining({
    required this.value,
    required this.unit,
    required this.isOverdue,
  });

  String get displayString {
    final absValue = value.abs();
    final formattedValue = absValue >= 100
        ? absValue.toStringAsFixed(0)
        : absValue.toStringAsFixed(absValue % 1 == 0 ? 0 : 1);

    if (isOverdue) {
      return '$formattedValue $unit overdue';
    }
    return '$formattedValue $unit remaining';
  }
}
