import 'package:bottomnav_app/screens/home_screen.dart';
import 'package:bottomnav_app/screens/profile_screen.dart';
import 'package:bottomnav_app/screens/settings_screen.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class ScaffoldWithNavBar extends StatelessWidget {
  const ScaffoldWithNavBar({super.key, required this.navigationShell});

  final StatefulNavigationShell navigationShell;

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: navigationShell.currentIndex == 0,
      onPopInvokedWithResult: (bool didPop, Object? result) {
        if (didPop) return;
        if (navigationShell.currentIndex != 0) {
          navigationShell.goBranch(0);
        }
      },
      child: Scaffold(
        body: navigationShell,
        bottomNavigationBar: NavigationBar(
          selectedIndex: navigationShell.currentIndex,
          onDestinationSelected: (int index) {
            _onTap(context, index);
          },
          destinations: [
            NavigationDestination(
              icon: HomeScreen.tabIcon,
              label: HomeScreen.title,
            ),
            NavigationDestination(
              icon: SettingsScreen.tabIcon,
              label: SettingsScreen.title,
            ),
            NavigationDestination(
              icon: ProfileScreen.tabIcon,
              label: ProfileScreen.title,
            ),
          ],
        ),
      ),
    );
  }

  void _onTap(BuildContext context, int index) {
    navigationShell.goBranch(
      index,
      initialLocation: index == navigationShell.currentIndex,
    );
  }
}
