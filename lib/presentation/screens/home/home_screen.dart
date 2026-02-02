import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/router/app_router.dart';
import '../../../providers/alerts_provider.dart';
import '../../../providers/bikes_provider.dart';

class HomeScreen extends ConsumerStatefulWidget {
  final Widget child;

  const HomeScreen({super.key, required this.child});

  @override
  ConsumerState<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends ConsumerState<HomeScreen>
    with WidgetsBindingObserver {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    super.didChangeAppLifecycleState(state);
    if (state == AppLifecycleState.resumed) {
      // Refresh data when app comes back to foreground
      _refreshData();
    }
  }

  void _refreshData() {
    // Invalidate providers to refresh data
    ref.invalidate(bikesNotifierProvider);
    ref.invalidate(totalAlertCountProvider);
  }

  int _getSelectedIndex(String location) {
    if (location.startsWith('/home/bikes')) return 0;
    if (location.startsWith('/home/alerts')) return 1;
    if (location.startsWith('/home/stats')) return 2;
    if (location.startsWith('/home/settings')) return 3;
    return 0;
  }

  void _onItemTapped(BuildContext context, int index) {
    switch (index) {
      case 0:
        context.go(AppRoutes.bikes);
        break;
      case 1:
        context.go(AppRoutes.alerts);
        break;
      case 2:
        context.go(AppRoutes.stats);
        break;
      case 3:
        context.go(AppRoutes.settings);
        break;
    }
  }

  @override
  Widget build(BuildContext context) {
    final location = GoRouterState.of(context).uri.toString();
    final selectedIndex = _getSelectedIndex(location);
    final alertCountAsync = ref.watch(totalAlertCountProvider);

    return Scaffold(
      body: widget.child,
      bottomNavigationBar: NavigationBar(
        selectedIndex: selectedIndex,
        onDestinationSelected: (index) => _onItemTapped(context, index),
        backgroundColor: AppColors.surface,
        indicatorColor: AppColors.primary.withValues(alpha: 0.2),
        destinations: [
          const NavigationDestination(
            icon: Icon(Icons.directions_bike_outlined),
            selectedIcon: Icon(Icons.directions_bike),
            label: 'Bikes',
          ),
          NavigationDestination(
            icon: _AlertBadge(
              count: alertCountAsync.valueOrNull ?? 0,
              child: const Icon(Icons.notifications_outlined),
            ),
            selectedIcon: _AlertBadge(
              count: alertCountAsync.valueOrNull ?? 0,
              child: const Icon(Icons.notifications),
            ),
            label: 'Alerts',
          ),
          const NavigationDestination(
            icon: Icon(Icons.bar_chart_outlined),
            selectedIcon: Icon(Icons.bar_chart),
            label: 'Stats',
          ),
          const NavigationDestination(
            icon: Icon(Icons.settings_outlined),
            selectedIcon: Icon(Icons.settings),
            label: 'Settings',
          ),
        ],
      ),
    );
  }
}

/// Badge widget to show alert count on navigation icon
class _AlertBadge extends StatelessWidget {
  final int count;
  final Widget child;

  const _AlertBadge({
    required this.count,
    required this.child,
  });

  @override
  Widget build(BuildContext context) {
    if (count == 0) return child;

    return Badge(
      label: Text(
        count > 9 ? '9+' : count.toString(),
        style: const TextStyle(
          fontSize: 10,
          fontWeight: FontWeight.bold,
        ),
      ),
      backgroundColor: AppColors.error,
      child: child,
    );
  }
}
