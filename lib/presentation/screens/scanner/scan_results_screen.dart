import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/constants/bike_parts.dart';
import '../../../core/constants/component_defaults.dart';
import '../../../data/models/bike_model.dart';
import '../../../providers/bike_scanner_provider.dart';
import '../../../providers/bikes_provider.dart';
import '../../../providers/components_provider.dart';

/// Screen to review AI-scanned parts and edit before saving
class ScanResultsScreen extends ConsumerStatefulWidget {
  const ScanResultsScreen({super.key});

  @override
  ConsumerState<ScanResultsScreen> createState() => _ScanResultsScreenState();
}

class _ScanResultsScreenState extends ConsumerState<ScanResultsScreen> {
  final _bikeNameController = TextEditingController();
  BikeType _selectedBikeType = BikeType.mountain;
  bool _isSaving = false;
  bool _showAllParts = false;

  @override
  void dispose() {
    _bikeNameController.dispose();
    super.dispose();
  }

  Future<void> _saveAll() async {
    final bikeName = _bikeNameController.text.trim();
    if (bikeName.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Please enter a bike name'),
          backgroundColor: AppColors.error,
        ),
      );
      return;
    }

    setState(() => _isSaving = true);

    try {
      // Create the bike
      final bike = await ref.read(bikesNotifierProvider.notifier).addBike(
            name: bikeName,
            bikeType: _selectedBikeType.value,
          );
      final bikeId = bike.id;

      // Add components from all identified parts
      final state = ref.read(bikeScannerNotifierProvider);

      for (final scannedPart in state.allParts) {
        if (!scannedPart.isIdentified) continue;

        final serviceTypes = BikePartsConfig.getServiceTypes(scannedPart.part);

        for (final config in serviceTypes) {
          // Skip if display only
          if (config.isDisplayOnly) continue;

          // Skip if user disabled this service type
          if (!(scannedPart.enabledServiceTypes[config.componentType] ?? true)) {
            continue;
          }

          // Use the part name for all service types
          final componentName = scannedPart.displayName;

          // Get custom interval if set
          // Only pass customInterval if user actually set one (AI interval is already
          // factored into the default in ComponentDefaults, unless it was overridden)
          final customInterval = scannedPart.customIntervals[config.componentType];

          await ref.read(componentsNotifierProvider(bikeId).notifier).addComponent(
                name: componentName,
                componentType: config.componentType,
                brand: scannedPart.brand,
                model: scannedPart.model,
                installedAtKm: 0,
                installedAtHours: 0,
                customIntervalValue: customInterval,
              );
        }
      }

      // Reset scanner and navigate to the bike
      ref.read(bikeScannerNotifierProvider.notifier).reset();

      if (mounted) {
        context.go('/home/bikes/$bikeId');
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Added $bikeName'),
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
        setState(() => _isSaving = false);
      }
    }
  }

  void _editPart(ScannedPart part) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => _PartEditScreen(part: part),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(bikeScannerNotifierProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Scan Results'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => context.pop(),
        ),
      ),
      body: Column(
        children: [
          // Bike info section
          Container(
            padding: const EdgeInsets.all(16),
            color: AppColors.surface,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Bike Details',
                  style: Theme.of(context).textTheme.titleMedium,
                ),
                const SizedBox(height: 12),
                TextFormField(
                  controller: _bikeNameController,
                  decoration: const InputDecoration(
                    labelText: 'Bike Name',
                    hintText: 'e.g., My Mountain Bike',
                    prefixIcon: Icon(Icons.directions_bike),
                  ),
                  textCapitalization: TextCapitalization.words,
                ),
                const SizedBox(height: 12),
                Wrap(
                  spacing: 8,
                  children: BikeType.values.map((type) {
                    final isSelected = _selectedBikeType == type;
                    return ChoiceChip(
                      label: Text(type.displayName),
                      selected: isSelected,
                      onSelected: (selected) {
                        if (selected) {
                          setState(() => _selectedBikeType = type);
                        }
                      },
                      selectedColor: AppColors.primary.withValues(alpha:0.2),
                    );
                  }).toList(),
                ),
              ],
            ),
          ),
          const Divider(height: 1),

          // Stats and toggle
          Padding(
            padding: const EdgeInsets.all(16),
            child: Row(
              children: [
                Text(
                  'Components',
                  style: Theme.of(context).textTheme.titleMedium,
                ),
                const SizedBox(width: 8),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  decoration: BoxDecoration(
                    color: AppColors.primary.withValues(alpha:0.1),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Text(
                    '${state.identifiedCount} identified',
                    style: TextStyle(
                      color: AppColors.primary,
                      fontWeight: FontWeight.w600,
                      fontSize: 12,
                    ),
                  ),
                ),
                const Spacer(),
                Flexible(
                  child: TextButton(
                    onPressed: () => setState(() => _showAllParts = !_showAllParts),
                    child: Text(
                      _showAllParts ? 'Show identified only' : 'Show all parts',
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                ),
              ],
            ),
          ),

          // Parts list by category
          Expanded(
            child: ListView(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              children: [
                for (final category in ComponentCategory.orderedCategories)
                  _buildCategorySection(context, state, category),
              ],
            ),
          ),
        ],
      ),
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: ElevatedButton.icon(
            onPressed: _isSaving ? null : _saveAll,
            icon: _isSaving
                ? const SizedBox(
                    width: 20,
                    height: 20,
                    child: CircularProgressIndicator(
                      strokeWidth: 2,
                      color: Colors.white,
                    ),
                  )
                : const Icon(Icons.save),
            label: Text(_isSaving ? 'Saving...' : 'Save Bike'),
            style: ElevatedButton.styleFrom(
              padding: const EdgeInsets.symmetric(vertical: 16),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildCategorySection(
    BuildContext context,
    BikeScannerState state,
    String category,
  ) {
    final categoryParts = BikePart.byCategory(category)
        .map((p) => state.scannedParts[p]!)
        .where((p) => _showAllParts || p.isIdentified)
        .toList();

    if (categoryParts.isEmpty) return const SizedBox.shrink();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.only(top: 16, bottom: 8),
          child: Text(
            ComponentCategory.displayNames[category] ?? category,
            style: Theme.of(context).textTheme.titleSmall?.copyWith(
                  color: AppColors.textSecondary,
                  fontWeight: FontWeight.w600,
                ),
          ),
        ),
        ...categoryParts.map((part) => _PartCard(
              part: part,
              onTap: () => _editPart(part),
            )),
      ],
    );
  }
}

/// Card showing a scanned part
class _PartCard extends StatelessWidget {
  final ScannedPart part;
  final VoidCallback onTap;

  const _PartCard({
    required this.part,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final isDisplayOnly = BikePartsConfig.isDisplayOnly(part.part);

    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.only(bottom: 8),
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: AppColors.surface,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: part.isIdentified
                ? (isDisplayOnly ? AppColors.border : AppColors.primary.withValues(alpha:0.3))
                : AppColors.border.withValues(alpha:0.5),
          ),
        ),
        child: Row(
          children: [
            // Status indicator
            Container(
              width: 36,
              height: 36,
              decoration: BoxDecoration(
                color: part.isIdentified
                    ? AppColors.success.withValues(alpha:0.1)
                    : AppColors.surface,
                borderRadius: BorderRadius.circular(8),
              ),
              child: Icon(
                part.isIdentified ? Icons.check_circle : Icons.add_circle_outline,
                color: part.isIdentified ? AppColors.success : AppColors.textSecondary,
                size: 20,
              ),
            ),
            const SizedBox(width: 12),

            // Part info
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Text(
                        part.part.displayName,
                        style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                              fontWeight: FontWeight.w600,
                            ),
                      ),
                      if (isDisplayOnly) ...[
                        const SizedBox(width: 6),
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                          decoration: BoxDecoration(
                            color: AppColors.textSecondary.withValues(alpha:0.1),
                            borderRadius: BorderRadius.circular(4),
                          ),
                          child: Text(
                            'Info only',
                            style: TextStyle(
                              fontSize: 10,
                              color: AppColors.textSecondary,
                            ),
                          ),
                        ),
                      ],
                    ],
                  ),
                  if (part.isIdentified && part.displayName != part.part.displayName) ...[
                    const SizedBox(height: 2),
                    Text(
                      part.displayName,
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                            color: AppColors.textSecondary,
                          ),
                    ),
                  ],
                  if (part.isIdentified && part.confidence != null) ...[
                    const SizedBox(height: 4),
                    _ConfidenceBadge(confidence: part.confidence!),
                  ],
                  if (!part.isIdentified)
                    Text(
                      'Tap to add',
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                            color: AppColors.textSecondary,
                            fontStyle: FontStyle.italic,
                          ),
                    ),
                ],
              ),
            ),

            // Arrow
            Icon(
              Icons.chevron_right,
              color: AppColors.textSecondary.withValues(alpha:0.5),
              size: 20,
            ),
          ],
        ),
      ),
    );
  }
}

/// Confidence badge
class _ConfidenceBadge extends StatelessWidget {
  final String confidence;

  const _ConfidenceBadge({required this.confidence});

  @override
  Widget build(BuildContext context) {
    Color color;
    switch (confidence.toLowerCase()) {
      case 'high':
        color = AppColors.success;
        break;
      case 'medium':
        color = AppColors.warning;
        break;
      default:
        color = AppColors.textSecondary;
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
      decoration: BoxDecoration(
        color: color.withValues(alpha:0.1),
        borderRadius: BorderRadius.circular(6),
      ),
      child: Text(
        confidence,
        style: TextStyle(
          fontSize: 10,
          color: color,
          fontWeight: FontWeight.w500,
        ),
      ),
    );
  }
}

/// Screen to edit a single part's details
class _PartEditScreen extends ConsumerStatefulWidget {
  final ScannedPart part;

  const _PartEditScreen({required this.part});

  @override
  ConsumerState<_PartEditScreen> createState() => _PartEditScreenState();
}

class _PartEditScreenState extends ConsumerState<_PartEditScreen> {
  late TextEditingController _brandController;
  late TextEditingController _modelController;
  late Map<ComponentType, TextEditingController> _intervalControllers;

  @override
  void initState() {
    super.initState();
    _brandController = TextEditingController(text: widget.part.brand);
    _modelController = TextEditingController(text: widget.part.model);
    _initIntervalControllers();
  }

  void _initIntervalControllers() {
    _intervalControllers = {};
    final serviceTypes = BikePartsConfig.getServiceTypes(widget.part.part);
    for (final config in serviceTypes) {
      if (config.isDisplayOnly) continue;
      final defaults = ComponentDefaults.getDefault(config.componentType);

      // Determine the interval value:
      // 1. Use custom interval if set by user
      // 2. Use AI suggestion for THIS specific service type
      // 3. Fall back to system default for this specific ComponentType
      int? currentInterval = widget.part.customIntervals[config.componentType];

      if (currentInterval == null) {
        // Get AI suggestion for THIS specific service type
        final aiInterval = widget.part.aiSuggestedIntervals[config.componentType];
        if (aiInterval?.value != null) {
          currentInterval = aiInterval!.value;
        } else {
          currentInterval = defaults.intervalValue;
        }
      }

      _intervalControllers[config.componentType] =
          TextEditingController(text: currentInterval.toString());
    }
  }

  @override
  void dispose() {
    _brandController.dispose();
    _modelController.dispose();
    for (final controller in _intervalControllers.values) {
      controller.dispose();
    }
    super.dispose();
  }

  void _save() {
    final notifier = ref.read(bikeScannerNotifierProvider.notifier);

    notifier.updatePart(
      widget.part.part,
      brand: _brandController.text.trim().isNotEmpty ? _brandController.text.trim() : null,
      model: _modelController.text.trim().isNotEmpty ? _modelController.text.trim() : null,
      isIdentified: true,
    );

    // Save interval values
    for (final entry in _intervalControllers.entries) {
      final value = int.tryParse(entry.value.text);
      notifier.setInterval(widget.part.part, entry.key, value);
    }

    Navigator.pop(context);
  }

  void _remove() {
    ref.read(bikeScannerNotifierProvider.notifier).markAsNotIdentified(widget.part.part);
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(bikeScannerNotifierProvider);
    final currentPart = state.scannedParts[widget.part.part]!;
    final serviceTypes = BikePartsConfig.getServiceTypes(widget.part.part);
    final isDisplayOnly = BikePartsConfig.isDisplayOnly(widget.part.part);

    return Scaffold(
      appBar: AppBar(
        title: Text(widget.part.part.displayName),
        actions: [
          if (widget.part.isIdentified)
            IconButton(
              icon: const Icon(Icons.delete_outline),
              onPressed: _remove,
              tooltip: 'Remove part',
            ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          // Brand & Model
          TextFormField(
            controller: _brandController,
            decoration: const InputDecoration(
              labelText: 'Brand',
              hintText: 'e.g., Fox, RockShox, Shimano',
            ),
            textCapitalization: TextCapitalization.words,
          ),
          const SizedBox(height: 16),
          TextFormField(
            controller: _modelController,
            decoration: const InputDecoration(
              labelText: 'Model',
              hintText: 'e.g., 36 Factory, Pike Ultimate, XTR M9100',
            ),
            textCapitalization: TextCapitalization.words,
          ),

          if (!isDisplayOnly && serviceTypes.isNotEmpty) ...[
            const SizedBox(height: 24),
            Text(
              'Service Types',
              style: Theme.of(context).textTheme.titleMedium,
            ),
            const SizedBox(height: 8),
            Text(
              'Select which services to track and set intervals',
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: AppColors.textSecondary,
                  ),
            ),
            const SizedBox(height: 12),

            ...serviceTypes.where((c) => !c.isDisplayOnly).map((config) {
              final isEnabled = currentPart.enabledServiceTypes[config.componentType] ?? true;
              final defaults = ComponentDefaults.getDefault(config.componentType);
              final unit = defaults.intervalType.displayUnit;
              final controller = _intervalControllers[config.componentType];
              // Get AI suggestion for THIS specific service type
              final aiInterval = currentPart.aiSuggestedIntervals[config.componentType];
              final brandName = currentPart.brand ?? widget.part.part.displayName;

              return Container(
                margin: const EdgeInsets.only(bottom: 12),
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: isEnabled ? AppColors.surface : AppColors.surface.withValues(alpha: 0.5),
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(
                    color: isEnabled ? AppColors.border : AppColors.border.withValues(alpha: 0.5),
                  ),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Checkbox + name + interval input
                    Row(
                      children: [
                        SizedBox(
                          width: 24,
                          height: 24,
                          child: Checkbox(
                            value: isEnabled,
                            onChanged: (value) {
                              ref
                                  .read(bikeScannerNotifierProvider.notifier)
                                  .toggleServiceType(widget.part.part, config.componentType);
                            },
                          ),
                        ),
                        const SizedBox(width: 8),
                        Expanded(
                          child: Text(
                            config.displayName,
                            style: TextStyle(
                              color: isEnabled ? AppColors.textPrimary : AppColors.textSecondary,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ),
                        if (controller != null) ...[
                          SizedBox(
                            width: 70,
                            child: TextField(
                              controller: controller,
                              enabled: isEnabled,
                              keyboardType: TextInputType.number,
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                color: isEnabled ? AppColors.textPrimary : AppColors.textSecondary,
                              ),
                              decoration: InputDecoration(
                                isDense: true,
                                contentPadding: const EdgeInsets.symmetric(
                                  horizontal: 8,
                                  vertical: 10,
                                ),
                                border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(8),
                                ),
                                filled: true,
                                fillColor: isEnabled
                                    ? AppColors.background
                                    : AppColors.surface.withValues(alpha: 0.5),
                              ),
                            ),
                          ),
                          const SizedBox(width: 8),
                          Text(
                            unit,
                            style: TextStyle(
                              color: AppColors.textSecondary,
                              fontSize: 14,
                            ),
                          ),
                        ],
                      ],
                    ),

                    // AI suggestion hint
                    if (isEnabled && aiInterval != null && aiInterval.value != null) ...[
                      const SizedBox(height: 8),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                        decoration: BoxDecoration(
                          color: AppColors.primary.withValues(alpha: 0.08),
                          borderRadius: BorderRadius.circular(6),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text(
                              '💡 ',
                              style: TextStyle(fontSize: 12),
                            ),
                            Flexible(
                              child: Text(
                                'AI suggests: ${aiInterval.value} ${aiInterval.unit}${aiInterval.source != null ? ' (${aiInterval.source == 'manufacturer' ? '$brandName recommendation' : 'industry standard'})' : ''}',
                                style: TextStyle(
                                  color: AppColors.primary,
                                  fontSize: 12,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ] else if (isEnabled) ...[
                      const SizedBox(height: 8),
                      Text(
                        'Default: ${defaults.intervalValue} $unit',
                        style: TextStyle(
                          color: AppColors.textSecondary,
                          fontSize: 12,
                        ),
                      ),
                    ],
                  ],
                ),
              );
            }),
          ],

          if (isDisplayOnly) ...[
            const SizedBox(height: 24),
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: AppColors.primary.withValues(alpha: 0.05),
                borderRadius: BorderRadius.circular(8),
                border: Border.all(color: AppColors.primary.withValues(alpha: 0.2)),
              ),
              child: Row(
                children: [
                  Icon(Icons.info_outline, color: AppColors.primary, size: 20),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      'This part is for reference only and won\'t be tracked for service intervals.',
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                            color: AppColors.primary,
                          ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ],
      ),
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: ElevatedButton(
            onPressed: _save,
            child: const Text('Save'),
          ),
        ),
      ),
    );
  }
}
