import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/constants/app_constants.dart';

/// Provider for Supabase client
final supabaseClientProvider = Provider<SupabaseClient>((ref) {
  return Supabase.instance.client;
});

/// Initialize Supabase - call this in main.dart
Future<void> initializeSupabase() async {
  await Supabase.initialize(
    url: AppConstants.supabaseUrl,
    anonKey: AppConstants.supabaseAnonKey,
    authOptions: const FlutterAuthClientOptions(
      authFlowType: AuthFlowType.pkce,
    ),
    realtimeClientOptions: const RealtimeClientOptions(
      logLevel: RealtimeLogLevel.info,
    ),
  );
}

/// Supabase table names
class SupabaseTables {
  SupabaseTables._();

  static const String profiles = 'profiles';
  static const String bikes = 'bikes';
  static const String components = 'components';
  static const String serviceIntervals = 'service_intervals';
  static const String serviceHistory = 'service_history';
  static const String defaultIntervals = 'default_intervals';
  static const String rides = 'rides';
}
