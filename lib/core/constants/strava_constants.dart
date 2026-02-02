/// Strava API configuration constants
///
/// To use Strava integration:
/// 1. Create an app at https://www.strava.com/settings/api
/// 2. Set the callback domain to match your app's deep link scheme
/// 3. Replace the placeholder values below with your actual credentials
class StravaConstants {
  StravaConstants._();

  /// Strava OAuth URLs
  static const String authorizeUrl = 'https://www.strava.com/oauth/mobile/authorize';
  static const String tokenUrl = 'https://www.strava.com/oauth/token';
  static const String deauthorizeUrl = 'https://www.strava.com/oauth/deauthorize';

  /// Strava API base URL
  static const String apiBaseUrl = 'https://www.strava.com/api/v3';

  /// OAuth credentials
  /// TODO: Replace with your Strava API credentials from https://www.strava.com/settings/api
  static const String clientId = 'YOUR_STRAVA_CLIENT_ID';
  static const String clientSecret = 'YOUR_STRAVA_CLIENT_SECRET';

  /// OAuth redirect URI - using localhost for Strava API compatibility
  static const String redirectUri = 'http://localhost/callback';

  /// Deep link scheme for the app
  static const String deepLinkScheme = 'biketracker';
  static const String deepLinkHost = 'strava';

  /// OAuth scopes required for the app
  /// - read: Read public segments, public routes, public profile data,
  ///         public posts, public events, club feeds, and leaderboards
  /// - activity:read: Read the user's activity data for activities that are
  ///                  visible to everyone
  /// - activity:read_all: Read all activity data including private activities
  /// - profile:read_all: Read all profile information even if set to private
  static const String scopes = 'read,activity:read_all,profile:read_all';

  /// API endpoints
  static const String athleteEndpoint = '/athlete';
  static const String activitiesEndpoint = '/athlete/activities';
  static const String gearEndpoint = '/gear';

  /// Sync settings
  static const int maxActivitiesPerPage = 100;
  static const int defaultSyncDays = 30; // Days to look back on initial sync

  /// Storage keys for secure storage
  static const String accessTokenKey = 'strava_access_token';
  static const String refreshTokenKey = 'strava_refresh_token';
  static const String tokenExpiryKey = 'strava_token_expiry';
  static const String athleteIdKey = 'strava_athlete_id';
  static const String lastSyncKey = 'strava_last_sync';
}

/// Strava activity types that count as bike rides
enum StravaActivityType {
  ride('Ride'),
  virtualRide('VirtualRide'),
  eBikeRide('EBikeRide'),
  handcycle('Handcycle'),
  velomobile('Velomobile'),
  gravelRide('GravelRide'),
  mountainBikeRide('MountainBikeRide');

  final String value;
  const StravaActivityType(this.value);

  static bool isBikeActivity(String type) {
    return StravaActivityType.values.any((e) => e.value == type);
  }
}
