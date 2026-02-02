import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../data/models/component_tip_model.dart';
import '../data/repositories/component_tip_repository.dart';
import '../data/services/ai_question_service.dart';
import 'auth_provider.dart';

part 'component_tips_provider.g.dart';

/// Provider for AI question service
@riverpod
AIQuestionService aiQuestionService(Ref ref) {
  return AIQuestionService();
}

/// Provider for component tip by service type
@riverpod
Future<ComponentTipModel?> componentTip(Ref ref, String serviceType) async {
  final repository = ref.watch(componentTipRepositoryProvider);
  return repository.getTipForComponent(serviceType);
}

/// Provider for all component tips
@riverpod
Future<List<ComponentTipModel>> allComponentTips(Ref ref) async {
  final repository = ref.watch(componentTipRepositoryProvider);
  return repository.getAllTips();
}

/// State for AI question/answer
class AIQuestionState {
  final bool isLoading;
  final String? answer;
  final String? error;

  const AIQuestionState({
    this.isLoading = false,
    this.answer,
    this.error,
  });

  AIQuestionState copyWith({
    bool? isLoading,
    String? answer,
    String? error,
  }) {
    return AIQuestionState(
      isLoading: isLoading ?? this.isLoading,
      answer: answer ?? this.answer,
      error: error,
    );
  }
}

/// Notifier for asking AI questions
@riverpod
class AIQuestionNotifier extends _$AIQuestionNotifier {
  @override
  AIQuestionState build() {
    return const AIQuestionState();
  }

  /// Ask a question about a component
  Future<void> askQuestion({
    required String componentType,
    required String question,
    String? componentName,
    String? brand,
    String? model,
  }) async {
    state = state.copyWith(isLoading: true, error: null);

    try {
      final repository = ref.read(componentTipRepositoryProvider);
      final authState = ref.read(authStateProvider);
      final userId = authState.valueOrNull?.id;

      // Check for cached answer first
      if (userId != null) {
        final cached = await repository.getCachedQuestion(
          userId: userId,
          componentType: componentType,
          question: question,
        );

        if (cached?.answer != null) {
          state = state.copyWith(
            isLoading: false,
            answer: cached!.answer,
          );
          return;
        }
      }

      // Ask AI
      final service = ref.read(aiQuestionServiceProvider);
      final answer = await service.askQuestion(
        componentType: componentType,
        question: question,
        componentName: componentName,
        brand: brand,
        model: model,
      );

      // Cache the answer
      if (userId != null) {
        await repository.saveQuestion(
          userId: userId,
          componentType: componentType,
          question: question,
          answer: answer,
        );
      }

      state = state.copyWith(
        isLoading: false,
        answer: answer,
      );
    } catch (e) {
      state = state.copyWith(
        isLoading: false,
        error: 'Failed to get answer: $e',
      );
    }
  }

  /// Clear the current answer
  void clear() {
    state = const AIQuestionState();
  }
}
