import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../features/auth/presentation/login_screen.dart';
import '../features/dashboard/presentation/dashboard_screen.dart';
import '../features/games/presentation/games_screen.dart';
import '../features/home/presentation/home_screen.dart';
import '../features/learn/presentation/learn_screen.dart';
import '../features/learn_letters/presentation/learn_letters_screen.dart';
import '../features/offline/presentation/offline_screen.dart';
import '../features/profile/presentation/profile_screen.dart';
import '../features/results/presentation/results_screen.dart';
import '../features/splash/presentation/splash_screen.dart';
import '../features/syllables/presentation/syllables_screen.dart';
import '../features/voice_recognition/presentation/voice_recognition_screen.dart';
import '../features/word_building/presentation/word_building_screen.dart';
import '../providers/firebase_providers.dart';
import '../widgets/navigation_scaffold.dart';

class Routes {
  static const String splash = '/';
  static const String login = '/login';
  static const String home = '/home';
  static const String learn = '/learn';
  static const String games = '/games';
  static const String profile = '/profile';
  static const String dashboard = '/home/dashboard';
  static const String letters = '/learn/letters';
  static const String syllables = '/learn/syllables';
  static const String words = '/learn/words';
  static const String voice = '/learn/voice';
  static const String results = '/games/results';
  static const String offline = '/profile/offline';
}

final appRouterProvider = Provider<GoRouter>((ref) {
  final analytics = ref.read(analyticsServiceProvider);

  return GoRouter(
    initialLocation: Routes.splash,
    observers: [analytics.observer],
    routes: [
      GoRoute(
        path: Routes.splash,
        pageBuilder: (context, state) => _buildPage(
          state,
          const SplashScreen(),
        ),
      ),
      GoRoute(
        path: Routes.login,
        pageBuilder: (context, state) => _buildPage(
          state,
          const LoginScreen(),
        ),
      ),
      StatefulShellRoute.indexedStack(
        builder: (context, state, navigationShell) {
          return NavigationScaffold(navigationShell: navigationShell);
        },
        branches: [
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: Routes.home,
                pageBuilder: (context, state) => _buildPage(
                  state,
                  const HomeScreen(),
                ),
                routes: [
                  GoRoute(
                    path: 'dashboard',
                    pageBuilder: (context, state) => _buildPage(
                      state,
                      const DashboardScreen(),
                    ),
                  ),
                ],
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: Routes.learn,
                pageBuilder: (context, state) => _buildPage(
                  state,
                  const LearnScreen(),
                ),
                routes: [
                  GoRoute(
                    path: 'letters',
                    pageBuilder: (context, state) => _buildPage(
                      state,
                      const LearnLettersScreen(),
                    ),
                  ),
                  GoRoute(
                    path: 'syllables',
                    pageBuilder: (context, state) => _buildPage(
                      state,
                      const SyllablesScreen(),
                    ),
                  ),
                  GoRoute(
                    path: 'words',
                    pageBuilder: (context, state) => _buildPage(
                      state,
                      const WordBuildingScreen(),
                    ),
                  ),
                  GoRoute(
                    path: 'voice',
                    pageBuilder: (context, state) => _buildPage(
                      state,
                      const VoiceRecognitionScreen(),
                    ),
                  ),
                ],
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: Routes.games,
                pageBuilder: (context, state) => _buildPage(
                  state,
                  const GamesScreen(),
                ),
                routes: [
                  GoRoute(
                    path: 'results',
                    pageBuilder: (context, state) => _buildPage(
                      state,
                      const ResultsScreen(),
                    ),
                  ),
                ],
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: Routes.profile,
                pageBuilder: (context, state) => _buildPage(
                  state,
                  const ProfileScreen(),
                ),
                routes: [
                  GoRoute(
                    path: 'offline',
                    pageBuilder: (context, state) => _buildPage(
                      state,
                      const OfflineScreen(),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
    ],
  );
});

CustomTransitionPage<void> _buildPage(GoRouterState state, Widget child) {
  return CustomTransitionPage<void>(
    key: state.pageKey,
    child: child,
    transitionDuration: const Duration(milliseconds: 280),
    transitionsBuilder: (context, animation, secondaryAnimation, child) {
      final tween = Tween<Offset>(
        begin: const Offset(0.0, 0.08),
        end: Offset.zero,
      );
      return FadeTransition(
        opacity: animation,
        child: SlideTransition(
          position: animation.drive(tween),
          child: child,
        ),
      );
    },
  );
}
