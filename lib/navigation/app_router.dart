import 'package:bottomnav_app/navigation/scaff_with_nav.dart';
import 'package:bottomnav_app/screens/detail_screen.dart';
import 'package:bottomnav_app/screens/home_screen.dart';
import 'package:bottomnav_app/screens/profile_screen.dart';
import 'package:bottomnav_app/screens/settings_screen.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

final GlobalKey<NavigatorState> _rootNavigatorKey = GlobalKey<NavigatorState>();

final GoRouter router = GoRouter(
  navigatorKey: _rootNavigatorKey,
  initialLocation: HomeScreen.routeName,
  routes: [
    StatefulShellRoute.indexedStack(
      builder: (context, state, navigationShell) {
        return ScaffoldWithNavBar(navigationShell: navigationShell);
      },
      branches: [
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: HomeScreen.routeName,
              builder: (context, state) => const HomeScreen(),
              routes: [
                GoRoute(
                  // Keep Home details in the Home branch stack so each tab
                  // manages its own navigation history independently.
                  path: DetailScreen.routeName,
                  // use parentNav if fullscreen
                  parentNavigatorKey: _rootNavigatorKey,
                  builder: (context, state) => const DetailScreen(),
                ),
              ],
            ),
          ],
        ),
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: SettingsScreen.routeName,
              builder: (context, state) => const SettingsScreen(),
            ),
          ],
        ),
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: ProfileScreen.routeName,
              builder: (context, state) => const ProfileScreen(),
            ),
          ],
        ),
      ],
    ),
  ],
);
