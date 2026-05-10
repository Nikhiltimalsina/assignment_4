import 'package:assignment_4/screens/dashboard_screen.dart';
import 'package:flutter/material.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Assignment 4',
      debugShowCheckedModeBanner: false,
      home: const DashboardScreen(),
    );
  }
}