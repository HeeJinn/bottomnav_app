import 'package:flutter/material.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});
  static const String routeName = '/profile';
  static const String title = 'Profile';
  static const Widget tabIcon = Icon(Icons.person);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Profile'),
      ),
      body: Center(
        child: Text('Welcome to the Profile Screen!'),
      ),
    );
  }
}
