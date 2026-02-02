import 'dart:convert';
import 'dart:io';
import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;

import '../../core/constants/openai_constants.dart';
import '../../core/utils/component_type_mapper.dart';
import '../models/ai_scan_result_model.dart';

/// Data class for parsed service interval from AI response
class ServiceIntervalData {
  final int? hours;
  final int? km;
  final String? source;

  const ServiceIntervalData({this.hours, this.km, this.source});
}

/// Service for analyzing bike images using OpenAI's GPT-4o Vision API
class OpenAIVisionService {
  final http.Client _httpClient;

  OpenAIVisionService({http.Client? httpClient})
      : _httpClient = httpClient ?? http.Client();

  /// Analyze bike images and identify components
  /// Takes a list of image file paths and returns identified components
  Future<BikeScanResult> analyzeImages(List<String> imagePaths) async {
    if (imagePaths.isEmpty) {
      return const BikeScanResult(
        error: 'No images provided',
        isComplete: true,
      );
    }

    try {
      // Convert images to base64
      final imageContents = <Map<String, dynamic>>[];

      for (final path in imagePaths) {
        final file = File(path);
        if (!await file.exists()) {
          debugPrint('Image file not found: $path');
          continue;
        }

        final bytes = await file.readAsBytes();
        final base64Image = base64Encode(bytes);

        // Determine image type
        String mediaType = 'image/jpeg';
        if (path.toLowerCase().endsWith('.png')) {
          mediaType = 'image/png';
        } else if (path.toLowerCase().endsWith('.gif')) {
          mediaType = 'image/gif';
        } else if (path.toLowerCase().endsWith('.webp')) {
          mediaType = 'image/webp';
        }

        imageContents.add({
          'type': 'image_url',
          'image_url': {
            'url': 'data:$mediaType;base64,$base64Image',
            'detail': 'high',
          },
        });
      }

      if (imageContents.isEmpty) {
        return const BikeScanResult(
          error: 'Could not load any images',
          isComplete: true,
        );
      }

      // Build the messages for the API
      final messages = [
        {
          'role': 'system',
          'content': OpenAIConstants.systemPrompt,
        },
        {
          'role': 'user',
          'content': [
            {
              'type': 'text',
              'text':
                  'Please analyze ${imageContents.length == 1 ? "this bicycle image" : "these ${imageContents.length} bicycle images"} and identify all visible components.',
            },
            ...imageContents,
          ],
        },
      ];

      // Make the API request
      final response = await _httpClient.post(
        Uri.parse(OpenAIConstants.apiUrl),
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer ${OpenAIConstants.apiKey}',
        },
        body: jsonEncode({
          'model': OpenAIConstants.model,
          'messages': messages,
          'max_tokens': OpenAIConstants.maxTokens,
        }),
      );

      if (response.statusCode != 200) {
        debugPrint('OpenAI API error: ${response.statusCode} ${response.body}');
        return BikeScanResult(
          error: 'API error: ${response.statusCode}',
          isComplete: true,
        );
      }

      // Parse the response
      final responseData = jsonDecode(response.body) as Map<String, dynamic>;
      final choices = responseData['choices'] as List?;

      if (choices == null || choices.isEmpty) {
        return const BikeScanResult(
          error: 'No response from AI',
          isComplete: true,
        );
      }

      final messageContent =
          choices[0]['message']['content'] as String? ?? '';

      debugPrint('AI Response: $messageContent');

      // Parse the JSON response
      return _parseComponentsFromResponse(messageContent);
    } catch (e, stack) {
      debugPrint('Error analyzing images: $e');
      debugPrint('Stack: $stack');
      return BikeScanResult(
        error: 'Error: $e',
        isComplete: true,
      );
    }
  }

  /// Parse components from the AI's JSON response
  /// Expands generic types (fork, drivetrain, etc.) into specific service types
  BikeScanResult _parseComponentsFromResponse(String responseText) {
    try {
      // Try to extract JSON from the response
      String jsonText = responseText.trim();

      // Remove markdown code blocks if present
      if (jsonText.startsWith('```json')) {
        jsonText = jsonText.substring(7);
      } else if (jsonText.startsWith('```')) {
        jsonText = jsonText.substring(3);
      }
      if (jsonText.endsWith('```')) {
        jsonText = jsonText.substring(0, jsonText.length - 3);
      }
      jsonText = jsonText.trim();

      // Parse the JSON
      final data = jsonDecode(jsonText) as Map<String, dynamic>;
      final componentsJson = data['components'] as List? ?? [];

      final components = <ScannedComponent>[];

      for (final item in componentsJson) {
        if (item is Map<String, dynamic>) {
          final rawType = item['type'] as String? ?? 'unknown';
          final brand = item['brand'] as String?;
          final model = item['model'] as String?;
          final confidenceStr = item['confidence'] as String? ?? 'low';

          // Parse new service_intervals array format
          final serviceIntervalsJson = item['service_intervals'] as List?;
          Map<String, ServiceIntervalData>? typeSpecificIntervals;

          if (serviceIntervalsJson != null && serviceIntervalsJson.isNotEmpty) {
            typeSpecificIntervals = {};
            for (final interval in serviceIntervalsJson) {
              if (interval is Map<String, dynamic>) {
                final serviceType = interval['service_type'] as String?;
                if (serviceType != null) {
                  typeSpecificIntervals[serviceType] = ServiceIntervalData(
                    hours: interval['interval_hours'] as int?,
                    km: interval['interval_km'] as int?,
                    source: interval['source'] as String?,
                  );
                }
              }
            }
          }

          // Legacy fallback: parse old flat interval fields
          final legacyIntervalKm = (item['suggested_interval_km'] ?? item['service_interval_km']) as int?;
          final legacyIntervalHours = (item['suggested_interval_hours'] ?? item['service_interval_hours']) as int?;
          final legacyIntervalSource = item['interval_source'] as String?;

          // Expand the component into multiple service types if applicable
          final expandedComponents = ComponentTypeMapper.expand(
            rawType: rawType,
            brand: brand,
            model: model,
            confidence: confidenceStr,
            serviceIntervalKm: legacyIntervalKm,
            serviceIntervalHours: legacyIntervalHours,
            typeSpecificIntervals: typeSpecificIntervals,
          );

          // Convert ExpandedComponent to ScannedComponent
          for (final expanded in expandedComponents) {
            components.add(ScannedComponent(
              rawType: rawType,
              componentType: expanded.type,
              brand: expanded.brand,
              model: expanded.model,
              confidence: ScanConfidence.fromString(expanded.confidence),
              serviceIntervalKm: expanded.serviceIntervalKm,
              serviceIntervalHours: expanded.serviceIntervalHours,
              intervalSource: expanded.intervalSource ?? legacyIntervalSource,
            ));
          }

          // If no expansion found, try simple mapping
          if (expandedComponents.isEmpty) {
            final mappedType = ComponentTypeMapper.map(rawType);
            if (mappedType != null) {
              // Try to get type-specific interval for single mapping
              final typeKey = mappedType.value;
              final specificInterval = typeSpecificIntervals?[typeKey];

              components.add(ScannedComponent(
                rawType: rawType,
                componentType: mappedType,
                brand: brand,
                model: model,
                confidence: ScanConfidence.fromString(confidenceStr),
                serviceIntervalKm: specificInterval?.km ?? legacyIntervalKm,
                serviceIntervalHours: specificInterval?.hours ?? legacyIntervalHours,
                intervalSource: specificInterval?.source ?? legacyIntervalSource,
              ));
            }
          }
        }
      }

      return BikeScanResult(
        components: components,
        isComplete: true,
      );
    } catch (e) {
      debugPrint('Error parsing AI response: $e');
      debugPrint('Response was: $responseText');
      return BikeScanResult(
        error: 'Could not parse AI response',
        isComplete: true,
      );
    }
  }
}
