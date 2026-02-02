import 'package:flutter/material.dart';

/// Centralized color management for the Qafela app
/// All colors used throughout the app should be defined here
/// This makes it easy to update colors globally by changing values in one place
class ColorManager {
  // Primary Colors - Desert Theme
  static const Color primary = Color(0xFFD1913C);
  static const Color primaryLight = Color(0xFFFFD194);
  static const Color primaryDark = Color(0xFF8B6914);
  
  // Secondary Colors - Lighter variants
  static const Color secondary = Color(0xFF6D5047);
  static const Color secondaryLight = Color(0xFF9D7E73);
  static const Color secondaryDark = Color(0xFF2D2619); // Dark brown for cards
  
  // Background Colors
  static const Color background = Color(0xFFFDF6EC);
  static const Color backgroundLight = Color(0xFFFBE6C2);
  static const Color backgroundDark = Color(0xFF221D10); // Dark background
  
  // Scaffold Background - Dark theme (dark brown) / Light theme (light beige)
  static const Color scaffoldBackground = Color(0xFF221D10); // Dark theme
  static const Color scaffoldBackgroundLight = Color(0xFFFAF7F2); // Light theme - softer warm beige (better contrast)
  
  // Surface Colors
  static const Color surface = Color(0xFFF9D29D);
  static const Color surfaceLight = Color(0xFFFFFBF5); // Softer surface for light theme
  static const Color surfaceDark = Color(0xFF1A0E08);
  
  // Light Theme Colors - Improved for better readability and visual appeal
  static const Color cardBackgroundLight = Color(0xFFFFFFFF); // Pure white cards for light theme
  static const Color appBarBackgroundLight = Color(0xFFC9882E); // Deeper, richer gold for better contrast
  static const Color textPrimaryLight = Color(0xFF2C1810); // Much darker brown/almost black for excellent readability
  static const Color textSecondaryLight = Color(0xFF5D4037); // Darker brown for secondary text (good contrast)
  
  // Text Colors
  static const Color textPrimary = Color(0xFF5D4037);
  static const Color textSecondary = Color(0xFF8D6E63);
  static const Color textLight = Color(0xFFBCAAA4);
  static const Color textDark = Color(0xFF2C1810);
  
  // Status Colors
  static const Color success = Color(0xFF4CAF50);
  static const Color warning = Color(0xFFFF9800);
  static const Color error = Color(0xFFE53935);
  static const Color info = Color(0xFF2196F3);
  
  // Lighter Status Colors
  static const Color successLight = Color(0xFF81C784);
  static const Color warningLight = Color(0xFFFFB74D);
  static const Color errorLight = Color(0xFFE57373);
  static const Color infoLight = Color(0xFF64B5F6);
  
  // Neutral Colors
  static const Color white = Color(0xFFFFFFFF);
  static const Color black = Color(0xFF000000);
  static const Color grey = Color(0xFF9E9E9E);
  static const Color lightGrey = Color(0xFFE0E0E0);
  static const Color darkGrey = Color(0xFF424242);
  
  // Additional Light Colors
  static const Color beige = Color(0xFFF5E6D3);
  static const Color lightBeige = Color(0xFFFAF0E6);
  static const Color cream = Color(0xFFFFF8DC);
  static const Color sand = Color(0xFFE6D5B8);
  static const Color lightSand = Color(0xFFF0E6D2);
  
  // Accent Colors (Lighter variants)
  static const Color gold = Color(0xFFFFD700);
  static const Color lightGold = Color(0xFFFFE082);
  static const Color bronze = Color(0xFFCD7F32);
  static const Color lightBronze = Color(0xFFDE9A4A);
  static const Color silver = Color(0xFFC0C0C0);
  static const Color lightSilver = Color(0xFFE0E0E0);
  
  // Purple/Blue variants for rarity
  static const Color purple = Color(0xFF9C27B0);
  static const Color lightPurple = Color(0xFFBA68C8);
  static const Color blue = Color(0xFF2196F3);
  static const Color lightBlue = Color(0xFF64B5F6);
  static const Color teal = Color(0xFF009688);
  static const Color lightTeal = Color(0xFF4DB6AC);
  
  // Border Colors
  static const Color borderColor = Color(0xFFD7CCC8);
  static const Color borderLight = Color(0xFFEFEBE9);
  static const Color borderDark = Color(0xFF5D4037);
  
  // Shadow Colors
  static const Color shadowColor = Color(0x1A000000);
  static const Color shadowLight = Color(0x0A000000);
  static const Color shadowDark = Color(0x33000000);
  
  // Gradient Colors
  static const List<Color> primaryGradient = [
    Color(0xFFFBE6C2),
    Color(0xFFF9D29D),
  ];
  
  static const List<Color> goldGradient = [
    Color(0xFFD1913C),
    Color(0xFFFFD194),
  ];
  
  static const List<Color> sandGradient = [
    Color(0xFFFDF6EC),
    Color(0xFFFBE6C2),
  ];

  // Theme-specific color getters for easy access
  // These can be accessed via Theme.of(context).colorScheme or directly
  
  /// Get card background color (dark brown for dark theme)
  static Color get cardBackground => secondaryDark;
  
  /// Get light card background color (gold/beige for user stats, etc.)
  static Color get lightCardBackground => primaryLight;
  
  /// Get text color for dark backgrounds
  static Color get textOnDark => white;
  
  /// Get text color for light backgrounds
  static Color get textOnLight => textPrimary;
  
  /// Get primary text color based on theme
  static Color getTextColor(BuildContext context) {
    return Theme.of(context).brightness == Brightness.dark 
        ? white 
        : textPrimary;
  }
  
  /// Get card color based on theme
  static Color getCardColor(BuildContext context) {
    return Theme.of(context).brightness == Brightness.dark 
        ? secondaryDark 
        : cardBackgroundLight;
  }
  
  /// Get scaffold background color based on theme
  static Color getScaffoldBackground(BuildContext context) {
    return Theme.of(context).brightness == Brightness.dark 
        ? scaffoldBackground 
        : scaffoldBackgroundLight;
  }
}
