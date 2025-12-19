import 'package:flutter/material.dart';
import 'lib/screens/home_screen.dart';
import 'lib/utils/theme.dart';

void main() {
  runApp(const IAHCreationsApp());
}

class IAHCreationsApp extends StatelessWidget {
  const IAHCreationsApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'The IAH Creations',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.darkTheme,
      home: const HomeScreen(),
    );
  }
}