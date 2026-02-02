import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'ai_disclaimer_provider.g.dart';

const _disclaimerSeenKey = 'ai_disclaimer_seen';

/// Provider for checking and setting AI disclaimer status
@riverpod
class AIDisclaimerNotifier extends _$AIDisclaimerNotifier {
  final _storage = const FlutterSecureStorage();

  @override
  Future<bool> build() async {
    // Check if disclaimer has been seen
    final seen = await _storage.read(key: _disclaimerSeenKey);
    return seen == 'true';
  }

  /// Mark the disclaimer as seen
  Future<void> markSeen() async {
    await _storage.write(key: _disclaimerSeenKey, value: 'true');
    state = const AsyncData(true);
  }

  /// Reset (for testing purposes)
  Future<void> reset() async {
    await _storage.delete(key: _disclaimerSeenKey);
    state = const AsyncData(false);
  }
}
