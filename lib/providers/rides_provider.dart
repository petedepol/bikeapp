import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../data/models/ride_model.dart';
import '../data/repositories/ride_repository.dart';
import 'bikes_provider.dart';

part 'rides_provider.g.dart';

/// Provider for rides of a specific bike
@riverpod
class RidesNotifier extends _$RidesNotifier {
  late String _bikeId;

  @override
  Future<List<RideModel>> build(String bikeId) async {
    _bikeId = bikeId;
    return _fetchRides();
  }

  Future<List<RideModel>> _fetchRides() async {
    final repository = ref.read(rideRepositoryProvider);
    return repository.getRidesForBike(_bikeId);
  }

  /// Refresh the rides list
  Future<void> refresh() async {
    state = const AsyncLoading();
    state = await AsyncValue.guard(() => _fetchRides());
  }

  /// Add a new manual ride
  Future<RideModel> addRide({
    required DateTime rideDate,
    required double distanceKm,
    required double durationHours,
    String? title,
    String? notes,
  }) async {
    final repository = ref.read(rideRepositoryProvider);

    final ride = await repository.createRide(
      bikeId: _bikeId,
      rideDate: rideDate,
      distanceKm: distanceKm,
      durationHours: durationHours,
      title: title,
      notes: notes,
    );

    // Refresh rides list
    state = await AsyncValue.guard(() => _fetchRides());

    // Invalidate bike data to refresh totals (trigger handles the update)
    ref.invalidate(bikesNotifierProvider);
    ref.invalidate(bikeByIdProvider(_bikeId));

    return ride;
  }

  /// Delete a ride
  Future<void> deleteRide(String rideId) async {
    final repository = ref.read(rideRepositoryProvider);
    await repository.deleteRide(rideId);

    // Refresh rides list
    state = await AsyncValue.guard(() => _fetchRides());

    // Invalidate bike data to refresh totals
    ref.invalidate(bikesNotifierProvider);
    ref.invalidate(bikeByIdProvider(_bikeId));
  }
}

/// Provider for recent rides of a bike
@riverpod
Future<List<RideModel>> recentRides(
  Ref ref,
  String bikeId, {
  int limit = 5,
}) async {
  final repository = ref.watch(rideRepositoryProvider);
  return repository.getRecentRides(bikeId, limit: limit);
}
