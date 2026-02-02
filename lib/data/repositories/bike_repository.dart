import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import '../datasources/supabase_datasource.dart';
import '../models/bike_model.dart';

/// Provider for bike repository
final bikeRepositoryProvider = Provider<BikeRepository>((ref) {
  return BikeRepository(ref.watch(supabaseClientProvider));
});

/// Repository for bike CRUD operations
class BikeRepository {
  final SupabaseClient _supabase;

  BikeRepository(this._supabase);

  /// Get all bikes for the current user
  Future<List<BikeModel>> getBikes() async {
    final userId = _supabase.auth.currentUser?.id;
    if (userId == null) return [];

    final response = await _supabase
        .from(SupabaseTables.bikes)
        .select()
        .eq('user_id', userId)
        .order('created_at', ascending: false);

    return (response as List)
        .map((json) => BikeModel.fromJson(json))
        .toList();
  }

  /// Get a single bike by ID
  Future<BikeModel?> getBikeById(String id) async {
    final response = await _supabase
        .from(SupabaseTables.bikes)
        .select()
        .eq('id', id)
        .maybeSingle();

    if (response == null) return null;
    return BikeModel.fromJson(response);
  }

  /// Create a new bike
  Future<BikeModel> createBike({
    required String name,
    required String bikeType,
    String? stravaGearId,
  }) async {
    final userId = _supabase.auth.currentUser?.id;
    if (userId == null) {
      throw Exception('User not authenticated');
    }

    final response = await _supabase
        .from(SupabaseTables.bikes)
        .insert({
          'user_id': userId,
          'name': name,
          'bike_type': bikeType,
          'strava_gear_id': stravaGearId,
          'total_distance_km': 0,
          'total_hours': 0,
        })
        .select()
        .single();

    return BikeModel.fromJson(response);
  }

  /// Update an existing bike
  Future<BikeModel> updateBike({
    required String id,
    String? name,
    String? bikeType,
    String? stravaGearId,
    double? totalDistanceKm,
    double? totalHours,
    bool? isPrimary,
  }) async {
    final updates = <String, dynamic>{};
    if (name != null) updates['name'] = name;
    if (bikeType != null) updates['bike_type'] = bikeType;
    if (stravaGearId != null) updates['strava_gear_id'] = stravaGearId;
    if (totalDistanceKm != null) updates['total_distance_km'] = totalDistanceKm;
    if (totalHours != null) updates['total_hours'] = totalHours;
    if (isPrimary != null) updates['is_primary'] = isPrimary;

    final response = await _supabase
        .from(SupabaseTables.bikes)
        .update(updates)
        .eq('id', id)
        .select()
        .single();

    return BikeModel.fromJson(response);
  }

  /// Delete a bike
  Future<void> deleteBike(String id) async {
    await _supabase.from(SupabaseTables.bikes).delete().eq('id', id);
  }

  /// Update bike totals (called after ride sync or manual entry)
  Future<void> updateBikeTotals({
    required String bikeId,
    required double totalDistanceKm,
    required double totalHours,
  }) async {
    await _supabase.from(SupabaseTables.bikes).update({
      'total_distance_km': totalDistanceKm,
      'total_hours': totalHours,
    }).eq('id', bikeId);
  }
}
