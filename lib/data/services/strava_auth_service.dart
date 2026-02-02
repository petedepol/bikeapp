import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:http/http.dart' as http;
import 'package:url_launcher/url_launcher.dart';

import '../../core/constants/strava_constants.dart';

/// Service for handling Strava OAuth authentication
class StravaAuthService {
  final FlutterSecureStorage _secureStorage;
  final http.Client _httpClient;

  StravaAuthService({
    FlutterSecureStorage? secureStorage,
    http.Client? httpClient,
  })  : _secureStorage = secureStorage ?? const FlutterSecureStorage(),
        _httpClient = httpClient ?? http.Client();

  /// Check if user is connected to Strava
  Future<bool> isConnected() async {
    final accessToken = await _secureStorage.read(
      key: StravaConstants.accessTokenKey,
    );
    return accessToken != null && accessToken.isNotEmpty;
  }

  /// Get the current access token, refreshing if needed
  Future<String?> getAccessToken() async {
    final accessToken = await _secureStorage.read(
      key: StravaConstants.accessTokenKey,
    );

    if (accessToken == null) return null;

    // Check if token is expired
    final expiryStr = await _secureStorage.read(
      key: StravaConstants.tokenExpiryKey,
    );

    if (expiryStr != null) {
      final expiry = DateTime.fromMillisecondsSinceEpoch(
        int.parse(expiryStr) * 1000,
      );

      // Refresh if token expires in less than 5 minutes
      if (expiry.isBefore(DateTime.now().add(const Duration(minutes: 5)))) {
        return await _refreshToken();
      }
    }

    return accessToken;
  }

  /// Get stored athlete ID
  Future<String?> getAthleteId() async {
    return await _secureStorage.read(key: StravaConstants.athleteIdKey);
  }

  /// Launch Strava OAuth authorization flow
  Future<void> authorize() async {
    final uri = Uri.parse(StravaConstants.authorizeUrl).replace(
      queryParameters: {
        'client_id': StravaConstants.clientId,
        'redirect_uri': StravaConstants.redirectUri,
        'response_type': 'code',
        'approval_prompt': 'force',
        'scope': StravaConstants.scopes,
      },
    );

    if (await canLaunchUrl(uri)) {
      await launchUrl(
        uri,
        mode: LaunchMode.externalApplication,
      );
    } else {
      throw Exception('Could not launch Strava authorization URL');
    }
  }

  /// Handle OAuth callback with authorization code
  Future<StravaTokenResponse> handleCallback(String code) async {
    final response = await _httpClient.post(
      Uri.parse(StravaConstants.tokenUrl),
      body: {
        'client_id': StravaConstants.clientId,
        'client_secret': StravaConstants.clientSecret,
        'code': code,
        'grant_type': 'authorization_code',
      },
    );

    if (response.statusCode != 200) {
      throw StravaAuthException(
        'Failed to exchange code for token: ${response.body}',
      );
    }

    final data = json.decode(response.body) as Map<String, dynamic>;
    final tokenResponse = StravaTokenResponse.fromJson(data);

    // Store tokens securely
    await _storeTokens(tokenResponse);

    return tokenResponse;
  }

  /// Refresh the access token using refresh token
  Future<String?> _refreshToken() async {
    final refreshToken = await _secureStorage.read(
      key: StravaConstants.refreshTokenKey,
    );

    if (refreshToken == null) return null;

    try {
      final response = await _httpClient.post(
        Uri.parse(StravaConstants.tokenUrl),
        body: {
          'client_id': StravaConstants.clientId,
          'client_secret': StravaConstants.clientSecret,
          'refresh_token': refreshToken,
          'grant_type': 'refresh_token',
        },
      );

      if (response.statusCode != 200) {
        // Token refresh failed, user needs to re-authorize
        await disconnect();
        return null;
      }

      final data = json.decode(response.body) as Map<String, dynamic>;
      final tokenResponse = StravaTokenResponse.fromJson(data);

      await _storeTokens(tokenResponse);

      return tokenResponse.accessToken;
    } catch (e) {
      debugPrint('Error refreshing Strava token: $e');
      return null;
    }
  }

  /// Store tokens in secure storage
  Future<void> _storeTokens(StravaTokenResponse tokenResponse) async {
    await Future.wait([
      _secureStorage.write(
        key: StravaConstants.accessTokenKey,
        value: tokenResponse.accessToken,
      ),
      _secureStorage.write(
        key: StravaConstants.refreshTokenKey,
        value: tokenResponse.refreshToken,
      ),
      _secureStorage.write(
        key: StravaConstants.tokenExpiryKey,
        value: tokenResponse.expiresAt.toString(),
      ),
      if (tokenResponse.athlete != null)
        _secureStorage.write(
          key: StravaConstants.athleteIdKey,
          value: tokenResponse.athlete!.id.toString(),
        ),
    ]);
  }

  /// Disconnect from Strava (revoke access)
  Future<void> disconnect() async {
    final accessToken = await _secureStorage.read(
      key: StravaConstants.accessTokenKey,
    );

    if (accessToken != null) {
      try {
        // Revoke access on Strava's side
        await _httpClient.post(
          Uri.parse(StravaConstants.deauthorizeUrl),
          headers: {'Authorization': 'Bearer $accessToken'},
        );
      } catch (e) {
        // Continue even if revocation fails
        debugPrint('Error revoking Strava access: $e');
      }
    }

    // Clear stored tokens
    await Future.wait([
      _secureStorage.delete(key: StravaConstants.accessTokenKey),
      _secureStorage.delete(key: StravaConstants.refreshTokenKey),
      _secureStorage.delete(key: StravaConstants.tokenExpiryKey),
      _secureStorage.delete(key: StravaConstants.athleteIdKey),
      _secureStorage.delete(key: StravaConstants.lastSyncKey),
    ]);
  }

  /// Get the last sync timestamp
  Future<DateTime?> getLastSync() async {
    final lastSyncStr = await _secureStorage.read(
      key: StravaConstants.lastSyncKey,
    );
    if (lastSyncStr == null) return null;
    return DateTime.tryParse(lastSyncStr);
  }

  /// Update the last sync timestamp
  Future<void> setLastSync(DateTime timestamp) async {
    await _secureStorage.write(
      key: StravaConstants.lastSyncKey,
      value: timestamp.toIso8601String(),
    );
  }
}

/// Response from Strava token endpoint
class StravaTokenResponse {
  final String accessToken;
  final String refreshToken;
  final int expiresAt;
  final StravaAthlete? athlete;

  StravaTokenResponse({
    required this.accessToken,
    required this.refreshToken,
    required this.expiresAt,
    this.athlete,
  });

  factory StravaTokenResponse.fromJson(Map<String, dynamic> json) {
    return StravaTokenResponse(
      accessToken: json['access_token'] as String,
      refreshToken: json['refresh_token'] as String,
      expiresAt: json['expires_at'] as int,
      athlete: json['athlete'] != null
          ? StravaAthlete.fromJson(json['athlete'] as Map<String, dynamic>)
          : null,
    );
  }
}

/// Basic Strava athlete info from token response
class StravaAthlete {
  final int id;
  final String? firstName;
  final String? lastName;
  final String? profileMedium;

  StravaAthlete({
    required this.id,
    this.firstName,
    this.lastName,
    this.profileMedium,
  });

  String get fullName {
    final parts = [firstName, lastName].whereType<String>().toList();
    return parts.isEmpty ? 'Strava User' : parts.join(' ');
  }

  factory StravaAthlete.fromJson(Map<String, dynamic> json) {
    return StravaAthlete(
      id: json['id'] as int,
      firstName: json['firstname'] as String?,
      lastName: json['lastname'] as String?,
      profileMedium: json['profile_medium'] as String?,
    );
  }
}

/// Exception for Strava authentication errors
class StravaAuthException implements Exception {
  final String message;
  StravaAuthException(this.message);

  @override
  String toString() => 'StravaAuthException: $message';
}
