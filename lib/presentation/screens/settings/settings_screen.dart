import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/constants/app_constants.dart';
import '../../../providers/auth_provider.dart';
import '../../../providers/strava_provider.dart';
import '../../../providers/notification_provider.dart';

class SettingsScreen extends ConsumerWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Settings'),
      ),
      body: ListView(
        children: [
          // Strava section
          _SectionHeader(title: 'Strava'),
          _StravaConnectionTile(),
          const Divider(),

          // Notifications section
          _SectionHeader(title: 'Notifications'),
          _NotificationsTile(),
          _ReminderDaysTile(),
          const Divider(),

          // Preferences section
          _SectionHeader(title: 'Preferences'),
          ListTile(
            leading: Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: AppColors.primary.withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(8),
              ),
              child: const Icon(
                Icons.straighten,
                color: AppColors.primary,
              ),
            ),
            title: const Text('Distance Units'),
            subtitle: const Text('Kilometers'),
            trailing: const Icon(Icons.chevron_right),
            onTap: () {
              // TODO: Show picker
            },
          ),
          ListTile(
            leading: Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: AppColors.primary.withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(8),
              ),
              child: const Icon(
                Icons.tune,
                color: AppColors.primary,
              ),
            ),
            title: const Text('Default Service Intervals'),
            subtitle: const Text('Customize defaults for new components'),
            trailing: const Icon(Icons.chevron_right),
            onTap: () {
              // TODO: Navigate to default intervals
            },
          ),
          const Divider(),

          // Support section
          _SectionHeader(title: 'Support'),
          ListTile(
            leading: Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: AppColors.info.withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(8),
              ),
              child: const Icon(
                Icons.help_outline,
                color: AppColors.info,
              ),
            ),
            title: const Text('Help & Feedback'),
            trailing: const Icon(Icons.chevron_right),
            onTap: () {
              // TODO: Open help
            },
          ),
          ListTile(
            leading: Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: AppColors.info.withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(8),
              ),
              child: const Icon(
                Icons.info_outline,
                color: AppColors.info,
              ),
            ),
            title: const Text('About'),
            subtitle: const Text('Version ${AppConstants.appVersion}'),
            trailing: const Icon(Icons.chevron_right),
            onTap: () {
              // TODO: Show about dialog
            },
          ),
          const Divider(),

          // Sign out
          ListTile(
            leading: Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: AppColors.error.withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(8),
              ),
              child: const Icon(
                Icons.logout,
                color: AppColors.error,
              ),
            ),
            title: Text(
              'Sign Out',
              style: TextStyle(color: AppColors.error),
            ),
            onTap: () async {
              final confirmed = await showDialog<bool>(
                context: context,
                builder: (context) => AlertDialog(
                  title: const Text('Sign Out'),
                  content: const Text('Are you sure you want to sign out?'),
                  actions: [
                    TextButton(
                      onPressed: () => Navigator.pop(context, false),
                      child: const Text('Cancel'),
                    ),
                    TextButton(
                      onPressed: () => Navigator.pop(context, true),
                      style: TextButton.styleFrom(
                        foregroundColor: AppColors.error,
                      ),
                      child: const Text('Sign Out'),
                    ),
                  ],
                ),
              );

              if (confirmed == true) {
                await ref.read(authNotifierProvider.notifier).signOut();
              }
            },
          ),
          const SizedBox(height: 32),
        ],
      ),
    );
  }
}

class _SectionHeader extends StatelessWidget {
  final String title;

  const _SectionHeader({required this.title});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 24, 16, 8),
      child: Text(
        title.toUpperCase(),
        style: Theme.of(context).textTheme.labelSmall?.copyWith(
          color: AppColors.textTertiary,
          letterSpacing: 1.2,
        ),
      ),
    );
  }
}

class _StravaConnectionTile extends ConsumerWidget {
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final stravaStatus = ref.watch(stravaNotifierProvider);

    return stravaStatus.when(
      data: (status) {
        final isConnected = status.isConnected;

        return ListTile(
          leading: Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: AppColors.strava.withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Icon(
              isConnected ? Icons.link : Icons.sync,
              color: AppColors.strava,
            ),
          ),
          title: Text(isConnected ? 'Strava Connected' : 'Connect Strava'),
          subtitle: Text(
            isConnected
                ? status.athlete?.fullName ?? 'Tap to manage'
                : 'Sync your rides automatically',
          ),
          trailing: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              if (isConnected)
                Container(
                  width: 8,
                  height: 8,
                  decoration: const BoxDecoration(
                    color: AppColors.success,
                    shape: BoxShape.circle,
                  ),
                ),
              const SizedBox(width: 8),
              const Icon(Icons.chevron_right),
            ],
          ),
          onTap: () => context.push('/home/settings/strava'),
        );
      },
      loading: () => ListTile(
        leading: Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: AppColors.strava.withValues(alpha: 0.1),
            borderRadius: BorderRadius.circular(8),
          ),
          child: const SizedBox(
            width: 24,
            height: 24,
            child: CircularProgressIndicator(strokeWidth: 2),
          ),
        ),
        title: const Text('Strava'),
        subtitle: const Text('Checking connection...'),
      ),
      error: (_, __) => ListTile(
        leading: Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: AppColors.strava.withValues(alpha: 0.1),
            borderRadius: BorderRadius.circular(8),
          ),
          child: const Icon(
            Icons.sync,
            color: AppColors.strava,
          ),
        ),
        title: const Text('Connect Strava'),
        subtitle: const Text('Sync your rides automatically'),
        trailing: const Icon(Icons.chevron_right),
        onTap: () => context.push('/home/settings/strava'),
      ),
    );
  }
}

class _NotificationsTile extends ConsumerWidget {
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final settingsAsync = ref.watch(notificationSettingsNotifierProvider);

    return settingsAsync.when(
      data: (settings) => SwitchListTile(
        secondary: Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: AppColors.primary.withValues(alpha: 0.1),
            borderRadius: BorderRadius.circular(8),
          ),
          child: const Icon(
            Icons.notifications_outlined,
            color: AppColors.primary,
          ),
        ),
        title: const Text('Push Notifications'),
        subtitle: const Text('Get reminded when components are due'),
        value: settings.enabled,
        onChanged: (value) {
          ref.read(notificationSettingsNotifierProvider.notifier).setEnabled(value);
        },
      ),
      loading: () => SwitchListTile(
        secondary: Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: AppColors.primary.withValues(alpha: 0.1),
            borderRadius: BorderRadius.circular(8),
          ),
          child: const SizedBox(
            width: 24,
            height: 24,
            child: CircularProgressIndicator(strokeWidth: 2),
          ),
        ),
        title: const Text('Push Notifications'),
        subtitle: const Text('Loading...'),
        value: false,
        onChanged: null,
      ),
      error: (_, __) => SwitchListTile(
        secondary: Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: AppColors.primary.withValues(alpha: 0.1),
            borderRadius: BorderRadius.circular(8),
          ),
          child: const Icon(
            Icons.notifications_outlined,
            color: AppColors.primary,
          ),
        ),
        title: const Text('Push Notifications'),
        subtitle: const Text('Get reminded when components are due'),
        value: false,
        onChanged: (value) {
          ref.read(notificationSettingsNotifierProvider.notifier).setEnabled(value);
        },
      ),
    );
  }
}

class _ReminderDaysTile extends ConsumerWidget {
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final settingsAsync = ref.watch(notificationSettingsNotifierProvider);
    final days = settingsAsync.valueOrNull?.reminderDays ?? 7;

    return ListTile(
      leading: Container(
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: AppColors.primary.withValues(alpha: 0.1),
          borderRadius: BorderRadius.circular(8),
        ),
        child: const Icon(
          Icons.calendar_today_outlined,
          color: AppColors.primary,
        ),
      ),
      title: const Text('Remind Days Before'),
      subtitle: Text('$days days'),
      trailing: const Icon(Icons.chevron_right),
      onTap: () => _showDaysPicker(context, ref, days),
    );
  }

  void _showDaysPicker(BuildContext context, WidgetRef ref, int currentDays) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Reminder Days'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Text('How many days before service is due should we remind you?'),
            const SizedBox(height: 16),
            Wrap(
              spacing: 8,
              children: [3, 5, 7, 14, 30].map((days) {
                final isSelected = days == currentDays;
                return ChoiceChip(
                  label: Text('$days days'),
                  selected: isSelected,
                  onSelected: (selected) {
                    if (selected) {
                      ref.read(notificationSettingsNotifierProvider.notifier)
                          .setReminderDays(days);
                      Navigator.pop(context);
                    }
                  },
                );
              }).toList(),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
        ],
      ),
    );
  }
}
