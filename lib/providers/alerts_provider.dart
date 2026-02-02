import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import '../core/constants/component_defaults.dart';
import '../core/utils/wear_calculator.dart';
import '../data/models/bike_model.dart';
import '../data/models/component_model.dart';

part 'alerts_provider.g.dart';

/// A component alert with wear information
class ComponentAlert {
  final ComponentModel component;
  final BikeModel bike;
  final double wearPercentage;
  final int? kmRemaining;
  final int? hoursRemaining;
  final int? daysRemaining;

  ComponentAlert({
    required this.component,
    required this.bike,
    required this.wearPercentage,
    this.kmRemaining,
    this.hoursRemaining,
    this.daysRemaining,
  });

  /// Alert severity based on wear percentage
  AlertSeverity get severity {
    if (wearPercentage >= 100) return AlertSeverity.overdue;
    if (wearPercentage >= 90) return AlertSeverity.critical;
    if (wearPercentage >= 70) return AlertSeverity.warning;
    return AlertSeverity.ok;
  }

  /// Remaining text (e.g., "250 km remaining")
  String get remainingText {
    if (kmRemaining != null && kmRemaining! > 0) {
      return '$kmRemaining km remaining';
    }
    if (hoursRemaining != null && hoursRemaining! > 0) {
      return '$hoursRemaining hrs remaining';
    }
    if (daysRemaining != null && daysRemaining! > 0) {
      return '$daysRemaining days remaining';
    }
    if (wearPercentage >= 100) {
      return 'Service overdue';
    }
    return 'Service soon';
  }
}

enum AlertSeverity {
  ok,
  warning,
  critical,
  overdue,
}

/// Provider for component alerts (components needing service)
@riverpod
Future<List<ComponentAlert>> componentAlerts(Ref ref) async {
  final supabase = Supabase.instance.client;
  final userId = supabase.auth.currentUser?.id;

  if (userId == null) return [];

  // Fetch all bikes with their components
  final bikesResponse = await supabase
      .from('bikes')
      .select()
      .eq('user_id', userId)
      .order('name');

  final bikes = (bikesResponse as List)
      .map((e) => BikeModel.fromJson(e as Map<String, dynamic>))
      .toList();

  final alerts = <ComponentAlert>[];

  for (final bike in bikes) {
    // Fetch components for this bike
    final componentsResponse = await supabase
        .from('components')
        .select()
        .eq('bike_id', bike.id);

    final components = (componentsResponse as List)
        .map((e) => ComponentModel.fromJson(e as Map<String, dynamic>))
        .toList();

    for (final component in components) {
      // Fetch service interval for this component
      final intervalResponse = await supabase
          .from('service_intervals')
          .select()
          .eq('component_id', component.id)
          .maybeSingle();

      if (intervalResponse == null) continue;

      final intervalType = IntervalType.fromString(
        intervalResponse['interval_type'] as String? ?? 'km',
      );
      final intervalValue = intervalResponse['interval_value'] as int? ?? 1000;

      // Fetch latest service history for this component
      final serviceResponse = await supabase
          .from('service_history')
          .select()
          .eq('component_id', component.id)
          .order('created_at', ascending: false)
          .limit(1)
          .maybeSingle();

      double? lastServicedAtKm;
      double? lastServicedAtHours;
      DateTime? lastServicedDate;

      if (serviceResponse != null) {
        lastServicedAtKm = (serviceResponse['km_at_service'] as num?)?.toDouble();
        lastServicedAtHours = (serviceResponse['hours_at_service'] as num?)?.toDouble();
        final dateStr = serviceResponse['created_at'] as String?;
        if (dateStr != null) {
          lastServicedDate = DateTime.tryParse(dateStr);
        }
      }

      // Calculate wear percentage
      final wearPercentage = WearCalculator.calculateWearPercentage(
        intervalType: intervalType,
        intervalValue: intervalValue,
        currentBikeKm: bike.totalDistanceKm,
        currentBikeHours: bike.totalHours,
        lastServicedDate: lastServicedDate,
        lastServicedAtKm: lastServicedAtKm,
        lastServicedAtHours: lastServicedAtHours,
        installedDate: component.installedDate ?? component.createdAt ?? DateTime.now(),
        installedAtKm: component.installedAtKm,
        installedAtHours: component.installedAtHours,
      );

      // Only include components with >= 70% wear
      if (wearPercentage >= 70) {
        int? kmRemaining;
        int? hoursRemaining;
        int? daysRemaining;

        // Calculate remaining based on interval type
        switch (intervalType) {
          case IntervalType.km:
            final startKm = lastServicedAtKm ?? component.installedAtKm;
            final usedKm = bike.totalDistanceKm - startKm;
            kmRemaining = (intervalValue - usedKm).round();
            break;
          case IntervalType.hours:
            final startHours = lastServicedAtHours ?? component.installedAtHours;
            final usedHours = bike.totalHours - startHours;
            hoursRemaining = (intervalValue - usedHours).round();
            break;
          case IntervalType.days:
            final startDate = lastServicedDate ?? component.installedDate ?? DateTime.now();
            final daysSince = DateTime.now().difference(startDate).inDays;
            daysRemaining = intervalValue - daysSince;
            break;
        }

        alerts.add(ComponentAlert(
          component: component,
          bike: bike,
          wearPercentage: wearPercentage,
          kmRemaining: kmRemaining,
          hoursRemaining: hoursRemaining,
          daysRemaining: daysRemaining,
        ));
      }
    }
  }

  // Sort by wear percentage (highest first)
  alerts.sort((a, b) => b.wearPercentage.compareTo(a.wearPercentage));

  return alerts;
}

/// Provider for alert counts by severity
@riverpod
Future<Map<AlertSeverity, int>> alertCounts(Ref ref) async {
  final alerts = await ref.watch(componentAlertsProvider.future);

  final counts = <AlertSeverity, int>{
    AlertSeverity.overdue: 0,
    AlertSeverity.critical: 0,
    AlertSeverity.warning: 0,
  };

  for (final alert in alerts) {
    if (alert.severity != AlertSeverity.ok) {
      counts[alert.severity] = (counts[alert.severity] ?? 0) + 1;
    }
  }

  return counts;
}

/// Provider for total alert count (for badges)
@riverpod
Future<int> totalAlertCount(Ref ref) async {
  final alerts = await ref.watch(componentAlertsProvider.future);
  return alerts.where((a) => a.severity != AlertSeverity.ok).length;
}
