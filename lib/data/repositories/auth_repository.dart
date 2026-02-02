import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import '../datasources/supabase_datasource.dart';
import '../models/user_model.dart';

/// Provider for auth repository
final authRepositoryProvider = Provider<AuthRepository>((ref) {
  return AuthRepository(ref.watch(supabaseClientProvider));
});

/// Repository for auth-related operations
class AuthRepository {
  final SupabaseClient _supabase;

  AuthRepository(this._supabase);

  /// Get the current user's profile
  Future<UserModel?> getCurrentUserProfile() async {
    final user = _supabase.auth.currentUser;
    if (user == null) return null;

    final response = await _supabase
        .from(SupabaseTables.profiles)
        .select()
        .eq('id', user.id)
        .maybeSingle();

    if (response == null) return null;
    return UserModel.fromJson(response);
  }

  /// Update user profile
  Future<UserModel> updateProfile(UserModel profile) async {
    final response = await _supabase
        .from(SupabaseTables.profiles)
        .update(profile.toJson()..remove('id')..remove('created_at'))
        .eq('id', profile.id)
        .select()
        .single();

    return UserModel.fromJson(response);
  }

  /// Check if user has completed onboarding (has at least one bike)
  Future<bool> hasCompletedOnboarding() async {
    final user = _supabase.auth.currentUser;
    if (user == null) return false;

    final response = await _supabase
        .from(SupabaseTables.bikes)
        .select('id')
        .eq('user_id', user.id)
        .limit(1);

    return (response as List).isNotEmpty;
  }
}
