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
                  path: DetailScreen.routeName,
                  builder: (context, state) => DetailScreen(),
                  parentNavigatorKey: _rootNavigatorKey,
                ),
              ],
            ),
          ],
        ),
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: SettingsScreen.routeName,
              builder: (context, state) => SettingsScreen(),
            ),
          ],
        ),
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: ProfileScreen.routeName,
              builder: (context, state) => ProfileScreen(),
            ),
          ],
        ),
      ],
    ),
  ],
);
