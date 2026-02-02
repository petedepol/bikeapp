import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;

import '../../core/constants/strava_constants.dart';
import 'strava_auth_service.dart';

/// Service for making Strava API calls
class StravaApiService {
  final StravaAuthService _authService;
  final http.Client _httpClient;

  StravaApiService({
    required StravaAuthService authService,
    http.Client? httpClient,
  })  : _authService = authService,
        _httpClient = httpClient ?? http.Client();

  /// Make an authenticated GET request to Strava API
  Future<dynamic> _get(String endpoint, {Map<String, String>? params}) async {
    final accessToken = await _authService.getAccessToken();
    if (accessToken == null) {
      throw StravaApiException('Not authenticated with Strava');
    }

    var uri = Uri.parse('${StravaConstants.apiBaseUrl}$endpoint');
    if (params != null && params.isNotEmpty) {
      uri = uri.replace(queryParameters: params);
    }

    final response = await _httpClient.get(
      uri,
      headers: {
        'Authorization': 'Bearer $accessToken',
        'Accept': 'application/json',
      },
    );

    if (response.statusCode == 401) {
      throw StravaApiException('Authentication expired', code: 401);
    }

    if (response.statusCode != 200) {
      throw StravaApiException(
        'API request failed: ${response.body}',
        code: response.statusCode,
      );
    }

    return json.decode(response.body);
  }

  /// Get the authenticated athlete's profile
  Future<StravaAthleteProfile> getAthlete() async {
    final data = await _get(StravaConstants.athleteEndpoint);
    return StravaAthleteProfile.fromJson(data as Map<String, dynamic>);
  }

  /// Get athlete's gear (bikes) from Strava
  Future<List<StravaGear>> getGear() async {
    final athlete = await getAthlete();
    return athlete.bikes;
  }

  /// Get a specific piece of gear by ID
  Future<StravaGearDetail> getGearDetail(String gearId) async {
    final data = await _get('${StravaConstants.gearEndpoint}/$gearId');
    return StravaGearDetail.fromJson(data as Map<String, dynamic>);
  }

  /// Get activities with pagination
  Future<List<StravaActivity>> getActivities({
    DateTime? after,
    DateTime? before,
    int page = 1,
    int perPage = 30,
  }) async {
    final params = <String, String>{
      'page': page.toString(),
      'per_page': perPage.toString(),
    };

    if (after != null) {
      params['after'] = (after.millisecondsSinceEpoch ~/ 1000).toString();
    }
    if (before != null) {
      params['before'] = (before.millisecondsSinceEpoch ~/ 1000).toString();
    }

    final data = await _get(StravaConstants.activitiesEndpoint, params: params);
    final activities = (data as List)
        .map((e) => StravaActivity.fromJson(e as Map<String, dynamic>))
        .toList();

    return activities;
  }

  /// Get all activities since a given date (handles pagination)
  Future<List<StravaActivity>> getAllActivitiesSince(DateTime since) async {
    final allActivities = <StravaActivity>[];
    int page = 1;

    while (true) {
      final activities = await getActivities(
        after: since,
        page: page,
        perPage: StravaConstants.maxActivitiesPerPage,
      );

      if (activities.isEmpty) break;

      allActivities.addAll(activities);

      if (activities.length < StravaConstants.maxActivitiesPerPage) break;

      page++;

      // Safety limit to prevent infinite loops
      if (page > 100) {
        debugPrint('Warning: Reached 100 pages of activities');
        break;
      }
    }

    return allActivities;
  }

  /// Get only bike activities since a given date
  Future<List<StravaActivity>> getBikeActivitiesSince(DateTime since) async {
    final activities = await getAllActivitiesSince(since);
    return activities
        .where((a) => StravaActivityType.isBikeActivity(a.type))
        .toList();
  }
}

/// Strava athlete profile with gear
class StravaAthleteProfile {
  final int id;
  final String? firstName;
  final String? lastName;
  final String? profileMedium;
  final String? city;
  final String? state;
  final String? country;
  final List<StravaGear> bikes;

  StravaAthleteProfile({
    required this.id,
    this.firstName,
    this.lastName,
    this.profileMedium,
    this.city,
    this.state,
    this.country,
    required this.bikes,
  });

  String get fullName {
    final parts = [firstName, lastName].whereType<String>().toList();
    return parts.isEmpty ? 'Strava User' : parts.join(' ');
  }

  String? get location {
    final parts = [city, state, country].whereType<String>().toList();
    return parts.isEmpty ? null : parts.join(', ');
  }

  factory StravaAthleteProfile.fromJson(Map<String, dynamic> json) {
    final bikesJson = json['bikes'] as List? ?? [];
    return StravaAthleteProfile(
      id: json['id'] as int,
      firstName: json['firstname'] as String?,
      lastName: json['lastname'] as String?,
      profileMedium: json['profile_medium'] as String?,
      city: json['city'] as String?,
      state: json['state'] as String?,
      country: json['country'] as String?,
      bikes: bikesJson
          .map((e) => StravaGear.fromJson(e as Map<String, dynamic>))
          .toList(),
    );
  }
}

/// Basic gear info from athlete profile
class StravaGear {
  final String id;
  final String? name;
  final bool primary;
  final double distance; // in meters

  StravaGear({
    required this.id,
    this.name,
    required this.primary,
    required this.distance,
  });

  /// Distance in kilometers
  double get distanceKm => distance / 1000;

  factory StravaGear.fromJson(Map<String, dynamic> json) {
    return StravaGear(
      id: json['id'] as String,
      name: json['name'] as String?,
      primary: json['primary'] as bool? ?? false,
      distance: (json['distance'] as num?)?.toDouble() ?? 0,
    );
  }
}

/// Detailed gear info
class StravaGearDetail {
  final String id;
  final String? name;
  final String? brandName;
  final String? modelName;
  final String? frameType;
  final String? description;
  final double distance; // in meters

  StravaGearDetail({
    required this.id,
    this.name,
    this.brandName,
    this.modelName,
    this.frameType,
    this.description,
    required this.distance,
  });

  /// Distance in kilometers
  double get distanceKm => distance / 1000;

  factory StravaGearDetail.fromJson(Map<String, dynamic> json) {
    return StravaGearDetail(
      id: json['id'] as String,
      name: json['name'] as String?,
      brandName: json['brand_name'] as String?,
      modelName: json['model_name'] as String?,
      frameType: json['frame_type'] as String?,
      description: json['description'] as String?,
      distance: (json['distance'] as num?)?.toDouble() ?? 0,
    );
  }
}

/// Strava activity
class StravaActivity {
  final int id;
  final String name;
  final String type;
  final DateTime startDate;
  final double distance; // in meters
  final int movingTime; // in seconds
  final int elapsedTime; // in seconds
  final double? totalElevationGain;
  final String? gearId;
  final bool isPrivate;
  final bool isTrainer;

  StravaActivity({
    required this.id,
    required this.name,
    required this.type,
    required this.startDate,
    required this.distance,
    required this.movingTime,
    required this.elapsedTime,
    this.totalElevationGain,
    this.gearId,
    required this.isPrivate,
    required this.isTrainer,
  });

  /// Distance in kilometers
  double get distanceKm => distance / 1000;

  /// Moving time in hours
  double get movingTimeHours => movingTime / 3600;

  /// Check if this is a bike activity
  bool get isBikeActivity => StravaActivityType.isBikeActivity(type);

  factory StravaActivity.fromJson(Map<String, dynamic> json) {
    return StravaActivity(
      id: json['id'] as int,
      name: json['name'] as String? ?? 'Activity',
      type: json['type'] as String? ?? 'Unknown',
      startDate: DateTime.parse(json['start_date'] as String),
      distance: (json['distance'] as num?)?.toDouble() ?? 0,
      movingTime: json['moving_time'] as int? ?? 0,
      elapsedTime: json['elapsed_time'] as int? ?? 0,
      totalElevationGain: (json['total_elevation_gain'] as num?)?.toDouble(),
      gearId: json['gear_id'] as String?,
      isPrivate: json['private'] as bool? ?? false,
      isTrainer: json['trainer'] as bool? ?? false,
    );
  }
}

/// Exception for Strava API errors
class StravaApiException implements Exception {
  final String message;
  final int? code;

  StravaApiException(this.message, {this.code});

  @override
  String toString() => 'StravaApiException: $message (code: $code)';
}
