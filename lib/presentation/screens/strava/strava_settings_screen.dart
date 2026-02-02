import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/theme/app_colors.dart';
import '../../../providers/strava_provider.dart';
import '../../../data/repositories/strava_repository.dart';

/// Screen for managing Strava connection and settings
class StravaSettingsScreen extends ConsumerWidget {
  const StravaSettingsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final stravaStatus = ref.watch(stravaNotifierProvider);
    final syncState = ref.watch(stravaSyncNotifierProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Strava'),
      ),
      body: stravaStatus.when(
        data: (status) => _buildContent(context, ref, status, syncState),
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, _) => Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(Icons.error_outline, size: 48, color: AppColors.error),
              const SizedBox(height: 16),
              Text('Error: $e'),
              const SizedBox(height: 16),
              ElevatedButton(
                onPressed: () => ref.invalidate(stravaNotifierProvider),
                child: const Text('Retry'),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildContent(
    BuildContext context,
    WidgetRef ref,
    StravaStatus status,
    AsyncValue<StravaSyncResult?> syncState,
  ) {
    if (!status.isConnected) {
      return _buildDisconnectedView(context, ref, status);
    }

    return _buildConnectedView(context, ref, status, syncState);
  }

  Widget _buildDisconnectedView(
    BuildContext context,
    WidgetRef ref,
    StravaStatus status,
  ) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          const SizedBox(height: 32),
          // Strava logo placeholder
          Container(
            width: 100,
            height: 100,
            decoration: BoxDecoration(
              color: const Color(0xFFFC4C02), // Strava orange
              borderRadius: BorderRadius.circular(20),
            ),
            child: const Center(
              child: Text(
                'S',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 48,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
          const SizedBox(height: 32),
          Text(
            'Connect to Strava',
            style: Theme.of(context).textTheme.headlineMedium,
          ),
          const SizedBox(height: 16),
          Text(
            'Automatically sync your rides from Strava to track component wear across all your bikes.',
            style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                  color: AppColors.textSecondary,
                ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 32),

          // Benefits list
          _buildBenefitItem(
            context,
            Icons.sync,
            'Auto-sync rides',
            'Your Strava activities automatically update bike mileage',
          ),
          _buildBenefitItem(
            context,
            Icons.link,
            'Link your bikes',
            'Connect your Strava bikes to track component wear',
          ),
          _buildBenefitItem(
            context,
            Icons.notifications_active,
            'Smart alerts',
            'Get notified when components need service',
          ),

          const SizedBox(height: 24),

          // Info about Strava account
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: AppColors.primary.withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(8),
              border: Border.all(color: AppColors.primary.withValues(alpha: 0.3)),
            ),
            child: Row(
              children: [
                const Icon(Icons.info_outline, color: AppColors.primary, size: 20),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    'You can connect any Strava account. To use a different account, log out of Strava in your browser first.',
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                          color: AppColors.textSecondary,
                        ),
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 24),

          if (status.isConnecting)
            const CircularProgressIndicator()
          else
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () =>
                    ref.read(stravaNotifierProvider.notifier).connect(),
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFFFC4C02),
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                ),
                child: const Text(
                  'Connect with Strava',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                ),
              ),
            ),

          if (status.errorMessage != null) ...[
            const SizedBox(height: 16),
            Text(
              status.errorMessage!,
              style: const TextStyle(color: AppColors.error),
              textAlign: TextAlign.center,
            ),
          ],

          // Manual code entry for desktop testing
          const SizedBox(height: 24),
          TextButton(
            onPressed: () => _showManualCodeDialog(context, ref),
            child: const Text(
              'Enter code manually (desktop testing)',
              style: TextStyle(color: AppColors.textSecondary),
            ),
          ),
        ],
      ),
    );
  }

  void _showManualCodeDialog(BuildContext context, WidgetRef ref) {
    final codeController = TextEditingController();

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Enter Strava Code'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'After authorizing on Strava, copy the "code" parameter from the redirect URL and paste it here.',
              style: TextStyle(fontSize: 14),
            ),
            const SizedBox(height: 16),
            TextField(
              controller: codeController,
              decoration: const InputDecoration(
                labelText: 'Authorization Code',
                hintText: 'Paste code here...',
                border: OutlineInputBorder(),
              ),
              autofocus: true,
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () {
              final code = codeController.text.trim();
              if (code.isNotEmpty) {
                Navigator.of(context).pop();
                ref.read(stravaNotifierProvider.notifier).handleCallback(code);
              }
            },
            child: const Text('Connect'),
          ),
        ],
      ),
    );
  }

  Widget _buildBenefitItem(
    BuildContext context,
    IconData icon,
    String title,
    String description,
  ) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 12),
      child: Row(
        children: [
          Container(
            width: 48,
            height: 48,
            decoration: BoxDecoration(
              color: AppColors.primary.withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(icon, color: AppColors.primary),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: Theme.of(context).textTheme.titleMedium,
                ),
                Text(
                  description,
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        color: AppColors.textSecondary,
                      ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildConnectedView(
    BuildContext context,
    WidgetRef ref,
    StravaStatus status,
    AsyncValue<StravaSyncResult?> syncState,
  ) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Profile card
          _buildProfileCard(context, status),
          const SizedBox(height: 24),

          // Sync section
          _buildSyncSection(context, ref, status, syncState),
          const SizedBox(height: 24),

          // Bike mapping
          _buildBikeMappingSection(context, ref),
          const SizedBox(height: 24),

          // Disconnect button
          _buildDisconnectSection(context, ref),
        ],
      ),
    );
  }

  Widget _buildProfileCard(BuildContext context, StravaStatus status) {
    final athlete = status.athlete;

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          children: [
            // Profile image
            CircleAvatar(
              radius: 30,
              backgroundColor: const Color(0xFFFC4C02),
              backgroundImage: athlete?.profileMedium != null
                  ? NetworkImage(athlete!.profileMedium!)
                  : null,
              child: athlete?.profileMedium == null
                  ? const Icon(Icons.person, color: Colors.white, size: 30)
                  : null,
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    athlete?.fullName ?? 'Strava User',
                    style: Theme.of(context).textTheme.titleLarge,
                  ),
                  if (athlete?.location != null)
                    Text(
                      athlete!.location!,
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                            color: AppColors.textSecondary,
                          ),
                    ),
                  const SizedBox(height: 4),
                  Row(
                    children: [
                      Container(
                        width: 8,
                        height: 8,
                        decoration: const BoxDecoration(
                          color: AppColors.success,
                          shape: BoxShape.circle,
                        ),
                      ),
                      const SizedBox(width: 8),
                      Text(
                        'Connected',
                        style: Theme.of(context).textTheme.bodySmall?.copyWith(
                              color: AppColors.success,
                            ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSyncSection(
    BuildContext context,
    WidgetRef ref,
    StravaStatus status,
    AsyncValue<StravaSyncResult?> syncState,
  ) {
    final isSyncing = syncState.isLoading;

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                const Icon(Icons.sync, color: AppColors.primary),
                const SizedBox(width: 12),
                Text(
                  'Sync',
                  style: Theme.of(context).textTheme.titleMedium,
                ),
              ],
            ),
            const SizedBox(height: 16),

            // Last sync info
            if (status.lastSync != null) ...[
              Text(
                'Last synced: ${_formatDateTime(status.lastSync!)}',
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      color: AppColors.textSecondary,
                    ),
              ),
              const SizedBox(height: 12),
            ],

            // Sync result
            syncState.when(
              data: (result) {
                if (result != null) {
                  return Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: AppColors.success.withValues(alpha: 0.1),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Row(
                      children: [
                        const Icon(
                          Icons.check_circle,
                          color: AppColors.success,
                          size: 20,
                        ),
                        const SizedBox(width: 8),
                        Expanded(
                          child: Text(
                            result.isFullSync
                                ? 'Full sync complete. ${result.bikesUpdated} bikes updated.'
                                : 'Synced ${result.activitiesProcessed} activities. ${result.bikesUpdated} bikes updated.',
                            style: const TextStyle(color: AppColors.success),
                          ),
                        ),
                      ],
                    ),
                  );
                }
                return const SizedBox.shrink();
              },
              loading: () => const LinearProgressIndicator(),
              error: (e, _) => Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: AppColors.error.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Row(
                  children: [
                    const Icon(Icons.error, color: AppColors.error, size: 20),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        'Sync failed: $e',
                        style: const TextStyle(color: AppColors.error),
                      ),
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 16),

            // Sync buttons
            Row(
              children: [
                Expanded(
                  child: OutlinedButton.icon(
                    onPressed: isSyncing
                        ? null
                        : () => ref
                            .read(stravaSyncNotifierProvider.notifier)
                            .sync(),
                    icon: const Icon(Icons.sync),
                    label: const Text('Sync Recent'),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: ElevatedButton.icon(
                    onPressed: isSyncing
                        ? null
                        : () => ref
                            .read(stravaSyncNotifierProvider.notifier)
                            .fullSync(),
                    icon: const Icon(Icons.cloud_sync),
                    label: const Text('Full Sync'),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildBikeMappingSection(BuildContext context, WidgetRef ref) {
    return Card(
      child: ListTile(
        leading: const Icon(Icons.directions_bike, color: AppColors.primary),
        title: const Text('Link Bikes'),
        subtitle: const Text('Connect your Strava bikes to app bikes'),
        trailing: const Icon(Icons.chevron_right),
        onTap: () => context.push('/home/settings/strava/bikes'),
      ),
    );
  }

  Widget _buildDisconnectSection(BuildContext context, WidgetRef ref) {
    return Card(
      child: ListTile(
        leading: const Icon(Icons.link_off, color: AppColors.error),
        title: const Text('Disconnect'),
        subtitle: const Text('Remove Strava connection'),
        onTap: () => _showDisconnectDialog(context, ref),
      ),
    );
  }

  void _showDisconnectDialog(BuildContext context, WidgetRef ref) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Disconnect from Strava?'),
        content: const Text(
          'This will remove the connection to your Strava account and unlink all bikes. '
          'Your existing data will be preserved.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () {
              Navigator.of(context).pop();
              ref.read(stravaNotifierProvider.notifier).disconnect();
            },
            style: TextButton.styleFrom(foregroundColor: AppColors.error),
            child: const Text('Disconnect'),
          ),
        ],
      ),
    );
  }

  String _formatDateTime(DateTime dateTime) {
    final now = DateTime.now();
    final diff = now.difference(dateTime);

    if (diff.inMinutes < 1) {
      return 'Just now';
    } else if (diff.inHours < 1) {
      return '${diff.inMinutes}m ago';
    } else if (diff.inDays < 1) {
      return '${diff.inHours}h ago';
    } else if (diff.inDays == 1) {
      return 'Yesterday';
    } else {
      return '${diff.inDays} days ago';
    }
  }
}
