import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import '../datasources/supabase_datasource.dart';
import '../models/service_interval_model.dart';
import '../models/service_history_model.dart';
import '../../core/constants/component_defaults.dart';

/// Provider for service repository
final serviceRepositoryProvider = Provider<ServiceRepository>((ref) {
  return ServiceRepository(ref.watch(supabaseClientProvider));
});

/// Repository for service intervals and history
class ServiceRepository {
  final SupabaseClient _supabase;

  ServiceRepository(this._supabase);

  // ==================== Service Intervals ====================

  /// Get service interval for a component
  Future<ServiceIntervalModel?> getServiceInterval(String componentId) async {
    final response = await _supabase
        .from(SupabaseTables.serviceIntervals)
        .select()
        .eq('component_id', componentId)
        .maybeSingle();

    if (response == null) return null;
    return ServiceIntervalModel.fromJson(response);
  }

  /// Create a service interval for a component
  Future<ServiceIntervalModel> createServiceInterval({
    required String componentId,
    required String name,
    required IntervalType intervalType,
    required int intervalValue,
    bool isCustom = false,
  }) async {
    final response = await _supabase
        .from(SupabaseTables.serviceIntervals)
        .insert({
          'component_id': componentId,
          'name': name,
          'interval_type': intervalType.value,
          'interval_value': intervalValue,
          'is_custom': isCustom,
        })
        .select()
        .single();

    return ServiceIntervalModel.fromJson(response);
  }

  /// Update service interval values
  Future<ServiceIntervalModel> updateServiceInterval({
    required String id,
    int? intervalValue,
    IntervalType? intervalType,
  }) async {
    final updates = <String, dynamic>{};
    if (intervalValue != null) updates['interval_value'] = intervalValue;
    if (intervalType != null) updates['interval_type'] = intervalType.value;
    updates['is_custom'] = true;

    final response = await _supabase
        .from(SupabaseTables.serviceIntervals)
        .update(updates)
        .eq('id', id)
        .select()
        .single();

    return ServiceIntervalModel.fromJson(response);
  }

  /// Mark component as serviced - updates the interval's last serviced fields
  Future<ServiceIntervalModel> markServiced({
    required String intervalId,
    required double atKm,
    required double atHours,
    String? notes,
    double? cost,
    required String componentId,
  }) async {
    // Update the service interval
    final intervalResponse = await _supabase
        .from(SupabaseTables.serviceIntervals)
        .update({
          'last_serviced_date': DateTime.now().toIso8601String().split('T')[0],
          'last_serviced_at_km': atKm,
          'last_serviced_at_hours': atHours,
        })
        .eq('id', intervalId)
        .select()
        .single();

    // Create history entry
    await _supabase.from(SupabaseTables.serviceHistory).insert({
      'component_id': componentId,
      'service_interval_id': intervalId,
      'action': 'serviced',
      'action_date': DateTime.now().toIso8601String().split('T')[0],
      'at_km': atKm,
      'at_hours': atHours,
      'notes': notes,
      'cost': cost,
    });

    return ServiceIntervalModel.fromJson(intervalResponse);
  }

  /// Mark component as replaced - resets interval and creates history
  Future<void> markReplaced({
    required String intervalId,
    required String componentId,
    required double atKm,
    required double atHours,
    String? notes,
    double? cost,
  }) async {
    // Reset the service interval
    await _supabase.from(SupabaseTables.serviceIntervals).update({
      'last_serviced_date': null,
      'last_serviced_at_km': null,
      'last_serviced_at_hours': null,
    }).eq('id', intervalId);

    // Create history entry
    await _supabase.from(SupabaseTables.serviceHistory).insert({
      'component_id': componentId,
      'service_interval_id': intervalId,
      'action': 'replaced',
      'action_date': DateTime.now().toIso8601String().split('T')[0],
      'at_km': atKm,
      'at_hours': atHours,
      'notes': notes,
      'cost': cost,
    });
  }

  // ==================== Service History ====================

  /// Get service history for a component
  Future<List<ServiceHistoryModel>> getServiceHistory(String componentId) async {
    final response = await _supabase
        .from(SupabaseTables.serviceHistory)
        .select()
        .eq('component_id', componentId)
        .order('action_date', ascending: false);

    return (response as List)
        .map((json) => ServiceHistoryModel.fromJson(json))
        .toList();
  }

  /// Get all service history for a user (across all bikes)
  Future<List<ServiceHistoryModel>> getAllServiceHistory() async {
    // This requires a more complex query joining through components -> bikes
    // For now, we'll get all accessible history (RLS will filter)
    final response = await _supabase
        .from(SupabaseTables.serviceHistory)
        .select()
        .order('action_date', ascending: false)
        .limit(50);

    return (response as List)
        .map((json) => ServiceHistoryModel.fromJson(json))
        .toList();
  }
}
