import 'package:bottomnav_app/screens/detail_screen.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});
  static const String routeName = '/';
  static const String title = 'Home';
  static const Widget tabIcon = Icon(Icons.home);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Home')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text('Welcome to the Home Screen!'),
            SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                // Push onto the Home branch stack so the bottom-nav state is
                // preserved while users drill into Home-specific pages.
                context.push(DetailScreen.fullPath);
              },
              child: Text('Go to Details'),
            ),
          ],
        ),
      ),
    );
  }
}
