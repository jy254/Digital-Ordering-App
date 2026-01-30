import 'package:flutter/material.dart';
import 'package:vag2_app/core/constants.dart';
import 'package:vag2_app/core/text_styles.dart';
import 'package:vag2_app/core/dimensions.dart';

class AppTheme {
  static ThemeData lightTheme(BuildContext context) {
    return ThemeData(
      brightness: Brightness.light,
      // Main app color
      primaryColor: AppConstants.primaryColor,
      // Background color for screens
      scaffoldBackgroundColor: AppConstants.lightBackgroundColor,
      // Color palette for the app
      colorScheme: ColorScheme.light(
        primary: AppConstants.primaryColor,
        secondary: AppConstants.secondaryColor,
        surface: AppConstants.lightSurfaceColor,
        error: AppConstants.errorColor,
        background: AppConstants.lightBackgroundColor,
      ),
      appBarTheme: const AppBarTheme(
        backgroundColor: AppConstants.primaryColor,
        foregroundColor: Colors.white,
        elevation: 0,
      ),
      // Text styles
      textTheme: TextTheme(
        displayLarge: AppTextStyles.heading1.copyWith(color: AppConstants.lightTextPrimaryColor),
        bodyLarge: AppTextStyles.bodyText.copyWith(color: AppConstants.lightTextPrimaryColor),
        bodyMedium: AppTextStyles.bodyText.copyWith(
          color: AppConstants.lightTextColor,
          fontSize: 14,
        ),
      ),
      
      // Updated button theme using AppDimensions
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: AppConstants.primaryColor,
          foregroundColor: Colors.white,
          minimumSize: Size(
            AppDimensions.buttonMinWidth,
            AppDimensions.buttonMinHeight,
          ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(
              AppConstants.getPlatformBorderRadius(context),
            ),
          ),
          padding: EdgeInsets.symmetric(
            horizontal: AppDimensions.contentSpacing,
            vertical: AppDimensions.contentSpacing * 0.75,
          ),
        ),
      ),
      cardTheme: CardTheme(
        elevation: AppConstants.isIOS(context) ? 1 : 2,
        color: AppConstants.lightBackgroundColor,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppConstants.getPlatformBorderRadius(context)),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppConstants.getPlatformBorderRadius(context)),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppConstants.getPlatformBorderRadius(context)),
          borderSide: const BorderSide(color: AppConstants.primaryColor, width: 2),
        ),
      ),
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          foregroundColor: AppConstants.primaryColor,
          textStyle: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w500,
          ),
        ),
      ),
      dialogTheme: DialogTheme(
        backgroundColor: AppConstants.lightBackgroundColor,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppConstants.getPlatformBorderRadius(context)),
        ),
      ),
    );
  }
  
  static ThemeData darkTheme(BuildContext context) {
    return ThemeData(
      brightness: Brightness.dark,
      // Main app color
      primaryColor: AppConstants.darkPrimaryColor,
      // Background color for screens
      scaffoldBackgroundColor: AppConstants.darkBackgroundColor,
      // Color palette for the app
      colorScheme: ColorScheme.dark(
        primary: AppConstants.darkPrimaryColor,
        secondary: AppConstants.darkSecondaryColor,
        surface: AppConstants.darkSurfaceColor,
        error: AppConstants.errorColor,
        background: AppConstants.darkBackgroundColor,
      ),
      appBarTheme: const AppBarTheme(
        backgroundColor: AppConstants.darkPrimaryColor,
        foregroundColor: Colors.white,
        elevation: 0,
      ),
      // Text styles
      textTheme: TextTheme(
        displayLarge: AppTextStyles.heading1.copyWith(color: AppConstants.darkTextPrimaryColor),
        bodyLarge: AppTextStyles.bodyText.copyWith(color: AppConstants.darkTextPrimaryColor),
        bodyMedium: AppTextStyles.bodyText.copyWith(
          color: AppConstants.darkTextSecondaryColor,
          fontSize: 14,
        ),
      ),
      
      // Updated button theme using AppDimensions
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: AppConstants.darkPrimaryColor,
          foregroundColor: Colors.white,
          minimumSize: Size(
            AppDimensions.buttonMinWidth,
            AppDimensions.buttonMinHeight,
          ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(
              AppConstants.getPlatformBorderRadius(context),
            ),
          ),
          padding: EdgeInsets.symmetric(
            horizontal: AppDimensions.contentSpacing,
            vertical: AppDimensions.contentSpacing * 0.75,
          ),
        ),
      ),
      cardTheme: CardTheme(
        elevation: AppConstants.isIOS(context) ? 1 : 2,
        color: AppConstants.darkSurfaceColor,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppConstants.getPlatformBorderRadius(context)),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppConstants.getPlatformBorderRadius(context)),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppConstants.getPlatformBorderRadius(context)),
          borderSide: const BorderSide(color: AppConstants.darkPrimaryColor, width: 2),
        ),
      ),
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          foregroundColor: AppConstants.darkPrimaryColor,
          textStyle: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w500,
          ),
        ),
      ),
      dialogTheme: DialogTheme(
        backgroundColor: AppConstants.darkSurfaceColor,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppConstants.getPlatformBorderRadius(context)),
        ),
      ),
    );
  }
}
