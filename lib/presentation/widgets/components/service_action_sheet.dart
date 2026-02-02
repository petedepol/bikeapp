import 'package:flutter/material.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/constants/app_constants.dart';

/// Bottom sheet for service actions (serviced/replaced)
class ServiceActionSheet extends StatefulWidget {
  final String componentName;
  final double currentKm;
  final double currentHours;
  final void Function({
    required bool isReplacement,
    String? notes,
    double? cost,
  }) onConfirm;

  const ServiceActionSheet({
    super.key,
    required this.componentName,
    required this.currentKm,
    required this.currentHours,
    required this.onConfirm,
  });

  static Future<void> show({
    required BuildContext context,
    required String componentName,
    required double currentKm,
    required double currentHours,
    required void Function({
      required bool isReplacement,
      String? notes,
      double? cost,
    }) onConfirm,
  }) {
    return showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: AppColors.surface,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) => ServiceActionSheet(
        componentName: componentName,
        currentKm: currentKm,
        currentHours: currentHours,
        onConfirm: onConfirm,
      ),
    );
  }

  @override
  State<ServiceActionSheet> createState() => _ServiceActionSheetState();
}

class _ServiceActionSheetState extends State<ServiceActionSheet> {
  final _notesController = TextEditingController();
  final _costController = TextEditingController();
  bool _isReplacement = false;

  @override
  void dispose() {
    _notesController.dispose();
    _costController.dispose();
    super.dispose();
  }

  void _handleConfirm() {
    final cost = double.tryParse(_costController.text);
    final notes = _notesController.text.trim();

    widget.onConfirm(
      isReplacement: _isReplacement,
      notes: notes.isNotEmpty ? notes : null,
      cost: cost,
    );

    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(
        bottom: MediaQuery.of(context).viewInsets.bottom,
      ),
      child: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(AppConstants.defaultPadding),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // Handle bar
              Center(
                child: Container(
                  width: 40,
                  height: 4,
                  margin: const EdgeInsets.only(bottom: 16),
                  decoration: BoxDecoration(
                    color: AppColors.border,
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
              ),

              // Title
              Text(
                'Log Service',
                style: Theme.of(context).textTheme.titleLarge,
              ),
              const SizedBox(height: 4),
              Text(
                widget.componentName,
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: AppColors.textSecondary,
                ),
              ),
              const SizedBox(height: 24),

              // Action type toggle
              Text(
                'Action Type',
                style: Theme.of(context).textTheme.titleSmall?.copyWith(
                  color: AppColors.textSecondary,
                ),
              ),
              const SizedBox(height: 12),
              Row(
                children: [
                  Expanded(
                    child: _ActionTypeButton(
                      icon: Icons.check_circle_outline,
                      label: 'Serviced',
                      description: 'Reset service timer',
                      isSelected: !_isReplacement,
                      onTap: () => setState(() => _isReplacement = false),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: _ActionTypeButton(
                      icon: Icons.autorenew,
                      label: 'Replaced',
                      description: 'New component installed',
                      isSelected: _isReplacement,
                      onTap: () => setState(() => _isReplacement = true),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 24),

              // Cost field
              TextFormField(
                controller: _costController,
                keyboardType: const TextInputType.numberWithOptions(decimal: true),
                decoration: const InputDecoration(
                  labelText: 'Cost (optional)',
                  hintText: 'e.g., 25.00',
                  prefixText: '£ ',
                ),
              ),
              const SizedBox(height: 16),

              // Notes field
              TextFormField(
                controller: _notesController,
                maxLines: 2,
                decoration: const InputDecoration(
                  labelText: 'Notes (optional)',
                  hintText: 'Any additional details...',
                ),
              ),
              const SizedBox(height: 8),

              // Current stats info
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: AppColors.background,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Row(
                  children: [
                    Icon(
                      Icons.info_outline,
                      size: 16,
                      color: AppColors.textSecondary,
                    ),
                    const SizedBox(width: 8),
                    Text(
                      'At ${widget.currentKm.toStringAsFixed(0)} km / ${widget.currentHours.toStringAsFixed(1)} hrs',
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                        color: AppColors.textSecondary,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 24),

              // Confirm button
              ElevatedButton(
                onPressed: _handleConfirm,
                child: Text(_isReplacement ? 'Log Replacement' : 'Log Service'),
              ),
              const SizedBox(height: 8),
            ],
          ),
        ),
      ),
    );
  }
}

class _ActionTypeButton extends StatelessWidget {
  final IconData icon;
  final String label;
  final String description;
  final bool isSelected;
  final VoidCallback onTap;

  const _ActionTypeButton({
    required this.icon,
    required this.label,
    required this.description,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: isSelected
              ? AppColors.primary.withValues(alpha: 0.1)
              : AppColors.background,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: isSelected ? AppColors.primary : AppColors.border,
            width: isSelected ? 2 : 1,
          ),
        ),
        child: Column(
          children: [
            Icon(
              icon,
              color: isSelected ? AppColors.primary : AppColors.textSecondary,
              size: 28,
            ),
            const SizedBox(height: 8),
            Text(
              label,
              style: Theme.of(context).textTheme.titleSmall?.copyWith(
                color: isSelected ? AppColors.primary : AppColors.textPrimary,
                fontWeight: isSelected ? FontWeight.w600 : FontWeight.normal,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              description,
              style: Theme.of(context).textTheme.labelSmall?.copyWith(
                color: AppColors.textTertiary,
              ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}
