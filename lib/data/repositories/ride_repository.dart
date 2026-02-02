import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import '../datasources/supabase_datasource.dart';
import '../models/ride_model.dart';

/// Provider for ride repository
final rideRepositoryProvider = Provider<RideRepository>((ref) {
  return RideRepository(ref.watch(supabaseClientProvider));
});

/// Repository for ride (manual logging) operations
class RideRepository {
  final SupabaseClient _supabase;

  RideRepository(this._supabase);

  /// Get all rides for a bike
  Future<List<RideModel>> getRidesForBike(String bikeId) async {
    final response = await _supabase
        .from(SupabaseTables.rides)
        .select()
        .eq('bike_id', bikeId)
        .order('ride_date', ascending: false);

    return (response as List)
        .map((json) => RideModel.fromJson(json))
        .toList();
  }

  /// Get recent rides for a bike (last N)
  Future<List<RideModel>> getRecentRides(String bikeId, {int limit = 10}) async {
    final response = await _supabase
        .from(SupabaseTables.rides)
        .select()
        .eq('bike_id', bikeId)
        .order('ride_date', ascending: false)
        .limit(limit);

    return (response as List)
        .map((json) => RideModel.fromJson(json))
        .toList();
  }

  /// Create a new manual ride entry
  /// Note: The database trigger will automatically update bike totals
  Future<RideModel> createRide({
    required String bikeId,
    required DateTime rideDate,
    required double distanceKm,
    required double durationHours,
    String? title,
    String? notes,
  }) async {
    final response = await _supabase
        .from(SupabaseTables.rides)
        .insert({
          'bike_id': bikeId,
          'ride_date': rideDate.toIso8601String().split('T')[0],
          'distance_km': distanceKm,
          'duration_hours': durationHours,
          'title': title,
          'notes': notes,
          'is_from_strava': false,
        })
        .select()
        .single();

    return RideModel.fromJson(response);
  }

  /// Create a ride from Strava activity
  Future<RideModel> createStravaRide({
    required String bikeId,
    required DateTime rideDate,
    required double distanceKm,
    required double durationHours,
    required int stravaActivityId,
    String? title,
  }) async {
    final response = await _supabase
        .from(SupabaseTables.rides)
        .insert({
          'bike_id': bikeId,
          'ride_date': rideDate.toIso8601String().split('T')[0],
          'distance_km': distanceKm,
          'duration_hours': durationHours,
          'title': title,
          'is_from_strava': true,
          'strava_activity_id': stravaActivityId,
        })
        .select()
        .single();

    return RideModel.fromJson(response);
  }

  /// Update a ride
  Future<RideModel> updateRide({
    required String id,
    DateTime? rideDate,
    double? distanceKm,
    double? durationHours,
    String? title,
    String? notes,
  }) async {
    final updates = <String, dynamic>{};
    if (rideDate != null) {
      updates['ride_date'] = rideDate.toIso8601String().split('T')[0];
    }
    if (distanceKm != null) updates['distance_km'] = distanceKm;
    if (durationHours != null) updates['duration_hours'] = durationHours;
    if (title != null) updates['title'] = title;
    if (notes != null) updates['notes'] = notes;

    final response = await _supabase
        .from(SupabaseTables.rides)
        .update(updates)
        .eq('id', id)
        .select()
        .single();

    return RideModel.fromJson(response);
  }

  /// Delete a ride
  Future<void> deleteRide(String id) async {
    await _supabase.from(SupabaseTables.rides).delete().eq('id', id);
  }

  /// Check if a Strava activity has already been synced
  Future<bool> isStravaSynced(int stravaActivityId) async {
    final response = await _supabase
        .from(SupabaseTables.rides)
        .select('id')
        .eq('strava_activity_id', stravaActivityId)
        .maybeSingle();

    return response != null;
  }
}
