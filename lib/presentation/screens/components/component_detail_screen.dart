import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/constants/app_constants.dart';
import '../../../core/utils/wear_calculator.dart';
import '../../../providers/bikes_provider.dart';
import '../../../providers/components_provider.dart';
import '../../../providers/component_tips_provider.dart';
import '../../../providers/ai_disclaimer_provider.dart';
import '../../widgets/components/wear_progress_bar.dart';
import '../../widgets/components/service_action_sheet.dart';

class ComponentDetailScreen extends ConsumerWidget {
  final String bikeId;
  final String componentId;

  const ComponentDetailScreen({
    super.key,
    required this.bikeId,
    required this.componentId,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final componentAsync = ref.watch(componentWithIntervalProvider(componentId));
    final bikeAsync = ref.watch(bikeByIdProvider(bikeId));
    final historyAsync = ref.watch(serviceHistoryProvider(componentId));

    return Scaffold(
      appBar: AppBar(
        title: componentAsync.when(
          data: (data) => Text(data?.component.name ?? 'Component'),
          loading: () => const Text('Loading...'),
          error: (_, __) => const Text('Error'),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.edit_outlined),
            onPressed: () => context.push(
              '/home/bikes/$bikeId/components/$componentId/edit',
            ),
          ),
          PopupMenuButton<String>(
            onSelected: (value) async {
              if (value == 'delete') {
                final confirmed = await _showDeleteConfirmation(context);
                if (confirmed == true) {
                  await ref.read(componentsNotifierProvider(bikeId).notifier)
                      .deleteComponent(componentId);
                  if (context.mounted) {
                    context.pop();
                  }
                }
              }
            },
            itemBuilder: (context) => [
              const PopupMenuItem(
                value: 'delete',
                child: ListTile(
                  leading: Icon(Icons.delete_outline, color: AppColors.error),
                  title: Text('Delete', style: TextStyle(color: AppColors.error)),
                  contentPadding: EdgeInsets.zero,
                ),
              ),
            ],
          ),
        ],
      ),
      body: componentAsync.when(
        data: (data) {
          if (data == null) {
            return const Center(child: Text('Component not found'));
          }

          return bikeAsync.when(
            data: (bike) {
              if (bike == null) {
                return const Center(child: Text('Bike not found'));
              }

              final component = data.component;
              final interval = data.interval;
              final defaults = component.defaultConfig;

              final intervalType = interval?.type ?? defaults.intervalType;
              final intervalValue = interval?.intervalValue ?? defaults.intervalValue;

              final wearPercentage = WearCalculator.calculateWearPercentage(
                intervalType: intervalType,
                intervalValue: intervalValue,
                currentBikeKm: bike.totalDistanceKm,
                currentBikeHours: bike.totalHours,
                lastServicedDate: interval?.lastServicedDate,
                lastServicedAtKm: interval?.lastServicedAtKm,
                lastServicedAtHours: interval?.lastServicedAtHours,
                installedDate: component.installedDate ?? DateTime.now(),
                installedAtKm: component.installedAtKm,
                installedAtHours: component.installedAtHours,
              );

              final currentUsage = WearCalculator.getCurrentUsage(
                intervalType: intervalType,
                currentBikeKm: bike.totalDistanceKm,
                currentBikeHours: bike.totalHours,
                lastServicedDate: interval?.lastServicedDate,
                lastServicedAtKm: interval?.lastServicedAtKm,
                lastServicedAtHours: interval?.lastServicedAtHours,
                installedDate: component.installedDate ?? DateTime.now(),
                installedAtKm: component.installedAtKm,
                installedAtHours: component.installedAtHours,
              );

              final remaining = WearCalculator.calculateRemaining(
                intervalType: intervalType,
                intervalValue: intervalValue,
                currentBikeKm: bike.totalDistanceKm,
                currentBikeHours: bike.totalHours,
                lastServicedDate: interval?.lastServicedDate,
                lastServicedAtKm: interval?.lastServicedAtKm,
                lastServicedAtHours: interval?.lastServicedAtHours,
                installedDate: component.installedDate ?? DateTime.now(),
                installedAtKm: component.installedAtKm,
                installedAtHours: component.installedAtHours,
              );

              return ListView(
                padding: const EdgeInsets.all(AppConstants.defaultPadding),
                children: [
                  // Wear status card
                  Container(
                    padding: const EdgeInsets.all(24),
                    decoration: BoxDecoration(
                      color: AppColors.surface,
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(color: AppColors.border),
                    ),
                    child: Column(
                      children: [
                        WearProgressCircle(
                          wearPercentage: wearPercentage,
                          size: 140,
                          strokeWidth: 12,
                        ),
                        const SizedBox(height: 16),
                        WearProgressBar(
                          wearPercentage: wearPercentage,
                          intervalType: intervalType,
                          intervalValue: intervalValue,
                          currentUsage: currentUsage,
                        ),
                        const SizedBox(height: 8),
                        Text(
                          remaining.displayString,
                          style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                            color: AppColors.getWearColor(wearPercentage),
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 24),

                  // Action buttons
                  Row(
                    children: [
                      Expanded(
                        child: OutlinedButton.icon(
                          onPressed: () => _showServiceSheet(
                            context,
                            ref,
                            component.name,
                            interval?.id,
                            bike.totalDistanceKm,
                            bike.totalHours,
                          ),
                          icon: const Icon(Icons.check_circle_outline),
                          label: const Text('Serviced'),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: ElevatedButton.icon(
                          onPressed: () => _showServiceSheet(
                            context,
                            ref,
                            component.name,
                            interval?.id,
                            bike.totalDistanceKm,
                            bike.totalHours,
                          ),
                          icon: const Icon(Icons.autorenew),
                          label: const Text('Replaced'),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 32),

                  // Maintenance Tips Section
                  _MaintenanceTipsSection(
                    componentName: component.name,
                    serviceType: component.componentType,
                    defaultTip: defaults.howToTip,
                    brand: component.brand,
                    model: component.model,
                  ),
                  const SizedBox(height: 24),

                  // Service history
                  Text(
                    'Service History',
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                  const SizedBox(height: 12),
                  historyAsync.when(
                    data: (history) {
                      if (history.isEmpty) {
                        return Text(
                          'No service history yet',
                          style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                            color: AppColors.textSecondary,
                          ),
                        );
                      }

                      return Column(
                        children: history.map((entry) {
                          final dateStr = DateFormat('d MMM yyyy').format(entry.actionDate);
                          final isReplacement = entry.actionType.value == 'replaced';

                          return ListTile(
                            leading: CircleAvatar(
                              backgroundColor: isReplacement
                                  ? AppColors.info.withValues(alpha: 0.1)
                                  : AppColors.success.withValues(alpha: 0.1),
                              child: Icon(
                                isReplacement ? Icons.autorenew : Icons.check,
                                color: isReplacement ? AppColors.info : AppColors.success,
                                size: 20,
                              ),
                            ),
                            title: Text(isReplacement ? 'Replaced' : 'Serviced'),
                            subtitle: Text(dateStr),
                            trailing: entry.cost != null
                                ? Text(
                                    '£${entry.cost!.toStringAsFixed(0)}',
                                    style: Theme.of(context).textTheme.bodyMedium,
                                  )
                                : null,
                            contentPadding: EdgeInsets.zero,
                          );
                        }).toList(),
                      );
                    },
                    loading: () => const CircularProgressIndicator(),
                    error: (e, _) => Text('Error: $e'),
                  ),
                ],
              );
            },
            loading: () => const Center(child: CircularProgressIndicator()),
            error: (e, _) => Center(child: Text('Error: $e')),
          );
        },
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, _) => Center(child: Text('Error: $e')),
      ),
    );
  }

  void _showServiceSheet(
    BuildContext context,
    WidgetRef ref,
    String componentName,
    String? intervalId,
    double currentKm,
    double currentHours,
  ) {
    if (intervalId == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('No service interval configured'),
          backgroundColor: AppColors.error,
        ),
      );
      return;
    }

    ServiceActionSheet.show(
      context: context,
      componentName: componentName,
      currentKm: currentKm,
      currentHours: currentHours,
      onConfirm: ({
        required bool isReplacement,
        String? notes,
        double? cost,
      }) async {
        try {
          if (isReplacement) {
            await ref.read(serviceActionsProvider.notifier).markReplaced(
              componentId: componentId,
              intervalId: intervalId,
              atKm: currentKm,
              atHours: currentHours,
              newInstalledAtKm: currentKm,
              newInstalledAtHours: currentHours,
              notes: notes,
              cost: cost,
            );
          } else {
            await ref.read(serviceActionsProvider.notifier).markServiced(
              componentId: componentId,
              intervalId: intervalId,
              atKm: currentKm,
              atHours: currentHours,
              notes: notes,
              cost: cost,
            );
          }

          // Refresh data
          ref.invalidate(componentWithIntervalProvider(componentId));
          ref.invalidate(serviceHistoryProvider(componentId));
          ref.invalidate(componentsNotifierProvider(bikeId));

          if (context.mounted) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(isReplacement ? 'Replacement logged' : 'Service logged'),
                backgroundColor: AppColors.success,
              ),
            );
          }
        } catch (e) {
          if (context.mounted) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text('Error: $e'),
                backgroundColor: AppColors.error,
              ),
            );
          }
        }
      },
    );
  }

  Future<bool?> _showDeleteConfirmation(BuildContext context) {
    return showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Delete Component'),
        content: const Text(
          'Are you sure you want to delete this component? Service history will be permanently deleted.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () => Navigator.pop(context, true),
            style: TextButton.styleFrom(foregroundColor: AppColors.error),
            child: const Text('Delete'),
          ),
        ],
      ),
    );
  }
}

/// Maintenance tips section with video and AI questions
class _MaintenanceTipsSection extends ConsumerStatefulWidget {
  final String componentName;
  final String serviceType;
  final String defaultTip;
  final String? brand;
  final String? model;

  const _MaintenanceTipsSection({
    required this.componentName,
    required this.serviceType,
    required this.defaultTip,
    this.brand,
    this.model,
  });

  @override
  ConsumerState<_MaintenanceTipsSection> createState() =>
      _MaintenanceTipsSectionState();
}

class _MaintenanceTipsSectionState
    extends ConsumerState<_MaintenanceTipsSection> {
  final _questionController = TextEditingController();

  @override
  void dispose() {
    _questionController.dispose();
    super.dispose();
  }

  Future<void> _openVideo(String url) async {
    final uri = Uri.parse(url);
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    }
  }

  Future<void> _askQuestion() async {
    final question = _questionController.text.trim();
    if (question.isEmpty) return;

    // Check if disclaimer has been seen
    final disclaimerSeen = ref.read(aIDisclaimerNotifierProvider).valueOrNull ?? false;

    if (!disclaimerSeen) {
      // Show disclaimer modal
      final accepted = await _showDisclaimerModal();
      if (!accepted) return;

      // Mark as seen
      await ref.read(aIDisclaimerNotifierProvider.notifier).markSeen();
    }

    ref.read(aIQuestionNotifierProvider.notifier).askQuestion(
          componentType: widget.serviceType,
          question: question,
          componentName: widget.componentName,
          brand: widget.brand,
          model: widget.model,
        );
  }

  Future<bool> _showDisclaimerModal() async {
    return await showDialog<bool>(
      context: context,
      barrierDismissible: false,
      builder: (context) => AlertDialog(
        title: Row(
          children: [
            Icon(Icons.auto_awesome, color: AppColors.primary),
            const SizedBox(width: 8),
            const Text('AI Assistant'),
          ],
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Before using the AI assistant, please note:',
              style: TextStyle(fontWeight: FontWeight.w600),
            ),
            const SizedBox(height: 16),
            _buildDisclaimerPoint(
              Icons.warning_amber_rounded,
              'AI can make mistakes',
              'Answers are generated by AI and may not always be accurate.',
            ),
            const SizedBox(height: 12),
            _buildDisclaimerPoint(
              Icons.verified_user_outlined,
              'Verify important information',
              'Always double-check critical maintenance advice.',
            ),
            const SizedBox(height: 12),
            _buildDisclaimerPoint(
              Icons.build_outlined,
              'Consult a professional',
              'For complex repairs or if unsure, visit a qualified mechanic.',
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () => Navigator.pop(context, true),
            child: const Text('I Understand'),
          ),
        ],
      ),
    ) ?? false;
  }

  Widget _buildDisclaimerPoint(IconData icon, String title, String description) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(icon, size: 20, color: AppColors.warning),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: const TextStyle(fontWeight: FontWeight.w500),
              ),
              const SizedBox(height: 2),
              Text(
                description,
                style: TextStyle(
                  fontSize: 12,
                  color: AppColors.textSecondary,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    final tipAsync = ref.watch(componentTipProvider(widget.serviceType));
    final aiState = ref.watch(aIQuestionNotifierProvider);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Tip section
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
              Row(
                children: [
                  Icon(Icons.lightbulb_outline, color: AppColors.warning),
                  const SizedBox(width: 8),
                  Text(
                    'Maintenance Tip',
                    style: Theme.of(context).textTheme.titleSmall,
                  ),
                ],
              ),
              const SizedBox(height: 12),
              tipAsync.when(
                data: (tip) => Text(
                  tip?.tip ?? widget.defaultTip,
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        color: AppColors.textSecondary,
                      ),
                ),
                loading: () => Text(
                  widget.defaultTip,
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        color: AppColors.textSecondary,
                      ),
                ),
                error: (_, __) => Text(
                  widget.defaultTip,
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        color: AppColors.textSecondary,
                      ),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 16),

        // Video link - simple text link
        tipAsync.when(
          data: (tip) {
            if (tip == null || !tip.hasVideo) return const SizedBox.shrink();

            return Padding(
              padding: const EdgeInsets.only(bottom: 16),
              child: GestureDetector(
                onTap: () => _openVideo(tip.videoUrl!),
                child: Row(
                  children: [
                    const Text('🎬 ', style: TextStyle(fontSize: 16)),
                    Expanded(
                      child: Text(
                        tip.videoTitle ?? 'Watch how-to video',
                        style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                              color: AppColors.primary,
                              decoration: TextDecoration.underline,
                            ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    Icon(
                      Icons.open_in_new,
                      size: 16,
                      color: AppColors.primary,
                    ),
                  ],
                ),
              ),
            );
          },
          loading: () => const SizedBox.shrink(),
          error: (_, __) => const SizedBox.shrink(),
        ),

        // AI Question section
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: AppColors.primary.withValues(alpha: 0.05),
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: AppColors.primary.withValues(alpha: 0.2)),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Icon(Icons.auto_awesome, color: AppColors.primary),
                  const SizedBox(width: 8),
                  Text(
                    'Ask AI',
                    style: Theme.of(context).textTheme.titleSmall?.copyWith(
                          color: AppColors.primary,
                        ),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              Row(
                children: [
                  Expanded(
                    child: TextField(
                      controller: _questionController,
                      decoration: InputDecoration(
                        hintText: 'Ask a maintenance question...',
                        hintStyle: TextStyle(color: AppColors.textTertiary),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(8),
                          borderSide: BorderSide(color: AppColors.border),
                        ),
                        contentPadding: const EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 8,
                        ),
                        isDense: true,
                      ),
                      maxLines: 1,
                      textInputAction: TextInputAction.send,
                      onSubmitted: (_) => _askQuestion(),
                    ),
                  ),
                  const SizedBox(width: 8),
                  IconButton(
                    onPressed: aiState.isLoading ? null : _askQuestion,
                    icon: aiState.isLoading
                        ? const SizedBox(
                            width: 20,
                            height: 20,
                            child: CircularProgressIndicator(strokeWidth: 2),
                          )
                        : const Icon(Icons.send),
                    color: AppColors.primary,
                  ),
                ],
              ),

              // AI Answer
              if (aiState.answer != null) ...[
                const SizedBox(height: 12),
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: AppColors.surface,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Icon(
                            Icons.smart_toy,
                            size: 16,
                            color: AppColors.primary,
                          ),
                          const SizedBox(width: 4),
                          Text(
                            'AI Answer',
                            style:
                                Theme.of(context).textTheme.labelSmall?.copyWith(
                                      color: AppColors.primary,
                                    ),
                          ),
                          const Spacer(),
                          GestureDetector(
                            onTap: () {
                              ref
                                  .read(aIQuestionNotifierProvider.notifier)
                                  .clear();
                              _questionController.clear();
                            },
                            child: Icon(
                              Icons.close,
                              size: 16,
                              color: AppColors.textSecondary,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 8),
                      Text(
                        aiState.answer!,
                        style: Theme.of(context).textTheme.bodySmall,
                      ),
                      const SizedBox(height: 12),
                      // AI Disclaimer
                      Container(
                        padding: const EdgeInsets.all(8),
                        decoration: BoxDecoration(
                          color: AppColors.warning.withValues(alpha: 0.1),
                          borderRadius: BorderRadius.circular(6),
                        ),
                        child: Row(
                          children: [
                            Icon(
                              Icons.warning_amber_rounded,
                              size: 14,
                              color: AppColors.warning,
                            ),
                            const SizedBox(width: 6),
                            Expanded(
                              child: Text(
                                'AI can make mistakes. Verify critical info and consult a mechanic if unsure.',
                                style: TextStyle(
                                  fontSize: 11,
                                  color: AppColors.textSecondary,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ],

              // Error
              if (aiState.error != null) ...[
                const SizedBox(height: 8),
                Text(
                  aiState.error!,
                  style: TextStyle(color: AppColors.error, fontSize: 12),
                ),
              ],
            ],
          ),
        ),
      ],
    );
  }
}
