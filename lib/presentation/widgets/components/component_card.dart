import 'package:flutter/material.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/utils/wear_calculator.dart';
import '../../../data/models/component_model.dart';
import '../../../data/models/service_interval_model.dart';
import 'wear_progress_bar.dart';

/// Card widget displaying a component with its wear status
class ComponentCard extends StatelessWidget {
  final ComponentModel component;
  final ServiceIntervalModel? interval;
  final double currentBikeKm;
  final double currentBikeHours;
  final VoidCallback? onTap;

  const ComponentCard({
    super.key,
    required this.component,
    this.interval,
    required this.currentBikeKm,
    required this.currentBikeHours,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final defaults = component.defaultConfig;

    // Calculate wear using interval or defaults
    final intervalType = interval?.type ?? defaults.intervalType;
    final intervalValue = interval?.intervalValue ?? defaults.intervalValue;

    final wearPercentage = WearCalculator.calculateWearPercentage(
      intervalType: intervalType,
      intervalValue: intervalValue,
      currentBikeKm: currentBikeKm,
      currentBikeHours: currentBikeHours,
      lastServicedDate: interval?.lastServicedDate,
      lastServicedAtKm: interval?.lastServicedAtKm,
      lastServicedAtHours: interval?.lastServicedAtHours,
      installedDate: component.installedDate ?? DateTime.now(),
      installedAtKm: component.installedAtKm,
      installedAtHours: component.installedAtHours,
    );

    final currentUsage = WearCalculator.getCurrentUsage(
      intervalType: intervalType,
      currentBikeKm: currentBikeKm,
      currentBikeHours: currentBikeHours,
      lastServicedDate: interval?.lastServicedDate,
      lastServicedAtKm: interval?.lastServicedAtKm,
      lastServicedAtHours: interval?.lastServicedAtHours,
      installedDate: component.installedDate ?? DateTime.now(),
      installedAtKm: component.installedAtKm,
      installedAtHours: component.installedAtHours,
    );

    final color = AppColors.getWearColor(wearPercentage);

    return Card(
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Component name and percentage
              Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          defaults.displayName,
                          style: Theme.of(context).textTheme.titleSmall,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                        if (component.name.isNotEmpty)
                          Text(
                            component.name,
                            style: Theme.of(context).textTheme.bodySmall?.copyWith(
                              color: AppColors.textSecondary,
                            ),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                      ],
                    ),
                  ),
                  Text(
                    '${wearPercentage.toStringAsFixed(0)}%',
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      color: color,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 12),

              // Progress bar
              WearProgressBar(
                wearPercentage: wearPercentage,
                intervalType: intervalType,
                intervalValue: intervalValue,
                currentUsage: currentUsage,
                showLabel: true,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Compact component card for lists
class ComponentCardCompact extends StatelessWidget {
  final ComponentModel component;
  final ServiceIntervalModel? interval;
  final double currentBikeKm;
  final double currentBikeHours;
  final VoidCallback? onTap;

  const ComponentCardCompact({
    super.key,
    required this.component,
    this.interval,
    required this.currentBikeKm,
    required this.currentBikeHours,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final defaults = component.defaultConfig;
    final intervalType = interval?.type ?? defaults.intervalType;
    final intervalValue = interval?.intervalValue ?? defaults.intervalValue;

    final wearPercentage = WearCalculator.calculateWearPercentage(
      intervalType: intervalType,
      intervalValue: intervalValue,
      currentBikeKm: currentBikeKm,
      currentBikeHours: currentBikeHours,
      lastServicedDate: interval?.lastServicedDate,
      lastServicedAtKm: interval?.lastServicedAtKm,
      lastServicedAtHours: interval?.lastServicedAtHours,
      installedDate: component.installedDate ?? DateTime.now(),
      installedAtKm: component.installedAtKm,
      installedAtHours: component.installedAtHours,
    );

    final currentUsage = WearCalculator.getCurrentUsage(
      intervalType: intervalType,
      currentBikeKm: currentBikeKm,
      currentBikeHours: currentBikeHours,
      lastServicedDate: interval?.lastServicedDate,
      lastServicedAtKm: interval?.lastServicedAtKm,
      lastServicedAtHours: interval?.lastServicedAtHours,
      installedDate: component.installedDate ?? DateTime.now(),
      installedAtKm: component.installedAtKm,
      installedAtHours: component.installedAtHours,
    );

    return ListTile(
      title: Text(defaults.displayName),
      subtitle: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          if (component.name.isNotEmpty)
            Padding(
              padding: const EdgeInsets.only(bottom: 4),
              child: Text(
                component.name,
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                  color: AppColors.textSecondary,
                ),
              ),
            ),
          WearProgressBar(
            wearPercentage: wearPercentage,
            intervalType: intervalType,
            intervalValue: intervalValue,
            currentUsage: currentUsage,
            showLabel: false,
            compact: true,
          ),
        ],
      ),
      trailing: const Icon(Icons.chevron_right, color: AppColors.textSecondary),
      onTap: onTap,
    );
  }
}
