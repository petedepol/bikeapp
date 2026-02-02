import 'package:app_links/app_links.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'core/theme/app_theme.dart';
import 'core/router/app_router.dart';
import 'core/constants/strava_constants.dart';
import 'providers/strava_provider.dart';

class BikeTrackerApp extends ConsumerStatefulWidget {
  const BikeTrackerApp({super.key});

  @override
  ConsumerState<BikeTrackerApp> createState() => _BikeTrackerAppState();
}

class _BikeTrackerAppState extends ConsumerState<BikeTrackerApp> {
  late final AppLinks _appLinks;

  @override
  void initState() {
    super.initState();
    _appLinks = AppLinks();
    _initDeepLinks();
  }

  Future<void> _initDeepLinks() async {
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
      final code = uri.queryParameters['code'];
      final error = uri.queryParameters['error'];

      if (error != null) {
        debugPrint('Strava OAuth error: $error');
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Strava connection failed: $error'),
            backgroundColor: Colors.red,
          ),
        );
        return;
      }

      if (code != null) {
        debugPrint('Received Strava authorization code');
        // Process the OAuth code
        ref.read(stravaNotifierProvider.notifier).handleCallback(code);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final router = ref.watch(routerProvider);

    return MaterialApp.router(
      title: 'Bike Tracker',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.darkTheme,
      routerConfig: router,
    );
  }
}
