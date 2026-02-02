import 'secrets.dart';

/// App-wide constants
class AppConstants {
  AppConstants._();

  // App info
  static const String appName = 'Bike Tracker';
  static const String appVersion = '1.0.0';

  // Supabase - loaded from secrets.dart (gitignored)
  static const String supabaseUrl = Secrets.supabaseUrl;
  static const String supabaseAnonKey = Secrets.supabaseAnonKey;

  // Strava API - loaded from secrets.dart (gitignored)
  static const String stravaClientId = Secrets.stravaClientId;
  static const String stravaClientSecret = Secrets.stravaClientSecret;
  static const String stravaRedirectUri = 'biketracker://strava-callback';
  static const String stravaAuthUrl = 'https://www.strava.com/oauth/authorize';
  static const String stravaTokenUrl = 'https://www.strava.com/oauth/token';
  static const String stravaApiBase = 'https://www.strava.com/api/v3';

  // RevenueCat - loaded from secrets.dart (gitignored)
  static const String revenueCatApiKey = Secrets.revenueCatApiKey;

  // Wear thresholds (percentages)
  static const double wearWarningThreshold = 70.0;
  static const double wearCriticalThreshold = 90.0;

  // Notification defaults
  static const int defaultNotificationDaysBefore = 7;

  // UI constants
  static const double defaultPadding = 16.0;
  static const double smallPadding = 8.0;
  static const double largePadding = 24.0;
  static const double cardBorderRadius = 12.0;
  static const double buttonBorderRadius = 10.0;

  // Animation durations
  static const Duration shortAnimation = Duration(milliseconds: 200);
  static const Duration mediumAnimation = Duration(milliseconds: 300);
  static const Duration longAnimation = Duration(milliseconds: 500);
}
