import 'package:flutter/material.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});
  static final String routeName = '/profile';
  static final String title = 'Profile';
  static final Widget tabIcon = Icon(Icons.person);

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