import 'package:flutter/material.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/constants/component_defaults.dart';

/// A color-coded progress bar showing component wear status
class WearProgressBar extends StatelessWidget {
  final double wearPercentage;
  final IntervalType intervalType;
  final int intervalValue;
  final double currentUsage;
  final bool showLabel;
  final bool compact;

  const WearProgressBar({
    super.key,
    required this.wearPercentage,
    required this.intervalType,
    required this.intervalValue,
    required this.currentUsage,
    this.showLabel = true,
    this.compact = false,
  });

  @override
  Widget build(BuildContext context) {
    final color = AppColors.getWearColor(wearPercentage);
    final clampedPercentage = wearPercentage.clamp(0.0, 100.0);

    if (compact) {
      return _buildCompact(context, color, clampedPercentage);
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Progress bar
        ClipRRect(
          borderRadius: BorderRadius.circular(4),
          child: LinearProgressIndicator(
            value: clampedPercentage / 100,
            backgroundColor: AppColors.border,
            valueColor: AlwaysStoppedAnimation<Color>(color),
            minHeight: 8,
          ),
        ),

        if (showLabel) ...[
          const SizedBox(height: 8),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              // Usage text (e.g., "1,234 / 2,000 km")
              Text(
                _formatUsage(),
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                  color: AppColors.textSecondary,
                ),
              ),
              // Percentage
              Text(
                '${wearPercentage.toStringAsFixed(0)}%',
                style: Theme.of(context).textTheme.titleSmall?.copyWith(
                  color: color,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        ],
      ],
    );
  }

  Widget _buildCompact(BuildContext context, Color color, double clampedPercentage) {
    return Row(
      children: [
        Expanded(
          child: ClipRRect(
            borderRadius: BorderRadius.circular(2),
            child: LinearProgressIndicator(
              value: clampedPercentage / 100,
              backgroundColor: AppColors.border,
              valueColor: AlwaysStoppedAnimation<Color>(color),
              minHeight: 4,
            ),
          ),
        ),
        const SizedBox(width: 8),
        Text(
          '${wearPercentage.toStringAsFixed(0)}%',
          style: Theme.of(context).textTheme.labelSmall?.copyWith(
            color: color,
            fontWeight: FontWeight.bold,
          ),
        ),
      ],
    );
  }

  String _formatUsage() {
    final unit = intervalType.displayUnit;
    final currentStr = _formatNumber(currentUsage);
    final intervalStr = _formatNumber(intervalValue.toDouble());
    return '$currentStr / $intervalStr $unit';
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
}

/// A circular progress indicator for component wear
class WearProgressCircle extends StatelessWidget {
  final double wearPercentage;
  final double size;
  final double strokeWidth;

  const WearProgressCircle({
    super.key,
    required this.wearPercentage,
    this.size = 100,
    this.strokeWidth = 8,
  });

  @override
  Widget build(BuildContext context) {
    final color = AppColors.getWearColor(wearPercentage);
    final clampedPercentage = wearPercentage.clamp(0.0, 100.0);

    return SizedBox(
      width: size,
      height: size,
      child: Stack(
        alignment: Alignment.center,
        children: [
          // Background circle
          SizedBox(
            width: size,
            height: size,
            child: CircularProgressIndicator(
              value: 1,
              strokeWidth: strokeWidth,
              backgroundColor: AppColors.border,
              valueColor: AlwaysStoppedAnimation<Color>(AppColors.border),
            ),
          ),
          // Progress circle
          SizedBox(
            width: size,
            height: size,
            child: CircularProgressIndicator(
              value: clampedPercentage / 100,
              strokeWidth: strokeWidth,
              backgroundColor: Colors.transparent,
              valueColor: AlwaysStoppedAnimation<Color>(color),
            ),
          ),
          // Percentage text
          Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                '${wearPercentage.toStringAsFixed(0)}%',
                style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                  fontWeight: FontWeight.bold,
                  color: color,
                ),
              ),
              Text(
                AppColors.getWearStatus(wearPercentage),
                style: Theme.of(context).textTheme.labelSmall?.copyWith(
                  color: AppColors.textSecondary,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
