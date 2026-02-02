import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import '../models/component_tip_model.dart';

part 'component_tip_repository.g.dart';

/// Repository for component tips and AI questions
class ComponentTipRepository {
  final SupabaseClient _supabase;

  ComponentTipRepository(this._supabase);

  /// Get tip for a specific component type
  Future<ComponentTipModel?> getTipForComponent(String serviceType) async {
    try {
      final response = await _supabase
          .from('component_tips')
          .select()
          .eq('service_type', serviceType)
          .maybeSingle();

      if (response == null) return null;
      return ComponentTipModel.fromJson(response);
    } catch (e) {
      debugPrint('Error fetching tip for $serviceType: $e');
      return null;
    }
  }

  /// Get all tips
  Future<List<ComponentTipModel>> getAllTips() async {
    try {
      final response = await _supabase
          .from('component_tips')
          .select()
          .order('service_type');

      return (response as List)
          .map((json) => ComponentTipModel.fromJson(json))
          .toList();
    } catch (e) {
      debugPrint('Error fetching all tips: $e');
      return [];
    }
  }

  /// Get cached AI answer for a question
  Future<UserAIQuestionModel?> getCachedQuestion({
    required String userId,
    required String componentType,
    required String question,
  }) async {
    try {
      final response = await _supabase
          .from('user_ai_questions')
          .select()
          .eq('user_id', userId)
          .eq('component_type', componentType)
          .eq('question', question)
          .maybeSingle();

      if (response == null) return null;
      return UserAIQuestionModel.fromJson(response);
    } catch (e) {
      debugPrint('Error fetching cached question: $e');
      return null;
    }
  }

  /// Save a question and its answer
  Future<UserAIQuestionModel?> saveQuestion({
    required String userId,
    required String componentType,
    required String question,
    String? answer,
  }) async {
    try {
      final response = await _supabase
          .from('user_ai_questions')
          .insert({
            'user_id': userId,
            'component_type': componentType,
            'question': question,
            'answer': answer,
          })
          .select()
          .single();

      return UserAIQuestionModel.fromJson(response);
    } catch (e) {
      debugPrint('Error saving question: $e');
      return null;
    }
  }

  /// Update answer for an existing question
  Future<void> updateAnswer({
    required String questionId,
    required String answer,
  }) async {
    try {
      await _supabase
          .from('user_ai_questions')
          .update({'answer': answer})
          .eq('id', questionId);
    } catch (e) {
      debugPrint('Error updating answer: $e');
    }
  }

  /// Get recent questions for a user
  Future<List<UserAIQuestionModel>> getRecentQuestions({
    required String userId,
    int limit = 10,
  }) async {
    try {
      final response = await _supabase
          .from('user_ai_questions')
          .select()
          .eq('user_id', userId)
          .order('asked_at', ascending: false)
          .limit(limit);

      return (response as List)
          .map((json) => UserAIQuestionModel.fromJson(json))
          .toList();
    } catch (e) {
      debugPrint('Error fetching recent questions: $e');
      return [];
    }
  }
}

/// Provider for ComponentTipRepository
@riverpod
ComponentTipRepository componentTipRepository(Ref ref) {
  return ComponentTipRepository(Supabase.instance.client);
}
