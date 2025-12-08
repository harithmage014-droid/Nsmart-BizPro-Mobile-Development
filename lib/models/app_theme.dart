import 'package:flutter/material.dart';

/// Model class representing a theme with all its colors and gradients
class AppTheme {
  final String id;
  final String name;
  final Color deepPurple;
  final Color darkPurple;
  final Color mediumPurple;
  final Color lightPurple;
  final Color vibrantPurple;
  final Color gradientStart;
  final Color gradientMiddle;
  final Color gradientEnd;
  
  // NEW: Text colors for proper contrast on light/dark backgrounds
  final Color primaryText;
  final Color secondaryText;
  final bool isDark;

  const AppTheme({
    required this.id,
    required this.name,
    required this.deepPurple,
    required this.darkPurple,
    required this.mediumPurple,
    required this.lightPurple,
    required this.vibrantPurple,
    required this.gradientStart,
    required this.gradientMiddle,
    required this.gradientEnd,
    required this.primaryText,
    required this.secondaryText,
    required this.isDark,
  });

  /// Primary gradient used in app bars and main backgrounds
  LinearGradient get primaryGradient => LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [gradientStart, gradientMiddle, gradientEnd],
  );

  /// Card gradient for elevated elements
  LinearGradient get cardGradient => LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [
      mediumPurple.withOpacity(0.6),
      lightPurple.withOpacity(0.4),
    ],
  );

  /// Dark card gradient for emphasis elements
  LinearGradient get darkCardGradient => LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [
      darkPurple.withOpacity(0.9),
      mediumPurple.withOpacity(0.8),
    ],
  );

  /// Drawer gradient matching your existing drawer style
  LinearGradient get drawerGradient => LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [
      deepPurple,
      gradientMiddle,
      darkPurple,
      deepPurple,
    ],
    stops: const [0.0, 0.3, 0.7, 1.0],
  );
}

/// Collection of all available themes
class AppThemes {
  // Light/White Theme - NEW DEFAULT with proper text colors
  static const AppTheme lightTheme = AppTheme(
    id: 'light',
    name: 'Light & Clean',
    deepPurple: Color(0xFF1565C0),     // Deep Blue for cards
    darkPurple: Color(0xFF0D47A1),     // Darker Blue
    mediumPurple: Color(0xFF1976D2),   // Medium Blue
    lightPurple: Color(0xFF42A5F5),    // Light Blue
    vibrantPurple: Color(0xFF64B5F6),  // Vibrant Blue
    gradientStart: Color(0xFFFFFFFF),  // White
    gradientMiddle: Color(0xFFF8F9FA), // Very light gray
    gradientEnd: Color(0xFFF1F3F4),    // Light gray
    primaryText: Color(0xFF212121),    // Dark text for light background
    secondaryText: Color(0xFF757575),  // Gray text
    isDark: false,
  );

  // Pure Dark Mode - Black & White (for Dark Mode toggle)
  static const AppTheme darkTheme = AppTheme(
    id: 'dark',
    name: 'Dark Mode',
    deepPurple: Color(0xFF121212),     // Almost black
    darkPurple: Color(0xFF000000),     // Pure black
    mediumPurple: Color(0xFF1E1E1E),   // Dark gray
    lightPurple: Color(0xFF2C2C2C),    // Medium gray
    vibrantPurple: Color(0xFF3A3A3A),  // Light gray
    gradientStart: Color(0xFF121212),  // Dark gray
    gradientMiddle: Color(0xFF1A1A1A), // Slightly lighter
    gradientEnd: Color(0xFF0A0A0A),    // Almost black
    primaryText: Color(0xFFFFFFFF),    // White text for dark background
    secondaryText: Color(0xFFB0B0B0),  // Light gray text
    isDark: true,
  );

  // Default Purple Theme (Your original theme)
  static const AppTheme defaultTheme = AppTheme(
    id: 'default',
    name: 'Purple Dream',
    deepPurple: Color(0xFF2D1B4E),
    darkPurple: Color(0xFF1E1539),
    mediumPurple: Color(0xFF4A2D6E),
    lightPurple: Color(0xFF6B4E8C),
    vibrantPurple: Color(0xFF8B5FBF),
    gradientStart: Color(0xFF3D2461),
    gradientMiddle: Color(0xFF4A2D6E),
    gradientEnd: Color(0xFF2D1B4E),
    primaryText: Color(0xFFFFFFFF),    // White text for dark background
    secondaryText: Color(0xFFE0E0E0),  // Light gray text
    isDark: true,
  );

  // Ocean Blue Theme
  static const AppTheme oceanBlue = AppTheme(
    id: 'ocean_blue',
    name: 'Ocean Blue',
    deepPurple: Color(0xFF0D3B66),
    darkPurple: Color(0xFF001F3F),
    mediumPurple: Color(0xFF1E5A8E),
    lightPurple: Color(0xFF3A7CA5),
    vibrantPurple: Color(0xFF4A9FD8),
    gradientStart: Color(0xFF184563),
    gradientMiddle: Color(0xFF1E5A8E),
    gradientEnd: Color(0xFF0D3B66),
    primaryText: Color(0xFFFFFFFF),
    secondaryText: Color(0xFFE0E0E0),
    isDark: true,
  );

  // Forest Green Theme
  static const AppTheme forestGreen = AppTheme(
    id: 'forest_green',
    name: 'Forest Green',
    deepPurple: Color(0xFF1B4E3D),
    darkPurple: Color(0xFF153921),
    mediumPurple: Color(0xFF2D6E4A),
    lightPurple: Color(0xFF4E8C6B),
    vibrantPurple: Color(0xFF5FBF8B),
    gradientStart: Color(0xFF24613D),
    gradientMiddle: Color(0xFF2D6E4A),
    gradientEnd: Color(0xFF1B4E3D),
    primaryText: Color(0xFFFFFFFF),
    secondaryText: Color(0xFFE0E0E0),
    isDark: true,
  );

  // Sunset Orange Theme
  static const AppTheme sunsetOrange = AppTheme(
    id: 'sunset_orange',
    name: 'Sunset Orange',
    deepPurple: Color(0xFF4E2D1B),
    darkPurple: Color(0xFF391E15),
    mediumPurple: Color(0xFF6E4A2D),
    lightPurple: Color(0xFF8C6B4E),
    vibrantPurple: Color(0xFFBF8B5F),
    gradientStart: Color(0xFF613D24),
    gradientMiddle: Color(0xFF6E4A2D),
    gradientEnd: Color(0xFF4E2D1B),
    primaryText: Color(0xFFFFFFFF),
    secondaryText: Color(0xFFE0E0E0),
    isDark: true,
  );

  // Rose Pink Theme
  static const AppTheme rosePink = AppTheme(
    id: 'rose_pink',
    name: 'Rose Pink',
    deepPurple: Color(0xFF4E1B3D),
    darkPurple: Color(0xFF391521),
    mediumPurple: Color(0xFF6E2D5A),
    lightPurple: Color(0xFF8C4E7A),
    vibrantPurple: Color(0xFFBF5FA0),
    gradientStart: Color(0xFF612445),
    gradientMiddle: Color(0xFF6E2D5A),
    gradientEnd: Color(0xFF4E1B3D),
    primaryText: Color(0xFFFFFFFF),
    secondaryText: Color(0xFFE0E0E0),
    isDark: true,
  );

  // Midnight Dark Theme
  static const AppTheme midnightDark = AppTheme(
    id: 'midnight_dark',
    name: 'Midnight Dark',
    deepPurple: Color(0xFF1A1A2E),
    darkPurple: Color(0xFF16213E),
    mediumPurple: Color(0xFF0F3460),
    lightPurple: Color(0xFF1F4068),
    vibrantPurple: Color(0xFF2F5C85),
    gradientStart: Color(0xFF1E2A3A),
    gradientMiddle: Color(0xFF0F3460),
    gradientEnd: Color(0xFF1A1A2E),
    primaryText: Color(0xFFFFFFFF),
    secondaryText: Color(0xFFE0E0E0),
    isDark: true,
  );

  // Teal Turquoise Theme
  static const AppTheme tealTurquoise = AppTheme(
    id: 'teal_turquoise',
    name: 'Teal Turquoise',
    deepPurple: Color(0xFF1B4E4E),
    darkPurple: Color(0xFF153939),
    mediumPurple: Color(0xFF2D6E6E),
    lightPurple: Color(0xFF4E8C8C),
    vibrantPurple: Color(0xFF5FBFBF),
    gradientStart: Color(0xFF246161),
    gradientMiddle: Color(0xFF2D6E6E),
    gradientEnd: Color(0xFF1B4E4E),
    primaryText: Color(0xFFFFFFFF),
    secondaryText: Color(0xFFE0E0E0),
    isDark: true,
  );

  // Royal Purple Theme
  static const AppTheme royalPurple = AppTheme(
    id: 'royal_purple',
    name: 'Royal Purple',
    deepPurple: Color(0xFF3D1B4E),
    darkPurple: Color(0xFF291539),
    mediumPurple: Color(0xFF5A2D6E),
    lightPurple: Color(0xFF7A4E8C),
    vibrantPurple: Color(0xFFA05FBF),
    gradientStart: Color(0xFF452461),
    gradientMiddle: Color(0xFF5A2D6E),
    gradientEnd: Color(0xFF3D1B4E),
    primaryText: Color(0xFFFFFFFF),
    secondaryText: Color(0xFFE0E0E0),
    isDark: true,
  );

  /// Get all available themes
  static List<AppTheme> get allThemes => const [
        lightTheme,       // Light theme first - DEFAULT
        darkTheme,        // Pure Dark Mode (black & white) - For Dark Mode toggle only
        defaultTheme,     // Purple Dream
        oceanBlue,
        forestGreen,
        sunsetOrange,
        rosePink,
        midnightDark,
        tealTurquoise,
        royalPurple,
      ];

  /// Get themes for theme selector (excludes pure dark mode)
  static List<AppTheme> get selectableThemes => const [
        lightTheme,       // Light & Clean
        defaultTheme,     // Purple Dream
        oceanBlue,
        forestGreen,
        sunsetOrange,
        rosePink,
        midnightDark,
        tealTurquoise,
        royalPurple,
      ];

  /// Get a theme by its ID
  static AppTheme getThemeById(String id) {
    return allThemes.firstWhere(
      (theme) => theme.id == id,
      orElse: () => lightTheme, // Light theme as default
    );
  }
}