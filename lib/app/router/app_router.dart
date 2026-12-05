import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../features/calm_corner/calm_corner_screen.dart';
import '../../features/categories/category_detail_screen.dart';
import '../../features/communication/communication_board_screen.dart';
import '../../features/games/presentation/game_complete_screen.dart';
import '../../features/games/presentation/game_intro_screen.dart';
import '../../features/games/presentation/gameplay_screen.dart';
import '../../features/home/main_world_screen.dart';
import '../../features/onboarding/onboarding_screen.dart';
import '../../features/parent_dashboard/parent_dashboard_screen.dart';
import '../../features/child_profiles/profile_selection_screen.dart';
import '../../features/progress/favorites_screen.dart';
import '../../features/settings/settings_screen.dart';
import '../../features/splash/splash_screen.dart';
import '../../features/visual_schedule/visual_schedule_screen.dart';

final _rootNavigatorKey = GlobalKey<NavigatorState>();

final appRouterProvider = Provider<GoRouter>((ref) {
  return GoRouter(
    navigatorKey: _rootNavigatorKey,
    initialLocation: '/splash',
    routes: [
      GoRoute(
        path: '/splash',
        builder: (context, state) => const SplashScreen(),
      ),
      GoRoute(
        path: '/onboarding',
        builder: (context, state) => const OnboardingScreen(),
      ),
      GoRoute(
        path: '/profiles',
        builder: (context, state) => const ProfileSelectionScreen(),
      ),
      GoRoute(
        path: '/world',
        builder: (context, state) => const MainWorldScreen(),
      ),
      GoRoute(
        path: '/category/:categoryId',
        builder: (context, state) {
          final id = state.pathParameters['categoryId']!;
          return CategoryDetailScreen(categoryId: id);
        },
      ),
      GoRoute(
        path: '/game/:categoryId/:gameId/intro',
        builder: (context, state) {
          return GameIntroScreen(
            categoryId: state.pathParameters['categoryId']!,
            gameId: state.pathParameters['gameId']!,
          );
        },
      ),
      GoRoute(
        path: '/game/:categoryId/:gameId/play',
        builder: (context, state) {
          return GameplayScreen(
            categoryId: state.pathParameters['categoryId']!,
            gameId: state.pathParameters['gameId']!,
          );
        },
      ),
      GoRoute(
        path: '/game/:categoryId/:gameId/complete',
        builder: (context, state) {
          return GameCompleteScreen(
            categoryId: state.pathParameters['categoryId']!,
            gameId: state.pathParameters['gameId']!,
          );
        },
      ),
      GoRoute(
        path: '/favorites',
        builder: (context, state) => const FavoritesScreen(),
      ),
      GoRoute(
        path: '/parent',
        builder: (context, state) => const ParentDashboardScreen(),
      ),
      GoRoute(
        path: '/settings',
        builder: (context, state) => const SettingsScreen(),
      ),
      GoRoute(
        path: '/communication',
        builder: (context, state) => const CommunicationBoardScreen(),
      ),
      GoRoute(
        path: '/schedule',
        builder: (context, state) => const VisualScheduleScreen(),
      ),
      GoRoute(
        path: '/calm',
        builder: (context, state) => const CalmCornerScreen(),
      ),
    ],
  );
});