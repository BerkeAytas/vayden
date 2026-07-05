import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../core/constants/app_constants.dart';
import '../../core/providers/navigation_provider.dart';
import '../../widgets/bottom_nav.dart';
import '../features/today/presentation/today_page.dart';
import '../features/planner/presentation/planner_page.dart';
import '../features/medication/presentation/medication_page.dart';
import '../features/settings/presentation/settings_page.dart';

final GoRouter appRouter = GoRouter(
  initialLocation: AppConstants.todayRoute,
  routes: [
    ShellRoute(
      builder: (context, state, child) {
        return MainShell(child: child);
      },
      routes: [
        GoRoute(
          path: AppConstants.todayRoute,
          name: 'today',
          builder: (context, state) => const TodayPage(),
        ),
        GoRoute(
          path: AppConstants.plannerRoute,
          name: 'planner',
          builder: (context, state) => const PlannerPage(),
        ),
        GoRoute(
          path: AppConstants.medicationRoute,
          name: 'medication',
          builder: (context, state) => const MedicationPage(),
        ),
        GoRoute(
          path: AppConstants.settingsRoute,
          name: 'settings',
          builder: (context, state) => const SettingsPage(),
        ),
      ],
    ),
  ],
);

class MainShell extends ConsumerWidget {
  final Widget child;

  const MainShell({super.key, required this.child});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final currentIndex = ref.watch(navigationProvider);

    return Scaffold(
      body: child,
      bottomNavigationBar: BottomNav(
        selectedIndex: currentIndex,
        onDestinationSelected: (index) {
          ref.read(navigationProvider.notifier).setIndex(index);
          switch (index) {
            case 0:
              context.go(AppConstants.todayRoute);
              break;
            case 1:
              context.go(AppConstants.plannerRoute);
              break;
            case 2:
              context.go(AppConstants.medicationRoute);
              break;
            case 3:
              context.go(AppConstants.settingsRoute);
              break;
          }
        },
      ),
    );
  }
}
