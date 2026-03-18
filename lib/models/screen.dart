import 'package:flutter/material.dart';

abstract class Screen {
  final String routeName;
  final String title;
  final Icon tabIcon;

  Screen({required this.routeName, required this.title, required this.tabIcon});
  
}