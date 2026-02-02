import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/constants/app_constants.dart';
import '../../../core/constants/component_defaults.dart';
import '../../../providers/bikes_provider.dart';
import '../../../providers/components_provider.dart';

class AddEditComponentScreen extends ConsumerStatefulWidget {
  final String bikeId;
  final String? componentId;

  const AddEditComponentScreen({
    super.key,
    required this.bikeId,
    this.componentId,
  });

  @override
  ConsumerState<AddEditComponentScreen> createState() =>
      _AddEditComponentScreenState();
}

class _AddEditComponentScreenState extends ConsumerState<AddEditComponentScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _brandController = TextEditingController();
  final _modelController = TextEditingController();
  ComponentType? _selectedType;
  bool _isLoading = false;

  bool get isEditing => widget.componentId != null;

  @override
  void dispose() {
    _nameController.dispose();
    _brandController.dispose();
    _modelController.dispose();
    super.dispose();
  }

  Future<void> _handleSubmit() async {
    if (!_formKey.currentState!.validate()) return;
    if (_selectedType == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Please select a component type'),
          backgroundColor: AppColors.error,
        ),
      );
      return;
    }

    setState(() => _isLoading = true);

    try {
      // Get current bike totals to set as installation point
      final bike = await ref.read(bikeByIdProvider(widget.bikeId).future);
      final currentKm = bike?.totalDistanceKm ?? 0;
      final currentHours = bike?.totalHours ?? 0;

      final name = _nameController.text.trim().isNotEmpty
          ? _nameController.text.trim()
          : ComponentDefaults.getDefault(_selectedType!).displayName;

      await ref.read(componentsNotifierProvider(widget.bikeId).notifier).addComponent(
        name: name,
        componentType: _selectedType!,
        brand: _brandController.text.trim().isNotEmpty
            ? _brandController.text.trim()
            : null,
        model: _modelController.text.trim().isNotEmpty
            ? _modelController.text.trim()
            : null,
        installedAtKm: currentKm,
        installedAtHours: currentHours,
      );

      if (mounted) {
        // Reset form fields before popping to ensure fresh state on next Add
        _nameController.clear();
        _brandController.clear();
        _modelController.clear();
        setState(() => _selectedType = null);

        context.pop();
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Component added'),
            backgroundColor: AppColors.success,
          ),
        );
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Error: $e'),
            backgroundColor: AppColors.error,
          ),
        );
      }
    } finally {
      if (mounted) {
        setState(() => _isLoading = false);
      }
    }
  }

  void _showComponentTypePicker() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: AppColors.surface,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) => DraggableScrollableSheet(
        initialChildSize: 0.7,
        maxChildSize: 0.9,
        minChildSize: 0.5,
        expand: false,
        builder: (context, scrollController) => Column(
          children: [
            Padding(
              padding: const EdgeInsets.all(16),
              child: Row(
                children: [
                  Text(
                    'Select Component Type',
                    style: Theme.of(context).textTheme.titleLarge,
                  ),
                  const Spacer(),
                  IconButton(
                    icon: const Icon(Icons.close),
                    onPressed: () => Navigator.pop(context),
                  ),
                ],
              ),
            ),
            const Divider(height: 1),
            Expanded(
              child: ListView.builder(
                controller: scrollController,
                itemCount: ComponentType.values.length,
                itemBuilder: (context, index) {
                  final type = ComponentType.values[index];
                  final defaults = ComponentDefaults.getDefault(type);
                  final isSelected = _selectedType == type;

                  return ListTile(
                    leading: CircleAvatar(
                      backgroundColor: isSelected
                          ? AppColors.primary
                          : AppColors.surfaceLight,
                      child: Icon(
                        _getIconForType(type),
                        color: isSelected
                            ? AppColors.background
                            : AppColors.textSecondary,
                        size: 20,
                      ),
                    ),
                    title: Text(defaults.displayName),
                    subtitle: Text(
                      '${defaults.intervalValue} ${defaults.intervalType.displayUnit}',
                      style: TextStyle(color: AppColors.textSecondary),
                    ),
                    trailing: isSelected
                        ? const Icon(Icons.check, color: AppColors.primary)
                        : null,
                    onTap: () {
                      setState(() {
                        _selectedType = type;
                        if (_nameController.text.isEmpty) {
                          _nameController.text = defaults.displayName;
                        }
                      });
                      Navigator.pop(context);
                    },
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  IconData _getIconForType(ComponentType type) {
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

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(isEditing ? 'Edit Component' : 'Add Component'),
      ),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(AppConstants.defaultPadding),
          children: [
            // Component type selector
            Text(
              'Component Type',
              style: Theme.of(context).textTheme.titleSmall?.copyWith(
                color: AppColors.textSecondary,
              ),
            ),
            const SizedBox(height: 8),
            InkWell(
              onTap: _showComponentTypePicker,
              borderRadius: BorderRadius.circular(10),
              child: Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: AppColors.surface,
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(color: AppColors.border),
                ),
                child: Row(
                  children: [
                    if (_selectedType != null) ...[
                      Icon(
                        _getIconForType(_selectedType!),
                        color: AppColors.primary,
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Text(
                          ComponentDefaults.getDefault(_selectedType!).displayName,
                          style: Theme.of(context).textTheme.bodyLarge,
                        ),
                      ),
                    ] else ...[
                      Icon(
                        Icons.add_circle_outline,
                        color: AppColors.textSecondary,
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Text(
                          'Select component type',
                          style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                            color: AppColors.textSecondary,
                          ),
                        ),
                      ),
                    ],
                    const Icon(Icons.chevron_right),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 24),

            // Component name
            TextFormField(
              controller: _nameController,
              decoration: const InputDecoration(
                labelText: 'Name (optional)',
                hintText: 'e.g., Fox 36 Factory',
              ),
              textCapitalization: TextCapitalization.words,
            ),
            const SizedBox(height: 16),

            // Brand
            TextFormField(
              controller: _brandController,
              decoration: const InputDecoration(
                labelText: 'Brand (optional)',
                hintText: 'e.g., Fox, SRAM, Shimano',
              ),
              textCapitalization: TextCapitalization.words,
            ),
            const SizedBox(height: 16),

            // Model
            TextFormField(
              controller: _modelController,
              decoration: const InputDecoration(
                labelText: 'Model (optional)',
                hintText: 'e.g., XX Eagle, XTR',
              ),
              textCapitalization: TextCapitalization.words,
            ),
            const SizedBox(height: 24),

            // Default interval info
            if (_selectedType != null)
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: AppColors.surface,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: AppColors.border),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Default Service Interval',
                      style: Theme.of(context).textTheme.titleSmall,
                    ),
                    const SizedBox(height: 8),
                    Row(
                      children: [
                        Icon(Icons.timer_outlined, color: AppColors.primary),
                        const SizedBox(width: 8),
                        Text(
                          '${ComponentDefaults.getDefault(_selectedType!).intervalValue} ${ComponentDefaults.getDefault(_selectedType!).intervalType.displayUnit}',
                          style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                            color: AppColors.primary,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    Text(
                      ComponentDefaults.getDefault(_selectedType!).description,
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                        color: AppColors.textSecondary,
                      ),
                    ),
                  ],
                ),
              ),
          ],
        ),
      ),
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(AppConstants.defaultPadding),
          child: ElevatedButton(
            onPressed: _isLoading ? null : _handleSubmit,
            child: _isLoading
                ? const SizedBox(
                    width: 20,
                    height: 20,
                    child: CircularProgressIndicator(
                      strokeWidth: 2,
                      color: AppColors.background,
                    ),
                  )
                : Text(isEditing ? 'Save Changes' : 'Add Component'),
          ),
        ),
      ),
    );
  }
}
