import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/constants/app_constants.dart';
import '../../../core/constants/component_defaults.dart';
import '../../../data/models/component_model.dart';
import '../../../providers/bikes_provider.dart';
import '../../../providers/components_provider.dart';
import '../../../data/repositories/service_repository.dart';
import '../../widgets/components/component_card.dart';

class BikeDetailScreen extends ConsumerWidget {
  final String bikeId;

  const BikeDetailScreen({super.key, required this.bikeId});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final bikeAsync = ref.watch(bikeByIdProvider(bikeId));
    final componentsAsync = ref.watch(componentsNotifierProvider(bikeId));

    return Scaffold(
      appBar: AppBar(
        title: bikeAsync.when(
          data: (bike) => Text(bike?.name ?? 'Bike'),
          loading: () => const Text('Loading...'),
          error: (_, __) => const Text('Error'),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.edit_outlined),
            onPressed: () => context.push('/home/bikes/$bikeId/edit'),
          ),
          PopupMenuButton<String>(
            onSelected: (value) async {
              if (value == 'delete') {
                final confirmed = await _showDeleteConfirmation(context);
                if (confirmed == true) {
                  await ref.read(bikesNotifierProvider.notifier).deleteBike(bikeId);
                  if (context.mounted) {
                    context.pop();
                  }
                }
              }
            },
            itemBuilder: (context) => [
              const PopupMenuItem(
                value: 'add_ride',
                child: ListTile(
                  leading: Icon(Icons.add_road),
                  title: Text('Log Ride'),
                  contentPadding: EdgeInsets.zero,
                ),
              ),
              const PopupMenuItem(
                value: 'delete',
                child: ListTile(
                  leading: Icon(Icons.delete_outline, color: AppColors.error),
                  title: Text('Delete Bike', style: TextStyle(color: AppColors.error)),
                  contentPadding: EdgeInsets.zero,
                ),
              ),
            ],
          ),
        ],
      ),
      body: bikeAsync.when(
        data: (bike) {
          if (bike == null) {
            return const Center(child: Text('Bike not found'));
          }

          return componentsAsync.when(
            data: (components) {
              return CustomScrollView(
                slivers: [
                  // Bike stats header
                  SliverToBoxAdapter(
                    child: _buildBikeHeader(context, bike.totalDistanceKm, bike.totalHours),
                  ),

                  // Quick actions
                  SliverToBoxAdapter(
                    child: _buildQuickActions(context, ref),
                  ),

                  // Components section header
                  SliverToBoxAdapter(
                    child: Padding(
                      padding: const EdgeInsets.fromLTRB(16, 24, 16, 12),
                      child: Row(
                        children: [
                          Text(
                            'Components',
                            style: Theme.of(context).textTheme.titleMedium,
                          ),
                          const Spacer(),
                          Text(
                            '${components.length} tracked',
                            style: Theme.of(context).textTheme.bodySmall?.copyWith(
                              color: AppColors.textSecondary,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),

                  // Components list or empty state
                  if (components.isEmpty)
                    SliverToBoxAdapter(
                      child: _buildEmptyComponents(context),
                    )
                  else
                    SliverToBoxAdapter(
                      child: _buildComponentsByCategory(
                        context,
                        ref,
                        components,
                        bike.totalDistanceKm,
                        bike.totalHours,
                      ),
                    ),

                  // Bottom padding
                  const SliverToBoxAdapter(
                    child: SizedBox(height: 80),
                  ),
                ],
              );
            },
            loading: () => const Center(child: CircularProgressIndicator()),
            error: (error, _) => Center(child: Text('Error: $error')),
          );
        },
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (error, _) => Center(child: Text('Error: $error')),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => context.push('/home/bikes/$bikeId/components/add'),
        backgroundColor: AppColors.primary,
        foregroundColor: AppColors.background,
        child: const Icon(Icons.add),
      ),
    );
  }

  Widget _buildBikeHeader(BuildContext context, double totalKm, double totalHours) {
    return Container(
      margin: const EdgeInsets.all(16),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.border),
      ),
      child: Row(
        children: [
          Expanded(
            child: _StatItem(
              icon: Icons.straighten,
              value: _formatNumber(totalKm),
              unit: 'km',
              label: 'Total Distance',
            ),
          ),
          Container(
            width: 1,
            height: 50,
            color: AppColors.border,
          ),
          Expanded(
            child: _StatItem(
              icon: Icons.timer_outlined,
              value: totalHours.toStringAsFixed(1),
              unit: 'hrs',
              label: 'Ride Time',
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildQuickActions(BuildContext context, WidgetRef ref) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Row(
        children: [
          Expanded(
            child: OutlinedButton.icon(
              onPressed: () {
                // TODO: Navigate to add ride screen
                context.push('/home/bikes/$bikeId/rides/add');
              },
              icon: const Icon(Icons.add_road),
              label: const Text('Log Ride'),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildComponentsByCategory(
    BuildContext context,
    WidgetRef ref,
    List<ComponentModel> components,
    double currentBikeKm,
    double currentBikeHours,
  ) {
    // Group components by category
    final componentsByCategory = <String, List<ComponentModel>>{};
    for (final component in components) {
      final category = component.type.category;
      componentsByCategory.putIfAbsent(category, () => []);
      componentsByCategory[category]!.add(component);
    }

    // Get category icon
    IconData getCategoryIcon(String category) {
      switch (category) {
        case 'suspension':
          return Icons.airline_seat_legroom_extra;
        case 'drivetrain':
          return Icons.settings;
        case 'brakes':
          return Icons.do_not_touch;
        case 'wheels':
          return Icons.trip_origin;
        case 'bearings':
          return Icons.radio_button_unchecked;
        case 'controls':
          return Icons.sports_esports;
        case 'general':
          return Icons.build;
        default:
          return Icons.build_circle;
      }
    }

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Column(
        children: [
          for (final category in ComponentCategory.orderedCategories)
            if (componentsByCategory.containsKey(category))
              Container(
                margin: const EdgeInsets.only(bottom: 8),
                decoration: BoxDecoration(
                  color: AppColors.surface,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: AppColors.border),
                ),
                child: Theme(
                  data: Theme.of(context).copyWith(dividerColor: Colors.transparent),
                  child: ExpansionTile(
                    initiallyExpanded: true,
                    tilePadding: const EdgeInsets.symmetric(horizontal: 16),
                    childrenPadding: const EdgeInsets.only(
                      left: 16,
                      right: 16,
                      bottom: 12,
                    ),
                    leading: Container(
                      width: 36,
                      height: 36,
                      decoration: BoxDecoration(
                        color: AppColors.primary.withValues(alpha: 0.1),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Icon(
                        getCategoryIcon(category),
                        color: AppColors.primary,
                        size: 20,
                      ),
                    ),
                    title: Row(
                      children: [
                        Text(
                          ComponentCategory.displayNames[category] ?? category,
                          style: Theme.of(context).textTheme.titleSmall?.copyWith(
                                fontWeight: FontWeight.w600,
                              ),
                        ),
                        const SizedBox(width: 8),
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 8,
                            vertical: 2,
                          ),
                          decoration: BoxDecoration(
                            color: AppColors.textSecondary.withValues(alpha: 0.1),
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: Text(
                            '${componentsByCategory[category]!.length}',
                            style: TextStyle(
                              fontSize: 12,
                              color: AppColors.textSecondary,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ),
                      ],
                    ),
                    children: componentsByCategory[category]!.map((component) {
                      return FutureBuilder(
                        future: ref.read(serviceRepositoryProvider).getServiceInterval(component.id),
                        builder: (context, snapshot) {
                          return Padding(
                            padding: const EdgeInsets.only(bottom: 8),
                            child: ComponentCardCompact(
                              component: component,
                              interval: snapshot.data,
                              currentBikeKm: currentBikeKm,
                              currentBikeHours: currentBikeHours,
                              onTap: () => context.push(
                                '/home/bikes/$bikeId/components/${component.id}',
                              ),
                            ),
                          );
                        },
                      );
                    }).toList(),
                  ),
                ),
              ),
        ],
      ),
    );
  }

  Widget _buildEmptyComponents(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(AppConstants.defaultPadding),
      child: Column(
        children: [
          const SizedBox(height: 32),
          Icon(
            Icons.build_outlined,
            size: 48,
            color: AppColors.textSecondary,
          ),
          const SizedBox(height: 16),
          Text(
            'No components yet',
            style: Theme.of(context).textTheme.titleMedium,
          ),
          const SizedBox(height: 8),
          Text(
            'Add components to track their wear\nand service intervals',
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.bodySmall?.copyWith(
              color: AppColors.textSecondary,
            ),
          ),
        ],
      ),
    );
  }

  String _formatNumber(double value) {
    if (value >= 1000) {
      return value.toStringAsFixed(0).replaceAllMapped(
        RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))'),
        (match) => '${match[1]},',
      );
    }
    return value.toStringAsFixed(value % 1 == 0 ? 0 : 1);
  }

  Future<bool?> _showDeleteConfirmation(BuildContext context) {
    return showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Delete Bike'),
        content: const Text(
          'Are you sure you want to delete this bike? All components and service history will be permanently deleted.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () => Navigator.pop(context, true),
            style: TextButton.styleFrom(foregroundColor: AppColors.error),
            child: const Text('Delete'),
          ),
        ],
      ),
    );
  }
}

class _StatItem extends StatelessWidget {
  final IconData icon;
  final String value;
  final String unit;
  final String label;

  const _StatItem({
    required this.icon,
    required this.value,
    required this.unit,
    required this.label,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Icon(icon, color: AppColors.primary, size: 24),
        const SizedBox(height: 8),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.baseline,
          textBaseline: TextBaseline.alphabetic,
          children: [
            Text(
              value,
              style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(width: 4),
            Text(
              unit,
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                color: AppColors.textSecondary,
              ),
            ),
          ],
        ),
        const SizedBox(height: 4),
        Text(
          label,
          style: Theme.of(context).textTheme.labelSmall,
        ),
      ],
    );
  }
}
