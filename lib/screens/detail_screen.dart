import 'package:flutter/material.dart';

class DetailScreen extends StatelessWidget {
  const DetailScreen({super.key});
  // This is the child path inside the Home branch route definition.
  static const String routeName = 'details';
  // This is the full location used when navigating with push/go.
  static const String fullPath = '/details';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Details'),
      ),
      body: Center(
        child: Text('Welcome to the Details Screen!'),
      ),
    );
  }
}
