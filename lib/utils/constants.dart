import 'package:flutter/material.dart';

class AppConstants {
  static const String appName = 'The IAH Creations';
  static const String appVersion = '5.0.0';
  static const String businessCardUrl = 'https://infinity-aggarwalharshul.github.io/The-IAH-Creations-Virtual-Business-Card/';
  static const String contactEmail = 'theiahcreations@gmail.com';
  static const String upiId = 'aggarwalharshul49@okicici';
  
  // Colors
  static const Color primaryColor = Color(0xFF2563EB); // Blue 600
  static const Color secondaryColor = Color(0xFF9333EA); // Purple 600
  static const Color backgroundColor = Color(0xFF111827); // Gray 900
  static const Color surfaceColor = Color(0xFF1F2937); // Gray 800
  static const Color accentColor = Color(0xFF4ADE80); // Green 400
  
  // Gradients
  static const LinearGradient primaryGradient = LinearGradient(
    colors: [primaryColor, secondaryColor],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );
  
  static const LinearGradient backgroundGradient = LinearGradient(
    colors: [Color(0xFF111827), Color(0xFF1E1B4B), Color(0xFF312E81)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );
}
