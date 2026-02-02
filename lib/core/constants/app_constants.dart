/// App-wide constants
class AppConstants {
  AppConstants._();

  // App info
  static const String appName = 'Bike Tracker';
  static const String appVersion = '1.0.0';

  // Supabase - Replace with your project credentials from https://supabase.com
  static const String supabaseUrl = 'YOUR_SUPABASE_URL';
  static const String supabaseAnonKey = 'YOUR_SUPABASE_ANON_KEY';

  // Strava API - Replace with your app credentials from https://www.strava.com/settings/api
  static const String stravaClientId = 'YOUR_STRAVA_CLIENT_ID';
  static const String stravaClientSecret = 'YOUR_STRAVA_CLIENT_SECRET';
  static const String stravaRedirectUri = 'biketracker://strava-callback';
  static const String stravaAuthUrl = 'https://www.strava.com/oauth/authorize';
  static const String stravaTokenUrl = 'https://www.strava.com/oauth/token';
  static const String stravaApiBase = 'https://www.strava.com/api/v3';

  // RevenueCat - Replace with your actual API key
  static const String revenueCatApiKey = 'YOUR_REVENUECAT_API_KEY';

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
