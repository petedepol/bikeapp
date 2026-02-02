import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../data/repositories/strava_repository.dart';
import '../data/services/strava_api_service.dart';
import 'bikes_provider.dart';

part 'strava_provider.g.dart';

/// State for Strava connection
enum StravaConnectionState {
  unknown,
  disconnected,
  connecting,
  connected,
  error,
}

/// Strava connection status with optional athlete info
class StravaStatus {
  final StravaConnectionState state;
  final StravaAthleteProfile? athlete;
  final String? errorMessage;
  final DateTime? lastSync;

  const StravaStatus({
    required this.state,
    this.athlete,
    this.errorMessage,
    this.lastSync,
  });

  bool get isConnected => state == StravaConnectionState.connected;
  bool get isConnecting => state == StravaConnectionState.connecting;

  StravaStatus copyWith({
    StravaConnectionState? state,
    StravaAthleteProfile? athlete,
    String? errorMessage,
    DateTime? lastSync,
  }) {
    return StravaStatus(
      state: state ?? this.state,
      athlete: athlete ?? this.athlete,
      errorMessage: errorMessage,
      lastSync: lastSync ?? this.lastSync,
    );
  }
}

/// Provider for Strava connection status
@riverpod
class StravaNotifier extends _$StravaNotifier {
  @override
  Future<StravaStatus> build() async {
    final repository = ref.read(stravaRepositoryProvider);

    final isConnected = await repository.isConnected();
    if (!isConnected) {
      return const StravaStatus(state: StravaConnectionState.disconnected);
    }

    // Get athlete profile and last sync
    try {
      final athlete = await repository.getAthleteProfile();
      final lastSync = await repository.getLastSync();

      return StravaStatus(
        state: StravaConnectionState.connected,
        athlete: athlete,
        lastSync: lastSync,
      );
    } catch (e) {
      // Connected but couldn't fetch profile
      final lastSync = await repository.getLastSync();
      return StravaStatus(
        state: StravaConnectionState.connected,
        lastSync: lastSync,
      );
    }
  }

  /// Start Strava OAuth flow
  Future<void> connect() async {
    final repository = ref.read(stravaRepositoryProvider);

    state = AsyncData(
      state.valueOrNull?.copyWith(
            state: StravaConnectionState.connecting,
          ) ??
          const StravaStatus(state: StravaConnectionState.connecting),
    );

    try {
      await repository.authorize();
      // The actual connection will be completed via deep link callback
    } catch (e) {
      state = AsyncData(
        StravaStatus(
          state: StravaConnectionState.error,
          errorMessage: e.toString(),
        ),
      );
    }
  }

  /// Handle OAuth callback with authorization code
  Future<void> handleCallback(String code) async {
    final repository = ref.read(stravaRepositoryProvider);

    state = AsyncData(
      state.valueOrNull?.copyWith(
            state: StravaConnectionState.connecting,
          ) ??
          const StravaStatus(state: StravaConnectionState.connecting),
    );

    try {
      await repository.handleCallback(code);

      // Fetch athlete profile
      final athlete = await repository.getAthleteProfile();

      state = AsyncData(
        StravaStatus(
          state: StravaConnectionState.connected,
          athlete: athlete,
        ),
      );
    } catch (e) {
      state = AsyncData(
        StravaStatus(
          state: StravaConnectionState.error,
          errorMessage: e.toString(),
        ),
      );
    }
  }

  /// Disconnect from Strava
  Future<void> disconnect() async {
    final repository = ref.read(stravaRepositoryProvider);

    try {
      await repository.disconnect();

      state = const AsyncData(
        StravaStatus(state: StravaConnectionState.disconnected),
      );

      // Refresh bikes list as Strava links are cleared
      ref.invalidate(bikesNotifierProvider);
    } catch (e) {
      state = AsyncData(
        StravaStatus(
          state: StravaConnectionState.error,
          errorMessage: e.toString(),
        ),
      );
    }
  }

  /// Sync activities from Strava
  Future<StravaSyncResult> sync() async {
    final repository = ref.read(stravaRepositoryProvider);
    final result = await repository.syncActivities();

    // Update last sync time in state
    final lastSync = await repository.getLastSync();
    state = AsyncData(
      state.valueOrNull?.copyWith(lastSync: lastSync) ??
          StravaStatus(
            state: StravaConnectionState.connected,
            lastSync: lastSync,
          ),
    );

    // Refresh bikes to show updated totals
    ref.invalidate(bikesNotifierProvider);

    return result;
  }

  /// Full sync from Strava (updates totals to match Strava)
  Future<StravaSyncResult> fullSync() async {
    final repository = ref.read(stravaRepositoryProvider);
    final result = await repository.fullSync();

    // Update last sync time in state
    final lastSync = await repository.getLastSync();
    state = AsyncData(
      state.valueOrNull?.copyWith(lastSync: lastSync) ??
          StravaStatus(
            state: StravaConnectionState.connected,
            lastSync: lastSync,
          ),
    );

    // Refresh bikes to show updated totals
    ref.invalidate(bikesNotifierProvider);

    return result;
  }
}

/// Provider for Strava bikes (gear)
@riverpod
Future<List<StravaGear>> stravaBikes(Ref ref) async {
  final repository = ref.watch(stravaRepositoryProvider);

  final isConnected = await repository.isConnected();
  if (!isConnected) return [];

  return repository.getStravaBikes();
}

/// Provider for syncing state
@riverpod
class StravaSyncNotifier extends _$StravaSyncNotifier {
  @override
  AsyncValue<StravaSyncResult?> build() {
    return const AsyncData(null);
  }

  Future<void> sync() async {
    state = const AsyncLoading();

    try {
      final stravaNotifier = ref.read(stravaNotifierProvider.notifier);
      final result = await stravaNotifier.sync();
      state = AsyncData(result);
    } catch (e, st) {
      state = AsyncError(e, st);
    }
  }

  Future<void> fullSync() async {
    state = const AsyncLoading();

    try {
      final stravaNotifier = ref.read(stravaNotifierProvider.notifier);
      final result = await stravaNotifier.fullSync();
      state = AsyncData(result);
    } catch (e, st) {
      state = AsyncError(e, st);
    }
  }
}
