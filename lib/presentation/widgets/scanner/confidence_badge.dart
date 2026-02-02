import 'package:flutter/material.dart';

import '../../../core/theme/app_colors.dart';
import '../../../data/models/ai_scan_result_model.dart';

/// Badge showing confidence level for AI-identified components
class ConfidenceBadge extends StatelessWidget {
  final ScanConfidence confidence;

  const ConfidenceBadge({
    super.key,
    required this.confidence,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: _backgroundColor,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: _borderColor),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            _icon,
            size: 12,
            color: _textColor,
          ),
          const SizedBox(width: 4),
          Text(
            confidence.displayName,
            style: TextStyle(
              fontSize: 11,
              fontWeight: FontWeight.w600,
              color: _textColor,
            ),
          ),
        ],
      ),
    );
  }

  Color get _backgroundColor {
    switch (confidence) {
      case ScanConfidence.high:
        return AppColors.success.withValues(alpha: 0.1);
      case ScanConfidence.medium:
        return AppColors.warning.withValues(alpha: 0.1);
      case ScanConfidence.low:
        return AppColors.textSecondary.withValues(alpha: 0.1);
    }
  }

  Color get _borderColor {
    switch (confidence) {
      case ScanConfidence.high:
        return AppColors.success.withValues(alpha: 0.3);
      case ScanConfidence.medium:
        return AppColors.warning.withValues(alpha: 0.3);
      case ScanConfidence.low:
        return AppColors.textSecondary.withValues(alpha: 0.3);
    }
  }

  Color get _textColor {
    switch (confidence) {
      case ScanConfidence.high:
        return AppColors.success;
      case ScanConfidence.medium:
        return AppColors.warning;
      case ScanConfidence.low:
        return AppColors.textSecondary;
    }
  }

  IconData get _icon {
    switch (confidence) {
      case ScanConfidence.high:
        return Icons.verified;
      case ScanConfidence.medium:
        return Icons.help_outline;
      case ScanConfidence.low:
        return Icons.help_outline;
    }
  }
}
