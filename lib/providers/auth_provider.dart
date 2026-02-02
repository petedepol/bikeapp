import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import '../data/datasources/supabase_datasource.dart';

part 'auth_provider.g.dart';

/// Stream provider for auth state changes
@riverpod
Stream<User?> authState(Ref ref) {
  final supabase = ref.watch(supabaseClientProvider);
  return supabase.auth.onAuthStateChange.map((event) => event.session?.user);
}

/// Provider for current user
@riverpod
User? currentUser(Ref ref) {
  final supabase = ref.watch(supabaseClientProvider);
  return supabase.auth.currentUser;
}

/// Auth notifier for handling auth operations
@riverpod
class AuthNotifier extends _$AuthNotifier {
  @override
  FutureOr<void> build() {}

  SupabaseClient get _supabase => ref.read(supabaseClientProvider);

  /// Sign in with email and password
  Future<void> signInWithEmail({
    required String email,
    required String password,
  }) async {
    state = const AsyncLoading();
    state = await AsyncValue.guard(() async {
      await _supabase.auth.signInWithPassword(
        email: email,
        password: password,
      );
    });
  }

  /// Sign up with email and password
  Future<void> signUpWithEmail({
    required String email,
    required String password,
  }) async {
    state = const AsyncLoading();
    state = await AsyncValue.guard(() async {
      await _supabase.auth.signUp(
        email: email,
        password: password,
      );
    });
  }

  /// Sign in with magic link (passwordless)
  Future<void> signInWithMagicLink({required String email}) async {
    state = const AsyncLoading();
    state = await AsyncValue.guard(() async {
      await _supabase.auth.signInWithOtp(
        email: email,
        emailRedirectTo: 'biketracker://login-callback',
      );
    });
  }

  /// Sign in with Apple
  Future<void> signInWithApple() async {
    state = const AsyncLoading();
    state = await AsyncValue.guard(() async {
      await _supabase.auth.signInWithOAuth(
        OAuthProvider.apple,
        redirectTo: 'biketracker://login-callback',
      );
    });
  }

  /// Sign in with Google
  Future<void> signInWithGoogle() async {
    state = const AsyncLoading();
    state = await AsyncValue.guard(() async {
      await _supabase.auth.signInWithOAuth(
        OAuthProvider.google,
        redirectTo: 'biketracker://login-callback',
      );
    });
  }

  /// Sign out
  Future<void> signOut() async {
    state = const AsyncLoading();
    state = await AsyncValue.guard(() async {
      await _supabase.auth.signOut();
    });
  }

  /// Reset password
  Future<void> resetPassword({required String email}) async {
    state = const AsyncLoading();
    state = await AsyncValue.guard(() async {
      await _supabase.auth.resetPasswordForEmail(email);
    });
  }
}
