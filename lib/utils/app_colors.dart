import 'package:flutter/material.dart';

class AppColors {
  // Primary Purple Shades (from the screenshot)
  static const deepPurple = Color(0xFF2D1B4E);        // Main background
  static const darkPurple = Color(0xFF1E1539);        // Darker sections
  static const mediumPurple = Color(0xFF4A2D6E);      // Cards background
  static const lightPurple = Color(0xFF6B4E8C);       // Accents
  static const vibrantPurple = Color(0xFF8B5FBF);     // Highlights
  
  // Gradient Colors
  static const gradientStart = Color(0xFF3D2461);
  static const gradientMiddle = Color(0xFF4A2D6E);
  static const gradientEnd = Color(0xFF2D1B4E);
  
  // UI Elements
  static const white = Colors.white;
  static const lightGray = Color(0xFFE0E0E0);
  static const darkGray = Color(0xFF616161);
  
  // Status Colors
  static const statusGray = Color(0xFFB8B8B8);
  static const statusActive = Color(0xFF6B4E8C);
  
  // Gradients
  static LinearGradient get primaryGradient => const LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [gradientStart, gradientMiddle, gradientEnd],
  );
  
  static LinearGradient get cardGradient => LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [
      mediumPurple.withOpacity(0.6),
      lightPurple.withOpacity(0.4),
    ],
  );
  
  static LinearGradient get darkCardGradient => LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [
      darkPurple.withOpacity(0.9),
      mediumPurple.withOpacity(0.8),
    ],
  );
}