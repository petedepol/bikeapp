import 'package:flutter/material.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/constants/component_defaults.dart';
import '../../../data/models/ai_scan_result_model.dart';
import 'confidence_badge.dart';

/// Card displaying a scanned component with edit options
class ScannedComponentCard extends StatelessWidget {
  final ScannedComponent component;
  final int index;
  final VoidCallback onToggleSelection;
  final VoidCallback onTap;

  const ScannedComponentCard({
    super.key,
    required this.component,
    required this.index,
    required this.onToggleSelection,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final isUnmapped = component.componentType == null;

    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.only(bottom: 12),
        decoration: BoxDecoration(
          color: component.isSelected
              ? AppColors.surface
              : AppColors.surface.withValues(alpha: 0.5),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: component.isSelected
                ? (isUnmapped ? AppColors.warning : AppColors.border)
                : AppColors.border.withValues(alpha: 0.5),
          ),
        ),
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Row(
            children: [
              // Checkbox
              GestureDetector(
                onTap: onToggleSelection,
                child: Container(
                  width: 24,
                  height: 24,
                  decoration: BoxDecoration(
                    color: component.isSelected
                        ? AppColors.primary
                        : AppColors.surfaceLight,
                    borderRadius: BorderRadius.circular(6),
                    border: Border.all(
                      color: component.isSelected
                          ? AppColors.primary
                          : AppColors.border,
                    ),
                  ),
                  child: component.isSelected
                      ? const Icon(
                          Icons.check,
                          size: 16,
                          color: Colors.white,
                        )
                      : null,
                ),
              ),
              const SizedBox(width: 12),

              // Component icon
              Container(
                width: 44,
                height: 44,
                decoration: BoxDecoration(
                  color: component.isSelected
                      ? (isUnmapped
                          ? AppColors.warning.withValues(alpha: 0.1)
                          : AppColors.primary.withValues(alpha: 0.1))
                      : AppColors.surfaceLight,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Icon(
                  _getIconForType(component.componentType),
                  color: component.isSelected
                      ? (isUnmapped ? AppColors.warning : AppColors.primary)
                      : AppColors.textSecondary,
                ),
              ),
              const SizedBox(width: 12),

              // Component details
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            component.displayName,
                            style: TextStyle(
                              fontWeight: FontWeight.w600,
                              color: component.isSelected
                                  ? AppColors.textPrimary
                                  : AppColors.textSecondary,
                            ),
                          ),
                        ),
                        ConfidenceBadge(confidence: component.confidence),
                      ],
                    ),
                    const SizedBox(height: 4),
                    if (component.brand != null || component.model != null)
                      Text(
                        [component.brand, component.model]
                            .where((s) => s != null && s.isNotEmpty)
                            .join(' '),
                        style: Theme.of(context).textTheme.bodySmall?.copyWith(
                              color: AppColors.textSecondary,
                            ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      )
                    else
                      Text(
                        'Tap to add details',
                        style: Theme.of(context).textTheme.bodySmall?.copyWith(
                              color: AppColors.textTertiary,
                              fontStyle: FontStyle.italic,
                            ),
                      ),
                    if (isUnmapped) ...[
                      const SizedBox(height: 4),
                      Text(
                        'Tap to assign component type',
                        style: Theme.of(context).textTheme.bodySmall?.copyWith(
                              color: AppColors.warning,
                              fontWeight: FontWeight.w500,
                            ),
                      ),
                    ],
                  ],
                ),
              ),

              // Edit indicator
              const Icon(
                Icons.chevron_right,
                color: AppColors.textSecondary,
              ),
            ],
          ),
        ),
      ),
    );
  }

  IconData _getIconForType(ComponentType? type) {
    if (type == null) return Icons.help_outline;

    // Use category-based icons
    switch (type.category) {
      case 'suspension':
        return Icons.expand_more;
      case 'drivetrain':
        return Icons.settings;
      case 'brakes':
        return Icons.disc_full;
      case 'wheels':
        return Icons.circle_outlined;
      case 'bearings':
        return Icons.radio_button_checked;
      case 'controls':
        return Icons.tune;
      case 'general':
        return Icons.build;
      default:
        return Icons.help_outline;
    }
  }
}
