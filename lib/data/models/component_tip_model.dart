import 'package:freezed_annotation/freezed_annotation.dart';

part 'component_tip_model.freezed.dart';
part 'component_tip_model.g.dart';

/// Maintenance tip for a component type with optional video link
@freezed
class ComponentTipModel with _$ComponentTipModel {
  const ComponentTipModel._();

  const factory ComponentTipModel({
    required String id,
    @JsonKey(name: 'service_type') required String serviceType,
    required String tip,
    @JsonKey(name: 'video_url') String? videoUrl,
    @JsonKey(name: 'video_title') String? videoTitle,
    @JsonKey(name: 'created_at') DateTime? createdAt,
    @JsonKey(name: 'updated_at') DateTime? updatedAt,
  }) = _ComponentTipModel;

  factory ComponentTipModel.fromJson(Map<String, dynamic> json) =>
      _$ComponentTipModelFromJson(json);

  /// Check if this tip has a video
  bool get hasVideo => videoUrl != null && videoUrl!.isNotEmpty;

  /// Get YouTube video ID from URL
  String? get youtubeVideoId {
    if (videoUrl == null) return null;
    final uri = Uri.tryParse(videoUrl!);
    if (uri == null) return null;

    // Handle youtu.be short links
    if (uri.host.contains('youtu.be')) {
      return uri.pathSegments.isNotEmpty ? uri.pathSegments.first : null;
    }

    // Handle youtube.com links
    if (uri.host.contains('youtube.com')) {
      return uri.queryParameters['v'];
    }

    return null;
  }

  /// Get YouTube thumbnail URL
  String? get youtubeThumbnailUrl {
    final videoId = youtubeVideoId;
    if (videoId == null) return null;
    return 'https://img.youtube.com/vi/$videoId/mqdefault.jpg';
  }
}

/// Cached AI question/answer for a user
@freezed
class UserAIQuestionModel with _$UserAIQuestionModel {
  const factory UserAIQuestionModel({
    required String id,
    @JsonKey(name: 'user_id') required String userId,
    @JsonKey(name: 'component_type') required String componentType,
    required String question,
    String? answer,
    @JsonKey(name: 'asked_at') DateTime? askedAt,
  }) = _UserAIQuestionModel;

  factory UserAIQuestionModel.fromJson(Map<String, dynamic> json) =>
      _$UserAIQuestionModelFromJson(json);
}
