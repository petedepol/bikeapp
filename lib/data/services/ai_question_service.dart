import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;

import '../../core/constants/openai_constants.dart';

/// Service for answering maintenance questions using OpenAI
class AIQuestionService {
  final http.Client _httpClient;

  AIQuestionService({http.Client? httpClient})
      : _httpClient = httpClient ?? http.Client();

  /// Ask a maintenance question about a component
  Future<String> askQuestion({
    required String componentType,
    required String question,
    String? componentName,
    String? brand,
    String? model,
  }) async {
    try {
      final systemPrompt = '''
You are an expert bicycle mechanic.
The user is asking about their ${componentName ?? componentType} ($componentType).
${brand != null ? 'Brand: $brand' : ''}
${model != null ? 'Model: $model' : ''}

Question: $question

Provide a helpful, concise answer specific to this component.
Keep response under 150 words.
Be practical and actionable.
If mentioning tools or products, be specific.
If unsure, say so rather than guessing.
''';

      final response = await _httpClient.post(
        Uri.parse(OpenAIConstants.apiUrl),
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer ${OpenAIConstants.apiKey}',
        },
        body: jsonEncode({
          'model': 'gpt-4o-mini', // Use cheaper model for Q&A
          'messages': [
            {'role': 'system', 'content': systemPrompt},
            {'role': 'user', 'content': question},
          ],
          'max_tokens': 500,
          'temperature': 0.7,
        }),
      );

      if (response.statusCode != 200) {
        debugPrint('OpenAI API error: ${response.statusCode} ${response.body}');
        return 'Sorry, I couldn\'t process your question. Please try again.';
      }

      final responseData = jsonDecode(response.body) as Map<String, dynamic>;
      final choices = responseData['choices'] as List?;

      if (choices == null || choices.isEmpty) {
        return 'Sorry, I couldn\'t generate an answer. Please try again.';
      }

      return choices[0]['message']['content'] as String? ??
          'Sorry, I couldn\'t generate an answer.';
    } catch (e) {
      debugPrint('Error asking question: $e');
      return 'Sorry, an error occurred. Please try again.';
    }
  }
}
