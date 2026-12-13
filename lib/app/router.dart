import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../features/history/presentation/activity_detail_screen.dart';
import '../features/history/presentation/history_screen.dart';
import '../features/home/presentation/home_screen.dart';
import '../features/onboarding/presentation/onboarding_screen.dart';
import '../features/settings/presentation/language_screen.dart';
import '../features/settings/presentation/delete_data_screen.dart';
import '../features/settings/presentation/personal_info_screen.dart';
import '../features/settings/presentation/privacy_screen.dart';
import '../features/settings/presentation/settings_screen.dart';
import '../features/settings/presentation/theme_screen.dart';
import '../features/settings/presentation/units_screen.dart';
import '../features/splash/presentation/splash_screen.dart';
import '../features/tracking/presentation/countdown_screen.dart';
import '../features/tracking/presentation/live_tracking_screen.dart';
import '../features/tracking/presentation/result_screen.dart';
import '../features/tracking/presentation/run_setup_screen.dart';
import 'app_shell.dart';

/// Phase 1 routes. Run and History are honest placeholders until batches 3 and 4.
final routerProvider = Provider<GoRouter>((ref) {
  final router = GoRouter(
    initialLocation: '/',
    routes: [
      GoRoute(path: '/', builder: (context, state) => const SplashScreen()),
      GoRoute(
        path: '/onboarding',
        builder: (context, state) => const OnboardingScreen(),
      ),
      GoRoute(
        path: '/tracking',
        builder: (context, state) => const LiveTrackingScreen(),
        routes: [
          GoRoute(
            path: 'countdown',
            builder: (context, state) => const CountdownScreen(),
          ),
          GoRoute(
            path: 'result',
            builder: (context, state) => const ResultScreen(),
          ),
        ],
      ),
      GoRoute(
        path: '/activity/:id',
        builder: (context, state) =>
            ActivityDetailScreen(id: state.pathParameters['id']!),
      ),
      StatefulShellRoute.indexedStack(
        builder: (context, state, shell) => AppShell(navigationShell: shell),
        branches: [
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/home',
                builder: (context, state) => const HomeScreen(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/run',
                builder: (context, state) => const RunSetupScreen(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/history',
                builder: (context, state) => const HistoryScreen(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/settings',
                builder: (context, state) => const SettingsScreen(),
                routes: [
                  GoRoute(
                    path: 'language',
                    builder: (context, state) => const LanguageScreen(),
                  ),
                  GoRoute(
                    path: 'units',
                    builder: (context, state) => const UnitsScreen(),
                  ),
                  GoRoute(
                    path: 'delete-data',
                    builder: (context, state) => const DeleteDataScreen(),
                  ),
                  GoRoute(
                    path: 'personal',
                    builder: (context, state) => const PersonalInfoScreen(),
                  ),
                  GoRoute(
                    path: 'privacy',
                    builder: (context, state) => const PrivacyScreen(),
                  ),
                  GoRoute(
                    path: 'theme',
                    builder: (context, state) => const ThemeScreen(),
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
    ],
  );
  ref.onDispose(router.dispose);
  return router;
});
