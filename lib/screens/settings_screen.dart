import 'package:flutter/material.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});
  static final String routeName = '/settings';
  static final String title = 'Settings';
  static final Widget tabIcon = Icon(Icons.settings);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Settings'),
      ),
      body: Center(
        child: Text('Welcome to the Settings Screen!'),
      ),
    );
  }
}