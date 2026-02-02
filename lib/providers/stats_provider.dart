import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import '../data/models/bike_model.dart';

part 'stats_provider.g.dart';

/// Overall statistics for the user
class UserStats {
  final int totalBikes;
  final int totalComponents;
  final double totalDistanceKm;
  final double totalHours;
  final int servicesCompleted;
  final int componentsReplaced;
  final Map<String, BikeStats> bikeStats;

  UserStats({
    required this.totalBikes,
    required this.totalComponents,
    required this.totalDistanceKm,
    required this.totalHours,
    required this.servicesCompleted,
    required this.componentsReplaced,
    required this.bikeStats,
  });

  /// Format total distance
  String get formattedDistance {
    if (totalDistanceKm >= 1000) {
      return '${(totalDistanceKm / 1000).toStringAsFixed(1)}k km';
    }
    return '${totalDistanceKm.toStringAsFixed(0)} km';
  }

  /// Format total hours
  String get formattedHours {
    return '${totalHours.toStringAsFixed(0)} hrs';
  }
}

/// Stats for a single bike
class BikeStats {
  final BikeModel bike;
  final int componentCount;
  final double avgWearPercentage;
  final int servicesCompleted;
  final int componentsReplaced;
  final DateTime? lastService;
  final double distanceThisMonth;
  final double hoursThisMonth;

  BikeStats({
    required this.bike,
    required this.componentCount,
    required this.avgWearPercentage,
    required this.servicesCompleted,
    required this.componentsReplaced,
    this.lastService,
    required this.distanceThisMonth,
    required this.hoursThisMonth,
  });
}

/// Provider for user statistics
@riverpod
Future<UserStats> userStats(Ref ref) async {
  final supabase = Supabase.instance.client;
  final userId = supabase.auth.currentUser?.id;

  if (userId == null) {
    return UserStats(
      totalBikes: 0,
      totalComponents: 0,
      totalDistanceKm: 0,
      totalHours: 0,
      servicesCompleted: 0,
      componentsReplaced: 0,
      bikeStats: {},
    );
  }

  // Fetch bikes
  final bikesResponse = await supabase
      .from('bikes')
      .select()
      .eq('user_id', userId);

  final bikes = (bikesResponse as List)
      .map((e) => BikeModel.fromJson(e as Map<String, dynamic>))
      .toList();

  if (bikes.isEmpty) {
    return UserStats(
      totalBikes: 0,
      totalComponents: 0,
      totalDistanceKm: 0,
      totalHours: 0,
      servicesCompleted: 0,
      componentsReplaced: 0,
      bikeStats: {},
    );
  }

  double totalDistanceKm = 0;
  double totalHours = 0;
  int totalComponents = 0;
  int totalServicesCompleted = 0;
  int totalComponentsReplaced = 0;
  final bikeStatsMap = <String, BikeStats>{};

  for (final bike in bikes) {
    totalDistanceKm += bike.totalDistanceKm;
    totalHours += bike.totalHours;

    // Count components
    final componentsResponse = await supabase
        .from('components')
        .select('id')
        .eq('bike_id', bike.id)
        .eq('is_active', true);

    final componentCount = (componentsResponse as List).length;
    totalComponents += componentCount;

    // Count services completed
    final servicesResponse = await supabase
        .from('service_history')
        .select('id, action_type, created_at')
        .eq('bike_id', bike.id)
        .order('created_at', ascending: false);

    final services = servicesResponse as List;
    final bikeServicesCompleted =
        services.where((s) => s['action_type'] == 'service').length;
    final bikeComponentsReplaced =
        services.where((s) => s['action_type'] == 'replace').length;

    totalServicesCompleted += bikeServicesCompleted;
    totalComponentsReplaced += bikeComponentsReplaced;

    DateTime? lastService;
    if (services.isNotEmpty) {
      lastService = DateTime.tryParse(services.first['created_at'] as String);
    }

    // Calculate this month's activity from rides
    final now = DateTime.now();
    final monthStart = DateTime(now.year, now.month, 1);

    final ridesResponse = await supabase
        .from('rides')
        .select('distance_km, duration_hours')
        .eq('bike_id', bike.id)
        .gte('ride_date', monthStart.toIso8601String());

    double distanceThisMonth = 0;
    double hoursThisMonth = 0;

    for (final ride in ridesResponse as List) {
      distanceThisMonth += (ride['distance_km'] as num?)?.toDouble() ?? 0;
      hoursThisMonth += (ride['duration_hours'] as num?)?.toDouble() ?? 0;
    }

    bikeStatsMap[bike.id] = BikeStats(
      bike: bike,
      componentCount: componentCount,
      avgWearPercentage: 0, // Would need to calculate from wear
      servicesCompleted: bikeServicesCompleted,
      componentsReplaced: bikeComponentsReplaced,
      lastService: lastService,
      distanceThisMonth: distanceThisMonth,
      hoursThisMonth: hoursThisMonth,
    );
  }

  return UserStats(
    totalBikes: bikes.length,
    totalComponents: totalComponents,
    totalDistanceKm: totalDistanceKm,
    totalHours: totalHours,
    servicesCompleted: totalServicesCompleted,
    componentsReplaced: totalComponentsReplaced,
    bikeStats: bikeStatsMap,
  );
}

/// Monthly distance data for charts
class MonthlyData {
  final String month;
  final double distance;
  final double hours;

  MonthlyData({
    required this.month,
    required this.distance,
    required this.hours,
  });
}

/// Provider for monthly riding data (last 6 months)
@riverpod
Future<List<MonthlyData>> monthlyRidingData(Ref ref) async {
  final supabase = Supabase.instance.client;
  final userId = supabase.auth.currentUser?.id;

  if (userId == null) return [];

  final now = DateTime.now();
  final data = <MonthlyData>[];

  // Get bike IDs for this user
  final bikesResponse = await supabase
      .from('bikes')
      .select('id')
      .eq('user_id', userId);

  final bikeIds = (bikesResponse as List).map((b) => b['id'] as String).toList();

  if (bikeIds.isEmpty) return [];

  // Get last 6 months of data
  for (int i = 5; i >= 0; i--) {
    final monthDate = DateTime(now.year, now.month - i, 1);
    final nextMonth = DateTime(now.year, now.month - i + 1, 1);

    final monthName = _getMonthName(monthDate.month);

    final ridesResponse = await supabase
        .from('rides')
        .select('distance_km, duration_hours')
        .inFilter('bike_id', bikeIds)
        .gte('ride_date', monthDate.toIso8601String())
        .lt('ride_date', nextMonth.toIso8601String());

    double totalDistance = 0;
    double totalHours = 0;

    for (final ride in ridesResponse as List) {
      totalDistance += (ride['distance_km'] as num?)?.toDouble() ?? 0;
      totalHours += (ride['duration_hours'] as num?)?.toDouble() ?? 0;
    }

    data.add(MonthlyData(
      month: monthName,
      distance: totalDistance,
      hours: totalHours,
    ));
  }

  return data;
}

String _getMonthName(int month) {
  const months = [
    'Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun',
    'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec'
  ];
  return months[(month - 1) % 12];
}
