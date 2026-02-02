import 'package:flutter/material.dart';

import '../../../core/theme/app_colors.dart';
import '../../../data/models/bike_model.dart';

/// Card widget displaying a bike in the bikes list
class BikeCard extends StatelessWidget {
  final BikeModel bike;
  final int? alertCount;
  final VoidCallback? onTap;

  const BikeCard({
    super.key,
    required this.bike,
    this.alertCount,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Bike name and type
              Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          bike.name,
                          style: Theme.of(context).textTheme.titleMedium,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                        const SizedBox(height: 4),
                        Text(
                          _formatStats(),
                          style: Theme.of(context).textTheme.bodySmall?.copyWith(
                            color: AppColors.textSecondary,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const Icon(
                    Icons.chevron_right,
                    color: AppColors.textSecondary,
                  ),
                ],
              ),

              const SizedBox(height: 12),

              // Status indicator
              _buildStatusIndicator(context),
            ],
          ),
        ),
      ),
    );
  }

  String _formatStats() {
    final distance = _formatNumber(bike.totalDistanceKm);
    final hours = bike.totalHours.toStringAsFixed(0);
    return '$distance km · $hours hrs';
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

  Widget _buildStatusIndicator(BuildContext context) {
    if (alertCount == null || alertCount == 0) {
      return Row(
        children: [
          Icon(
            Icons.check_circle,
            size: 16,
            color: AppColors.wearGood,
          ),
          const SizedBox(width: 6),
          Text(
            'All good',
            style: Theme.of(context).textTheme.bodySmall?.copyWith(
              color: AppColors.wearGood,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      );
    }

    return Row(
      children: [
        Icon(
          Icons.warning_amber_rounded,
          size: 16,
          color: AppColors.wearWarning,
        ),
        const SizedBox(width: 6),
        Text(
          '$alertCount ${alertCount == 1 ? 'item' : 'items'} need attention',
          style: Theme.of(context).textTheme.bodySmall?.copyWith(
            color: AppColors.wearWarning,
            fontWeight: FontWeight.w500,
          ),
        ),
      ],
    );
  }
}

/// Compact bike card for selection lists
class BikeCardCompact extends StatelessWidget {
  final BikeModel bike;
  final bool isSelected;
  final VoidCallback? onTap;

  const BikeCardCompact({
    super.key,
    required this.bike,
    this.isSelected = false,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: CircleAvatar(
        backgroundColor: isSelected
            ? AppColors.primary
            : AppColors.surface,
        child: Icon(
          Icons.directions_bike,
          color: isSelected
              ? AppColors.background
              : AppColors.textSecondary,
        ),
      ),
      title: Text(bike.name),
      subtitle: Text(
        '${_formatNumber(bike.totalDistanceKm)} km',
        style: TextStyle(color: AppColors.textSecondary),
      ),
      trailing: isSelected
          ? const Icon(Icons.check, color: AppColors.primary)
          : null,
      onTap: onTap,
    );
  }

  String _formatNumber(double value) {
    if (value >= 1000) {
      return value.toStringAsFixed(0).replaceAllMapped(
        RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))'),
        (match) => '${match[1]},',
      );
    }
    return value.toStringAsFixed(0);
  }
}
