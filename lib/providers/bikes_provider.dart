import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../data/models/bike_model.dart';
import '../data/repositories/bike_repository.dart';

part 'bikes_provider.g.dart';

/// Provider for the list of bikes
@riverpod
class BikesNotifier extends _$BikesNotifier {
  @override
  Future<List<BikeModel>> build() async {
    return _fetchBikes();
  }

  Future<List<BikeModel>> _fetchBikes() async {
    final repository = ref.read(bikeRepositoryProvider);
    return repository.getBikes();
  }

  /// Refresh the bikes list
  Future<void> refresh() async {
    state = const AsyncLoading();
    state = await AsyncValue.guard(() => _fetchBikes());
  }

  /// Add a new bike
  Future<BikeModel> addBike({
    required String name,
    required String bikeType,
    String? stravaGearId,
  }) async {
    final repository = ref.read(bikeRepositoryProvider);
    final bike = await repository.createBike(
      name: name,
      bikeType: bikeType,
      stravaGearId: stravaGearId,
    );

    // Update the list
    state = await AsyncValue.guard(() => _fetchBikes());

    return bike;
  }

  /// Update an existing bike
  Future<void> updateBike({
    required String id,
    String? name,
    String? bikeType,
  }) async {
    final repository = ref.read(bikeRepositoryProvider);
    await repository.updateBike(
      id: id,
      name: name,
      bikeType: bikeType,
    );

    // Update the list
    state = await AsyncValue.guard(() => _fetchBikes());
  }

  /// Delete a bike
  Future<void> deleteBike(String id) async {
    final repository = ref.read(bikeRepositoryProvider);
    await repository.deleteBike(id);

    // Update the list
    state = await AsyncValue.guard(() => _fetchBikes());
  }
}

/// Provider for a single bike by ID
@riverpod
Future<BikeModel?> bikeById(Ref ref, String bikeId) async {
  final repository = ref.watch(bikeRepositoryProvider);
  return repository.getBikeById(bikeId);
}
