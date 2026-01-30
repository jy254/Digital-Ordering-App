import 'package:flutter/material.dart';
import 'package:vag2_app/core/constants.dart';
import 'package:vag2_app/core/dimensions.dart';
import 'package:vag2_app/core/text_styles.dart';
import 'package:vag2_app/views/auth/login_screen.dart';
import 'package:vag2_app/widgets/platform_aware_widget.dart';
import 'package:vag2_app/services/navigation_service.dart';


//timer functionality
import 'dart:async';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final List<String> backgroundImages = [
    'assets/apps_cover.jpg',
    'assets/apps_cover2.jpeg',
    'assets/apps_cover3.jpg',
  ];
  
  int _currentImageIndex = 0;
  late Timer _imageTimer;
  
  @override
  void initState() {
    super.initState();
    // Set up timer to change background image every 5 seconds
    _imageTimer = Timer.periodic(const Duration(seconds: 5), (timer) {
      setState(() {
        _currentImageIndex = (_currentImageIndex + 1) % backgroundImages.length;
      });
    });
  }
  
  @override
  void dispose() {
    _imageTimer.cancel();
    super.dispose();
  }

  void _navigateToLogin() {
    NavigationService().replaceWithTransition(const LoginScreen());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          // Background image with animation
          AnimatedSwitcher(
            duration: const Duration(milliseconds: 800),
            transitionBuilder: (Widget child, Animation<double> animation) {
              return FadeTransition(opacity: animation, child: child);
            },
            child: Container(
              key: ValueKey<int>(_currentImageIndex),
              width: double.infinity,
              height: double.infinity,
              decoration: BoxDecoration(
                image: DecorationImage(
                  image: AssetImage(backgroundImages[_currentImageIndex]),
                  fit: BoxFit.cover,
                ),
              ),
              // Dark overlay for better text readability
              child: Container(
                color: Colors.black.withOpacity(0.5),
              ),
            ),
          ),
          
          // Content
          SafeArea(
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: AppDimensions.screenPaddingHorizontal),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  const Spacer(flex: 1),
                  
                  // App icon
                  Container(
                    padding: EdgeInsets.all(AppDimensions.spacingSmall),
                    decoration: BoxDecoration(
                      border: Border.all(color: Colors.white, width: 2),
                      borderRadius: BorderRadius.circular(AppConstants.getPlatformBorderRadius(context)),
                    ),
                    child: const Icon(
                      Icons.assignment_outlined,
                      color: Colors.white,
                      size: 48,
                    ),
                  ),
                  
                  SizedBox(height: AppDimensions.spacingMedium),
                  
                  // App name
                  Text(
                    'VAG APP',
                    style: AppTextStyles.heading1.copyWith(
                      color: Colors.white,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  
                  const Spacer(flex: 1),
                  
                  // App description
                  Text(
                    'Simple way to manage your farm',
                    style: AppTextStyles.bodyText.copyWith(
                      color: Colors.white,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  
                  const Spacer(flex: 2),
                  
                  SizedBox(
                    width: double.infinity,
                    height: AppDimensions.buttonHeight,
                    child: PlatformButton(
                      text: 'Start Now',
                      onPressed: _navigateToLogin,
                      backgroundColor: AppConstants.primaryColor,
                    ),
                  ),
                  
                  SizedBox(height: AppDimensions.spacingXLarge),
                ],
              ),
            ),
          ),
        ],
      )   
    );
  }
}