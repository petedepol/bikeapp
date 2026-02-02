import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../data/models/component_model.dart';
import '../data/models/service_interval_model.dart';
import '../data/models/service_history_model.dart';
import '../data/repositories/component_repository.dart';
import '../data/repositories/service_repository.dart';
import '../core/constants/component_defaults.dart';

part 'components_provider.g.dart';

/// Provider for components of a specific bike
@riverpod
class ComponentsNotifier extends _$ComponentsNotifier {
  late String _bikeId;

  @override
  Future<List<ComponentModel>> build(String bikeId) async {
    _bikeId = bikeId;
    return _fetchComponents();
  }

  Future<List<ComponentModel>> _fetchComponents() async {
    final repository = ref.read(componentRepositoryProvider);
    return repository.getComponentsForBike(_bikeId);
  }

  /// Refresh the components list
  Future<void> refresh() async {
    state = const AsyncLoading();
    state = await AsyncValue.guard(() => _fetchComponents());
  }

  /// Add a new component with default or custom service interval
  Future<ComponentModel> addComponent({
    required String name,
    required ComponentType componentType,
    String? brand,
    String? model,
    double installedAtKm = 0,
    double installedAtHours = 0,
    String? notes,
    int? customIntervalValue,
  }) async {
    final componentRepo = ref.read(componentRepositoryProvider);
    final serviceRepo = ref.read(serviceRepositoryProvider);

    // Create the component
    final component = await componentRepo.createComponent(
      bikeId: _bikeId,
      name: name,
      componentType: componentType,
      brand: brand,
      model: model,
      installedAtKm: installedAtKm,
      installedAtHours: installedAtHours,
      notes: notes,
    );

    // Create the service interval for this component type
    final defaults = ComponentDefaults.getDefault(componentType);
    await serviceRepo.createServiceInterval(
      componentId: component.id,
      name: defaults.displayName,
      intervalType: defaults.intervalType,
      intervalValue: customIntervalValue ?? defaults.intervalValue,
    );

    // Refresh the list
    state = await AsyncValue.guard(() => _fetchComponents());

    return component;
  }

  /// Delete a component
  Future<void> deleteComponent(String componentId) async {
    final repository = ref.read(componentRepositoryProvider);
    await repository.deleteComponent(componentId);

    // Refresh the list
    state = await AsyncValue.guard(() => _fetchComponents());
  }
}

/// Provider for a single component with its service interval
@riverpod
Future<ComponentWithInterval?> componentWithInterval(
  Ref ref,
  String componentId,
) async {
  final componentRepo = ref.watch(componentRepositoryProvider);
  final serviceRepo = ref.watch(serviceRepositoryProvider);

  final component = await componentRepo.getComponentById(componentId);
  if (component == null) return null;

  final interval = await serviceRepo.getServiceInterval(componentId);

  return ComponentWithInterval(
    component: component,
    interval: interval,
  );
}

/// Provider for service history of a component
@riverpod
Future<List<ServiceHistoryModel>> serviceHistory(
  Ref ref,
  String componentId,
) async {
  final repository = ref.watch(serviceRepositoryProvider);
  return repository.getServiceHistory(componentId);
}

/// Combined model for component with its service interval
class ComponentWithInterval {
  final ComponentModel component;
  final ServiceIntervalModel? interval;

  ComponentWithInterval({
    required this.component,
    this.interval,
  });
}

/// Service actions notifier for marking components as serviced/replaced
@riverpod
class ServiceActions extends _$ServiceActions {
  @override
  FutureOr<void> build() {}

  /// Mark a component as serviced
  Future<void> markServiced({
    required String componentId,
    required String intervalId,
    required double atKm,
    required double atHours,
    String? notes,
    double? cost,
  }) async {
    state = const AsyncLoading();
    state = await AsyncValue.guard(() async {
      final repository = ref.read(serviceRepositoryProvider);
      await repository.markServiced(
        intervalId: intervalId,
        componentId: componentId,
        atKm: atKm,
        atHours: atHours,
        notes: notes,
        cost: cost,
      );
    });
  }

  /// Mark a component as replaced
  Future<void> markReplaced({
    required String componentId,
    required String intervalId,
    required double atKm,
    required double atHours,
    required double newInstalledAtKm,
    required double newInstalledAtHours,
    String? notes,
    double? cost,
  }) async {
    state = const AsyncLoading();
    state = await AsyncValue.guard(() async {
      final serviceRepo = ref.read(serviceRepositoryProvider);
      final componentRepo = ref.read(componentRepositoryProvider);

      // Record the replacement in history
      await serviceRepo.markReplaced(
        intervalId: intervalId,
        componentId: componentId,
        atKm: atKm,
        atHours: atHours,
        notes: notes,
        cost: cost,
      );

      // Reset the component's installation point
      await componentRepo.resetComponent(
        id: componentId,
        currentBikeKm: newInstalledAtKm,
        currentBikeHours: newInstalledAtHours,
      );
    });
  }
}
