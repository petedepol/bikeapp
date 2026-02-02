import 'package:app_links/app_links.dart';
import 'package:flutter/foundation.dart';

import '../constants/strava_constants.dart';

/// Handles deep links for the app, particularly OAuth callbacks
class DeepLinkHandler {
  final AppLinks _appLinks;
  bool _initialized = false;

  DeepLinkHandler({
    AppLinks? appLinks,
  })  : _appLinks = appLinks ?? AppLinks();

  /// Initialize deep link handling
  Future<void> initialize() async {
    if (_initialized) return;
    _initialized = true;

    // Handle initial link (app opened via deep link)
    try {
      final initialUri = await _appLinks.getInitialLink();
      if (initialUri != null) {
        _handleDeepLink(initialUri);
      }
    } catch (e) {
      debugPrint('Error getting initial deep link: $e');
    }

    // Listen for incoming links while app is running
    _appLinks.uriLinkStream.listen(
      _handleDeepLink,
      onError: (e) => debugPrint('Error in deep link stream: $e'),
    );
  }

  void _handleDeepLink(Uri uri) {
    debugPrint('Received deep link: $uri');

    // Check if this is a Strava OAuth callback
    if (uri.scheme == StravaConstants.deepLinkScheme &&
        uri.host == StravaConstants.deepLinkHost) {
      _handleStravaCallback(uri);
    }
  }

  void _handleStravaCallback(Uri uri) {
    // Extract the authorization code from the callback
    final code = uri.queryParameters['code'];
    final error = uri.queryParameters['error'];

    if (error != null) {
      debugPrint('Strava OAuth error: $error');
      // Could broadcast an error event here
      return;
    }

    if (code != null) {
      debugPrint('Received Strava authorization code');
      // We'll handle this in the app.dart by watching the link stream
      // The StravaNotifier will process the code
    }
  }

  /// Get a stream of Strava authorization codes
  Stream<String> get stravaAuthCodeStream {
    return _appLinks.uriLinkStream
        .where((uri) =>
            uri.scheme == StravaConstants.deepLinkScheme &&
            uri.host == StravaConstants.deepLinkHost &&
            uri.queryParameters.containsKey('code'))
        .map((uri) => uri.queryParameters['code']!);
  }
}

/// Singleton for the deep link handler
DeepLinkHandler? _deepLinkHandler;

DeepLinkHandler getDeepLinkHandler() {
  _deepLinkHandler ??= DeepLinkHandler();
  return _deepLinkHandler!;
}
