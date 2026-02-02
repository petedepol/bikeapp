import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/theme/app_colors.dart';
import '../../../data/services/strava_api_service.dart';
import '../../../data/repositories/strava_repository.dart';
import '../../../providers/bikes_provider.dart';
import '../../../providers/strava_provider.dart';

/// Screen for linking Strava bikes to app bikes
class BikeMappingScreen extends ConsumerStatefulWidget {
  const BikeMappingScreen({super.key});

  @override
  ConsumerState<BikeMappingScreen> createState() => _BikeMappingScreenState();
}

class _BikeMappingScreenState extends ConsumerState<BikeMappingScreen> {
  bool _isLinking = false;

  @override
  Widget build(BuildContext context) {
    final bikesAsync = ref.watch(bikesNotifierProvider);
    final stravaBikesAsync = ref.watch(stravaBikesProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Link Bikes'),
      ),
      body: bikesAsync.when(
        data: (bikes) => stravaBikesAsync.when(
          data: (stravaBikes) => _buildContent(context, bikes, stravaBikes),
          loading: () => const Center(child: CircularProgressIndicator()),
          error: (e, _) => _buildError(e),
        ),
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, _) => _buildError(e),
      ),
    );
  }

  Widget _buildError(Object error) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.error_outline, size: 48, color: AppColors.error),
            const SizedBox(height: 16),
            Text(
              'Error loading bikes: $error',
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: () {
                ref.invalidate(bikesNotifierProvider);
                ref.invalidate(stravaBikesProvider);
              },
              child: const Text('Retry'),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildContent(
    BuildContext context,
    List<dynamic> appBikes,
    List<StravaGear> stravaBikes,
  ) {
    if (appBikes.isEmpty) {
      return _buildEmptyAppBikes(context);
    }

    if (stravaBikes.isEmpty) {
      return _buildEmptyStravaBikes(context);
    }

    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Instructions
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: AppColors.primary.withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Row(
              children: [
                const Icon(Icons.info_outline, color: AppColors.primary),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    'Link your Strava bikes to automatically track mileage. '
                    'Each app bike can be linked to one Strava bike.',
                    style: Theme.of(context).textTheme.bodyMedium,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 24),

          // Section: Your Bikes
          Text(
            'Your Bikes',
            style: Theme.of(context).textTheme.titleMedium,
          ),
          const SizedBox(height: 12),

          // App bikes list with linking UI
          ...appBikes.map((bike) => _buildBikeCard(
                context,
                bike,
                stravaBikes,
              )),

          const SizedBox(height: 24),

          // Section: Strava Bikes
          Text(
            'Strava Bikes',
            style: Theme.of(context).textTheme.titleMedium,
          ),
          const SizedBox(height: 8),
          Text(
            'Available bikes from your Strava account:',
            style: Theme.of(context).textTheme.bodySmall?.copyWith(
                  color: AppColors.textSecondary,
                ),
          ),
          const SizedBox(height: 12),

          // Strava bikes info
          ...stravaBikes.map((stravaBike) => _buildStravaBikeInfo(
                context,
                stravaBike,
                appBikes,
              )),
        ],
      ),
    );
  }

  Widget _buildEmptyAppBikes(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(
              Icons.directions_bike_outlined,
              size: 64,
              color: AppColors.textSecondary,
            ),
            const SizedBox(height: 16),
            Text(
              'No bikes yet',
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(height: 8),
            Text(
              'Add a bike first, then you can link it to your Strava bikes.',
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: AppColors.textSecondary,
                  ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildEmptyStravaBikes(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: 64,
              height: 64,
              decoration: BoxDecoration(
                color: const Color(0xFFFC4C02).withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(16),
              ),
              child: const Icon(
                Icons.directions_bike,
                size: 32,
                color: Color(0xFFFC4C02),
              ),
            ),
            const SizedBox(height: 16),
            Text(
              'No bikes on Strava',
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(height: 8),
            Text(
              'Add bikes to your Strava profile to link them here.',
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: AppColors.textSecondary,
                  ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildBikeCard(
    BuildContext context,
    dynamic bike,
    List<StravaGear> stravaBikes,
  ) {
    final linkedStravaId = bike.stravaGearId;
    final isLinked = linkedStravaId != null;
    final linkedStravaBike = isLinked
        ? stravaBikes.where((s) => s.id == linkedStravaId).firstOrNull
        : null;

    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                // Bike icon
                Container(
                  width: 48,
                  height: 48,
                  decoration: BoxDecoration(
                    color: AppColors.primary.withValues(alpha: 0.1),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: const Icon(
                    Icons.directions_bike,
                    color: AppColors.primary,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        bike.name,
                        style: Theme.of(context).textTheme.titleMedium,
                      ),
                      Text(
                        '${bike.totalDistanceKm.toStringAsFixed(0)} km',
                        style: Theme.of(context).textTheme.bodySmall?.copyWith(
                              color: AppColors.textSecondary,
                            ),
                      ),
                    ],
                  ),
                ),
                if (isLinked) ...[
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 8,
                      vertical: 4,
                    ),
                    decoration: BoxDecoration(
                      color: AppColors.success.withValues(alpha: 0.1),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: const Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(
                          Icons.link,
                          size: 14,
                          color: AppColors.success,
                        ),
                        SizedBox(width: 4),
                        Text(
                          'Linked',
                          style: TextStyle(
                            color: AppColors.success,
                            fontSize: 12,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ],
            ),

            const SizedBox(height: 16),
            const Divider(height: 1),
            const SizedBox(height: 16),

            // Link/Unlink section
            if (isLinked) ...[
              Row(
                children: [
                  Container(
                    width: 32,
                    height: 32,
                    decoration: BoxDecoration(
                      color: const Color(0xFFFC4C02).withValues(alpha: 0.1),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: const Center(
                      child: Text(
                        'S',
                        style: TextStyle(
                          color: Color(0xFFFC4C02),
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          linkedStravaBike?.name ?? 'Unknown bike',
                          style: Theme.of(context).textTheme.bodyMedium,
                        ),
                        Text(
                          '${linkedStravaBike?.distanceKm.toStringAsFixed(0) ?? '0'} km on Strava',
                          style:
                              Theme.of(context).textTheme.bodySmall?.copyWith(
                                    color: AppColors.textSecondary,
                                  ),
                        ),
                      ],
                    ),
                  ),
                  TextButton(
                    onPressed: _isLinking ? null : () => _unlinkBike(bike.id),
                    style: TextButton.styleFrom(
                      foregroundColor: AppColors.error,
                    ),
                    child: const Text('Unlink'),
                  ),
                ],
              ),
            ] else ...[
              // Show dropdown to select Strava bike
              _buildLinkDropdown(context, bike, stravaBikes),
            ],
          ],
        ),
      ),
    );
  }

  Widget _buildLinkDropdown(
    BuildContext context,
    dynamic bike,
    List<StravaGear> stravaBikes,
  ) {
    // Filter out already linked Strava bikes
    final bikesAsync = ref.watch(bikesNotifierProvider);
    final linkedIds = bikesAsync.valueOrNull
            ?.where((b) => b.stravaGearId != null)
            .map((b) => b.stravaGearId!)
            .toSet() ??
        {};

    final availableStravaBikes =
        stravaBikes.where((s) => !linkedIds.contains(s.id)).toList();

    if (availableStravaBikes.isEmpty) {
      return Text(
        'All Strava bikes are already linked',
        style: Theme.of(context).textTheme.bodySmall?.copyWith(
              color: AppColors.textSecondary,
            ),
      );
    }

    return Row(
      children: [
        Expanded(
          child: DropdownButtonFormField<String>(
            decoration: const InputDecoration(
              labelText: 'Link to Strava bike',
              contentPadding: EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            ),
            items: availableStravaBikes
                .map((s) => DropdownMenuItem(
                      value: s.id,
                      child: Text(
                        '${s.name ?? 'Unnamed'} (${s.distanceKm.toStringAsFixed(0)} km)',
                      ),
                    ))
                .toList(),
            onChanged: _isLinking
                ? null
                : (stravaId) {
                    if (stravaId != null) {
                      _linkBike(bike.id, stravaId);
                    }
                  },
          ),
        ),
      ],
    );
  }

  Widget _buildStravaBikeInfo(
    BuildContext context,
    StravaGear stravaBike,
    List<dynamic> appBikes,
  ) {
    final linkedAppBike = appBikes
        .where((b) => b.stravaGearId == stravaBike.id)
        .firstOrNull;

    return Card(
      margin: const EdgeInsets.only(bottom: 8),
      child: ListTile(
        leading: Container(
          width: 40,
          height: 40,
          decoration: BoxDecoration(
            color: const Color(0xFFFC4C02).withValues(alpha: 0.1),
            borderRadius: BorderRadius.circular(8),
          ),
          child: const Center(
            child: Text(
              'S',
              style: TextStyle(
                color: Color(0xFFFC4C02),
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ),
        title: Text(stravaBike.name ?? 'Unnamed bike'),
        subtitle: Text(
          '${stravaBike.distanceKm.toStringAsFixed(0)} km${stravaBike.primary ? ' • Primary' : ''}',
        ),
        trailing: linkedAppBike != null
            ? Chip(
                label: Text(
                  'Linked to ${linkedAppBike.name}',
                  style: const TextStyle(fontSize: 12),
                ),
                backgroundColor: AppColors.success.withValues(alpha: 0.1),
                side: BorderSide.none,
              )
            : const Chip(
                label: Text(
                  'Not linked',
                  style: TextStyle(fontSize: 12),
                ),
                backgroundColor: Colors.transparent,
                side: BorderSide.none,
              ),
      ),
    );
  }

  Future<void> _linkBike(String bikeId, String stravaGearId) async {
    setState(() => _isLinking = true);

    try {
      final repository = ref.read(stravaRepositoryProvider);
      await repository.linkBike(bikeId: bikeId, stravaGearId: stravaGearId);

      // Refresh bikes
      ref.invalidate(bikesNotifierProvider);

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Bike linked successfully')),
        );
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Error linking bike: $e')),
        );
      }
    } finally {
      if (mounted) {
        setState(() => _isLinking = false);
      }
    }
  }

  Future<void> _unlinkBike(String bikeId) async {
    setState(() => _isLinking = true);

    try {
      final repository = ref.read(stravaRepositoryProvider);
      await repository.unlinkBike(bikeId);

      // Refresh bikes
      ref.invalidate(bikesNotifierProvider);

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Bike unlinked')),
        );
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Error unlinking bike: $e')),
        );
      }
    } finally {
      if (mounted) {
        setState(() => _isLinking = false);
      }
    }
  }
}
