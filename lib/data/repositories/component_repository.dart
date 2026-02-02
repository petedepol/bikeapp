import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import '../datasources/supabase_datasource.dart';
import '../models/component_model.dart';
import '../../core/constants/component_defaults.dart';

/// Provider for component repository
final componentRepositoryProvider = Provider<ComponentRepository>((ref) {
  return ComponentRepository(ref.watch(supabaseClientProvider));
});

/// Repository for component CRUD operations
class ComponentRepository {
  final SupabaseClient _supabase;

  ComponentRepository(this._supabase);

  /// Get all components for a bike
  Future<List<ComponentModel>> getComponentsForBike(String bikeId) async {
    final response = await _supabase
        .from(SupabaseTables.components)
        .select()
        .eq('bike_id', bikeId)
        .order('created_at', ascending: true);

    return (response as List)
        .map((json) => ComponentModel.fromJson(json))
        .toList();
  }

  /// Get a single component by ID
  Future<ComponentModel?> getComponentById(String id) async {
    final response = await _supabase
        .from(SupabaseTables.components)
        .select()
        .eq('id', id)
        .maybeSingle();

    if (response == null) return null;
    return ComponentModel.fromJson(response);
  }

  /// Create a new component
  Future<ComponentModel> createComponent({
    required String bikeId,
    required String name,
    required ComponentType componentType,
    String? brand,
    String? model,
    double installedAtKm = 0,
    double installedAtHours = 0,
    String? notes,
  }) async {
    final response = await _supabase
        .from(SupabaseTables.components)
        .insert({
          'bike_id': bikeId,
          'name': name,
          'component_type': componentType.value,
          'brand': brand,
          'model': model,
          'installed_date': DateTime.now().toIso8601String().split('T')[0],
          'installed_at_km': installedAtKm,
          'installed_at_hours': installedAtHours,
          'notes': notes,
        })
        .select()
        .single();

    return ComponentModel.fromJson(response);
  }

  /// Update an existing component
  Future<ComponentModel> updateComponent({
    required String id,
    String? name,
    String? brand,
    String? model,
    String? notes,
  }) async {
    final updates = <String, dynamic>{};
    if (name != null) updates['name'] = name;
    if (brand != null) updates['brand'] = brand;
    if (model != null) updates['model'] = model;
    if (notes != null) updates['notes'] = notes;

    final response = await _supabase
        .from(SupabaseTables.components)
        .update(updates)
        .eq('id', id)
        .select()
        .single();

    return ComponentModel.fromJson(response);
  }

  /// Delete a component
  Future<void> deleteComponent(String id) async {
    await _supabase.from(SupabaseTables.components).delete().eq('id', id);
  }

  /// Reset component installation (after replacement)
  Future<ComponentModel> resetComponent({
    required String id,
    required double currentBikeKm,
    required double currentBikeHours,
  }) async {
    final response = await _supabase
        .from(SupabaseTables.components)
        .update({
          'installed_date': DateTime.now().toIso8601String().split('T')[0],
          'installed_at_km': currentBikeKm,
          'installed_at_hours': currentBikeHours,
        })
        .eq('id', id)
        .select()
        .single();

    return ComponentModel.fromJson(response);
  }
}
