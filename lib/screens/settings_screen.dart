import 'package:flutter/material.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});
  static const String routeName = '/settings';
  static const String title = 'Settings';
  static const Widget tabIcon = Icon(Icons.settings);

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
