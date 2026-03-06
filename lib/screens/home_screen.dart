import 'package:bottomnav_app/screens/detail_screen.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});
  static final String routeName = '/';
  static final String title = 'Home';
  static final Widget tabIcon = Icon(Icons.home);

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
                context.go(DetailScreen.routeName);
                
              },
              child: Text('Go to Details'),
            ),
          ],
        ),
      ),
    );
  }
}
