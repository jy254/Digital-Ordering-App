import 'package:flutter/material.dart';

class AppConstants {
  // Primary colors based on the Vitrox Agritech mood board
  static const Color primaryColor = Color(0xFF7BBBA4); // Light green from the mood board
  static const Color secondaryColor = Color(0xFF2F5A7E); // Dark blue from the mood board
  static const Color accentColor = Color(0xFFE6F2ED); // Light mint background
  
  // Light theme colors
  static const Color lightTextColor = Color(0xFF666666);
  static const Color lightBackgroundColor = Colors.white;
  static const Color lightSurfaceColor = Color(0xFFF5F5F5);
  static const Color lightTextPrimaryColor = Color(0xFF333333);
  
  // Dark theme colors
  static const Color darkPrimaryColor = Color(0xFF7BBBA4); // Keep same primary for consistency
  static const Color darkSecondaryColor = Color(0xFF4A7BA7); // Lighter blue for dark mode
  static const Color darkAccentColor = Color(0xFF1E3A2E); // Dark mint background
  static const Color darkBackgroundColor = Color.fromARGB(255, 41, 51, 44); // Material dark background
  static const Color darkSurfaceColor = Color(0xFF1E1E1E); // Dark surface
  static const Color darkTextPrimaryColor = Color(0xFFE0E0E0); // Light text for dark mode
  static const Color darkTextSecondaryColor = Color(0xFFB0B0B0); // Secondary text for dark mode
  
  // Dynamic colors based on theme
  static Color getDividerColor(BuildContext context) {
    return Theme.of(context).brightness == Brightness.dark 
        ? Colors.grey.withOpacity(0.2) 
        : Colors.grey.withOpacity(0.3);
  }
  
  static Color getTextColor(BuildContext context) {
    return Theme.of(context).brightness == Brightness.dark 
        ? darkTextPrimaryColor 
        : lightTextPrimaryColor;
  }
  
  static Color getSecondaryTextColor(BuildContext context) {
    return Theme.of(context).brightness == Brightness.dark 
        ? darkTextSecondaryColor 
        : lightTextColor;
  }

  static Color getAccentColor(BuildContext context) {
    return Theme.of(context).brightness == Brightness.dark 
        ? darkAccentColor 
        : accentColor;
  }
  
  static Color getBackgroundColor(BuildContext context) {
    return Theme.of(context).brightness == Brightness.dark 
        ? darkBackgroundColor 
        : lightBackgroundColor;
  }
  
  static Color getSurfaceColor(BuildContext context) {
    return Theme.of(context).brightness == Brightness.dark 
        ? darkSurfaceColor 
        : lightSurfaceColor;
  }
  static Color getTextPrimaryColor(BuildContext context) {
    return Theme.of(context).brightness == Brightness.dark
        ? darkTextPrimaryColor
        : lightTextPrimaryColor;
  }

  static Color getTextSecondaryColor(BuildContext context) {
    return Theme.of(context).brightness == Brightness.dark
        ? darkTextSecondaryColor
        : lightTextColor;
  }

  static Color getBorderColor(BuildContext context) {
    return Theme.of(context).brightness == Brightness.dark
        ? Colors.grey.withOpacity(0.3)
        : Colors.grey.withOpacity(0.3);
  }

  static Color getCardColor(BuildContext context) {
    return Theme.of(context).brightness == Brightness.dark
        ? darkSurfaceColor
        : Colors.white;
  }

  static Color getIconColor(BuildContext context) {
    return Theme.of(context).brightness == Brightness.dark
        ? Colors.grey.shade400
        : Colors.grey.shade600;
  }

 
  // Legacy colors for backward compatibility
  static const Color textColor = Color(0xFF333333);
  static const Color textPrimaryColor = Color(0xFF333333);
  static const Color textSecondaryColor = Color(0xFF666666);
  static const Color backgroundColor = Colors.white;
  static const Color surfaceColor = Color(0xFFF5F5F5);
  
  // Border radius values
  static double getPlatformBorderRadius(BuildContext context) {
    return isIOS(context) ? 10.0 : 8.0;  // iOS uses 10.0, Android uses 8.0
  }
  
  // Success, error, warning colors
  static const Color successColor = Color(0xFF4CAF50);
  static const Color errorColor = Color(0xFFE53935);
  static const Color warningColor = Color(0xFFFFC107);
  static const Color infoColor = Color(0xFF2196F3);
  
  // Helper method to determine platform
  static bool isIOS(BuildContext context) {
    return Theme.of(context).platform == TargetPlatform.iOS;
  }
  
  // App name
  static const String appName = "VAG App";
  
  // Animation durations
  static const Duration shortAnimationDuration = Duration(milliseconds: 200);
  static const Duration mediumAnimationDuration = Duration(milliseconds: 400);
  static const Duration longAnimationDuration = Duration(milliseconds: 800);

  static var animationDuration;
}