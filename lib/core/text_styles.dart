import 'package:flutter/material.dart';
import 'package:vag2_app/core/constants.dart';

class AppTextStyles {
  // iOS-style text styles
  static const TextStyle heading1 = TextStyle(
    fontSize: 34,
    fontWeight: FontWeight.w700,
    letterSpacing: -0.5,
    color: AppConstants.textColor,
  );

  static const TextStyle heading2 = TextStyle(
    fontSize: 25,
    fontWeight: FontWeight.w500,
    letterSpacing: -0.5,
    color: AppConstants.textColor,
  );

  static const TextStyle heading3 = TextStyle(
    fontSize: 14,
    fontWeight: FontWeight.w500,
    letterSpacing: -0.5,
    color: AppConstants.textColor,
  );
  
  static const TextStyle bodyText = TextStyle(
    fontSize: 15,
    letterSpacing: -0.24,
    color: AppConstants.textColor,
  );
  
  static const TextStyle dividerText = TextStyle(
    color: Colors.grey,
    fontSize: 16,
  );
  
  static const TextStyle bodyTextLink = TextStyle(
    fontSize: 15,
    fontWeight: FontWeight.w500,
    letterSpacing: -0.24,
    color: AppConstants.primaryColor,
  );
  
  static const TextStyle bodyTextGrey = TextStyle(
    fontSize: 15,
    letterSpacing: -0.24,
    color: Colors.grey,
  );
  
  // Add this to your AppTextStyles class
  static const TextStyle bodyTextBold = TextStyle(
    fontSize: 15,
    fontWeight: FontWeight.w700, 
    letterSpacing: -0.24,
    color: Colors.black,
  );
  
  // Additional styles needed for your application
  static const TextStyle subheading = TextStyle(
    fontSize: 18,
    fontWeight: FontWeight.w600,
    letterSpacing: -0.5,
    color: AppConstants.textColor,
  );
  
  static const TextStyle labelText = TextStyle(
    fontSize: 14,
    fontWeight: FontWeight.w500,
    letterSpacing: -0.24,
    color: AppConstants.textColor,
  );
}