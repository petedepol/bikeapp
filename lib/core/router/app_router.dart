import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../presentation/screens/splash/splash_screen.dart';
import '../../presentation/screens/auth/login_screen.dart';
import '../../presentation/screens/home/home_screen.dart';
import '../../presentation/screens/bikes/bikes_screen.dart';
import '../../presentation/screens/bikes/bike_detail_screen.dart';
import '../../presentation/screens/bikes/add_edit_bike_screen.dart';
import '../../presentation/screens/components/component_detail_screen.dart';
import '../../presentation/screens/components/add_edit_component_screen.dart';
import '../../presentation/screens/rides/add_ride_screen.dart';
import '../../presentation/screens/alerts/alerts_screen.dart';
import '../../presentation/screens/stats/stats_screen.dart';
import '../../presentation/screens/settings/settings_screen.dart';
import '../../presentation/screens/strava/strava_settings_screen.dart';
import '../../presentation/screens/strava/bike_mapping_screen.dart';
import '../../presentation/screens/scanner/bike_scanner_screen.dart';
import '../../presentation/screens/scanner/scan_results_screen.dart';
import '../../providers/auth_provider.dart';

/// Route paths
class AppRoutes {
  AppRoutes._();

  static const String splash = '/';
  static const String login = '/login';
  static const String home = '/home';
  static const String bikes = '/home/bikes';
  static const String bikeDetail = '/home/bikes/:id';
  static const String addBike = '/home/bikes/add';
  static const String editBike = '/home/bikes/:id/edit';
  static const String componentDetail = '/home/bikes/:bikeId/components/:id';
  static const String addComponent = '/home/bikes/:bikeId/components/add';
  static const String editComponent = '/home/bikes/:bikeId/components/:id/edit';
  static const String addRide = '/home/bikes/:id/rides/add';
  static const String alerts = '/home/alerts';
  static const String stats = '/home/stats';
  static const String settings = '/home/settings';
  static const String stravaSettings = '/home/settings/strava';
  static const String stravaBikes = '/home/settings/strava/bikes';
  static const String scanner = '/home/bikes/scanner';
  static const String scannerResults = '/home/bikes/scanner/results';
}

/// Router provider with auth redirect logic
final routerProvider = Provider<GoRouter>((ref) {
  final authState = ref.watch(authStateProvider);

  return GoRouter(
    initialLocation: AppRoutes.splash,
    debugLogDiagnostics: true,
    redirect: (context, state) {
      final isLoggedIn = authState.valueOrNull != null;
      final isLoading = authState.isLoading;
      final isOnSplash = state.matchedLocation == AppRoutes.splash;
      final isOnLogin = state.matchedLocation == AppRoutes.login;

      // While loading, stay on splash
      if (isLoading && isOnSplash) {
        return null;
      }

      // If not logged in and not on login, redirect to login
      if (!isLoggedIn && !isOnLogin && !isOnSplash) {
        return AppRoutes.login;
      }

      // If logged in and on login/splash, redirect to home
      if (isLoggedIn && (isOnLogin || isOnSplash)) {
        return AppRoutes.home;
      }

      return null;
    },
    routes: [
      // Splash screen
      GoRoute(
        path: AppRoutes.splash,
        builder: (context, state) => const SplashScreen(),
      ),

      // Login screen
      GoRoute(
        path: AppRoutes.login,
        builder: (context, state) => const LoginScreen(),
      ),

      // Main app shell with bottom navigation
      ShellRoute(
        builder: (context, state, child) => HomeScreen(child: child),
        routes: [
          // Bikes tab
          GoRoute(
            path: AppRoutes.bikes,
            builder: (context, state) => const BikesScreen(),
            routes: [
              // Add bike
              GoRoute(
                path: 'add',
                builder: (context, state) => const AddEditBikeScreen(),
              ),
              // AI Scanner
              GoRoute(
                path: 'scanner',
                builder: (context, state) => const BikeScannerScreen(),
                routes: [
                  GoRoute(
                    path: 'results',
                    builder: (context, state) => const ScanResultsScreen(),
                  ),
                ],
              ),
              // Bike detail
              GoRoute(
                path: ':id',
                builder: (context, state) {
                  final id = state.pathParameters['id']!;
                  return BikeDetailScreen(bikeId: id);
                },
                routes: [
                  // Edit bike
                  GoRoute(
                    path: 'edit',
                    builder: (context, state) {
                      final id = state.pathParameters['id']!;
                      return AddEditBikeScreen(bikeId: id);
                    },
                  ),
                  // Add ride
                  GoRoute(
                    path: 'rides/add',
                    builder: (context, state) {
                      final bikeId = state.pathParameters['id']!;
                      return AddRideScreen(bikeId: bikeId);
                    },
                  ),
                  // Add component
                  GoRoute(
                    path: 'components/add',
                    builder: (context, state) {
                      final bikeId = state.pathParameters['id']!;
                      return AddEditComponentScreen(bikeId: bikeId);
                    },
                  ),
                  // Component detail
                  GoRoute(
                    path: 'components/:componentId',
                    builder: (context, state) {
                      final bikeId = state.pathParameters['id']!;
                      final componentId = state.pathParameters['componentId']!;
                      return ComponentDetailScreen(
                        bikeId: bikeId,
                        componentId: componentId,
                      );
                    },
                    routes: [
                      // Edit component
                      GoRoute(
                        path: 'edit',
                        builder: (context, state) {
                          final bikeId = state.pathParameters['id']!;
                          final componentId = state.pathParameters['componentId']!;
                          return AddEditComponentScreen(
                            bikeId: bikeId,
                            componentId: componentId,
                          );
                        },
                      ),
                    ],
                  ),
                ],
              ),
            ],
          ),

          // Alerts tab
          GoRoute(
            path: AppRoutes.alerts,
            builder: (context, state) => const AlertsScreen(),
          ),

          // Stats tab
          GoRoute(
            path: AppRoutes.stats,
            builder: (context, state) => const StatsScreen(),
          ),

          // Settings tab
          GoRoute(
            path: AppRoutes.settings,
            builder: (context, state) => const SettingsScreen(),
            routes: [
              // Strava settings
              GoRoute(
                path: 'strava',
                builder: (context, state) => const StravaSettingsScreen(),
                routes: [
                  // Strava bike mapping
                  GoRoute(
                    path: 'bikes',
                    builder: (context, state) => const BikeMappingScreen(),
                  ),
                ],
              ),
            ],
          ),
        ],
      ),

      // Redirect /home to /home/bikes
      GoRoute(
        path: AppRoutes.home,
        redirect: (context, state) => AppRoutes.bikes,
      ),
    ],
    errorBuilder: (context, state) => Scaffold(
      body: Center(
        child: Text('Page not found: ${state.uri}'),
      ),
    ),
  );
});
