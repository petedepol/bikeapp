import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import '../services/strava_auth_service.dart';
import '../services/strava_api_service.dart';
import '../models/bike_model.dart';

part 'strava_repository.g.dart';

/// Repository for Strava-related data operations
class StravaRepository {
  final SupabaseClient _supabase;
  final StravaAuthService _authService;
  final StravaApiService _apiService;

  StravaRepository({
    required SupabaseClient supabase,
    required StravaAuthService authService,
    required StravaApiService apiService,
  })  : _supabase = supabase,
        _authService = authService,
        _apiService = apiService;

  /// Check if connected to Strava
  Future<bool> isConnected() => _authService.isConnected();

  /// Start OAuth authorization flow
  Future<void> authorize() => _authService.authorize();

  /// Handle OAuth callback
  Future<StravaTokenResponse> handleCallback(String code) =>
      _authService.handleCallback(code);

  /// Disconnect from Strava
  Future<void> disconnect() async {
    // Clear Strava gear IDs from all bikes
    final userId = _supabase.auth.currentUser?.id;
    if (userId != null) {
      await _supabase
          .from('bikes')
          .update({'strava_gear_id': null})
          .eq('user_id', userId);
    }

    await _authService.disconnect();
  }

  /// Get athlete profile from Strava
  Future<StravaAthleteProfile> getAthleteProfile() =>
      _apiService.getAthlete();

  /// Get bikes from Strava
  Future<List<StravaGear>> getStravaBikes() => _apiService.getGear();

  /// Link a Strava bike to an app bike
  Future<void> linkBike({
    required String bikeId,
    required String stravaGearId,
  }) async {
    await _supabase
        .from('bikes')
        .update({'strava_gear_id': stravaGearId})
        .eq('id', bikeId);
  }

  /// Unlink a Strava bike from an app bike
  Future<void> unlinkBike(String bikeId) async {
    await _supabase
        .from('bikes')
        .update({'strava_gear_id': null})
        .eq('id', bikeId);
  }

  /// Get bikes that are linked to Strava
  Future<List<BikeModel>> getLinkedBikes() async {
    final userId = _supabase.auth.currentUser?.id;
    if (userId == null) return [];

    final response = await _supabase
        .from('bikes')
        .select()
        .eq('user_id', userId)
        .not('strava_gear_id', 'is', null)
        .order('name');

    return (response as List)
        .map((e) => BikeModel.fromJson(e as Map<String, dynamic>))
        .toList();
  }

  /// Sync activities from Strava and update bike totals
  Future<StravaSyncResult> syncActivities() async {
    final connected = await isConnected();
    if (!connected) {
      throw StravaApiException('Not connected to Strava');
    }

    // Get last sync time, default to 30 days ago
    final lastSync = await _authService.getLastSync() ??
        DateTime.now().subtract(const Duration(days: 30));

    debugPrint('Syncing Strava activities since: $lastSync');

    // Get bike activities since last sync
    final activities = await _apiService.getBikeActivitiesSince(lastSync);
    debugPrint('Found ${activities.length} bike activities');

    if (activities.isEmpty) {
      await _authService.setLastSync(DateTime.now());
      return StravaSyncResult(
        activitiesProcessed: 0,
        bikesUpdated: 0,
      );
    }

    // Get linked bikes
    final linkedBikes = await getLinkedBikes();
    final bikesByStravaId = {
      for (final bike in linkedBikes)
        if (bike.stravaGearId != null) bike.stravaGearId!: bike,
    };

    // Group activities by gear (bike)
    final activitiesByGear = <String, List<StravaActivity>>{};
    for (final activity in activities) {
      if (activity.gearId != null) {
        activitiesByGear.putIfAbsent(activity.gearId!, () => []);
        activitiesByGear[activity.gearId!]!.add(activity);
      }
    }

    // Update each linked bike
    int bikesUpdated = 0;
    for (final entry in activitiesByGear.entries) {
      final stravaGearId = entry.key;
      final bikeActivities = entry.value;

      final bike = bikesByStravaId[stravaGearId];
      if (bike == null) continue; // Not linked

      // Calculate totals from activities
      double totalDistanceKm = 0;
      double totalHours = 0;

      for (final activity in bikeActivities) {
        totalDistanceKm += activity.distanceKm;
        totalHours += activity.movingTimeHours;
      }

      // Update bike totals (add to existing)
      final newTotalKm = bike.totalDistanceKm + totalDistanceKm;
      final newTotalHours = bike.totalHours + totalHours;

      await _supabase.from('bikes').update({
        'total_distance_km': newTotalKm,
        'total_hours': newTotalHours,
        'updated_at': DateTime.now().toIso8601String(),
      }).eq('id', bike.id);

      debugPrint(
        'Updated bike ${bike.name}: +${totalDistanceKm.toStringAsFixed(1)} km, '
        '+${totalHours.toStringAsFixed(2)} hrs',
      );

      bikesUpdated++;
    }

    // Update last sync time
    await _authService.setLastSync(DateTime.now());

    return StravaSyncResult(
      activitiesProcessed: activities.length,
      bikesUpdated: bikesUpdated,
    );
  }

  /// Get the last sync timestamp
  Future<DateTime?> getLastSync() => _authService.getLastSync();

  /// Full sync - fetches total distance from Strava gear and updates bikes
  Future<StravaSyncResult> fullSync() async {
    final connected = await isConnected();
    if (!connected) {
      throw StravaApiException('Not connected to Strava');
    }

    // Get Strava bikes with total distance
    final stravaBikes = await getStravaBikes();
    final stravaByGearId = {for (final b in stravaBikes) b.id: b};

    // Get linked app bikes
    final linkedBikes = await getLinkedBikes();

    int bikesUpdated = 0;
    for (final bike in linkedBikes) {
      if (bike.stravaGearId == null) continue;

      final stravaBike = stravaByGearId[bike.stravaGearId];
      if (stravaBike == null) continue;

      // Update to Strava's total distance
      // Note: Strava doesn't track hours, so we keep existing hours
      if ((stravaBike.distanceKm - bike.totalDistanceKm).abs() > 0.1) {
        await _supabase.from('bikes').update({
          'total_distance_km': stravaBike.distanceKm,
          'updated_at': DateTime.now().toIso8601String(),
        }).eq('id', bike.id);

        debugPrint(
          'Full sync: Updated bike ${bike.name} to ${stravaBike.distanceKm.toStringAsFixed(1)} km',
        );

        bikesUpdated++;
      }
    }

    await _authService.setLastSync(DateTime.now());

    return StravaSyncResult(
      activitiesProcessed: 0,
      bikesUpdated: bikesUpdated,
      isFullSync: true,
    );
  }
}

/// Result of a Strava sync operation
class StravaSyncResult {
  final int activitiesProcessed;
  final int bikesUpdated;
  final bool isFullSync;

  StravaSyncResult({
    required this.activitiesProcessed,
    required this.bikesUpdated,
    this.isFullSync = false,
  });
}

/// Provider for StravaAuthService
@riverpod
StravaAuthService stravaAuthService(Ref ref) {
  return StravaAuthService();
}

/// Provider for StravaApiService
@riverpod
StravaApiService stravaApiService(Ref ref) {
  final authService = ref.watch(stravaAuthServiceProvider);
  return StravaApiService(authService: authService);
}

/// Provider for StravaRepository
@riverpod
StravaRepository stravaRepository(Ref ref) {
  final supabase = Supabase.instance.client;
  final authService = ref.watch(stravaAuthServiceProvider);
  final apiService = ref.watch(stravaApiServiceProvider);

  return StravaRepository(
    supabase: supabase,
    authService: authService,
    apiService: apiService,
  );
}
