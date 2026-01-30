import 'package:flutter/material.dart';
import 'package:vag2_app/core/constants.dart';
import 'package:vag2_app/core/dimensions.dart';
import 'package:vag2_app/core/text_styles.dart';
import 'package:vag2_app/views/auth/forgot_password_screen.dart';
import 'package:vag2_app/views/auth/register_screen.dart'; // Add this import
import 'package:vag2_app/widgets/platform_aware_widget.dart';
import 'package:vag2_app/services/navigation_service.dart';
import 'package:vag2_app/views/home/home_screen.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  bool _isLoading = false;
  bool _obscurePassword = true;
  String? _emailError;
  String? _passwordError;

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  void _togglePasswordVisibility() {
    setState(() {
      _obscurePassword = !_obscurePassword;
    });
  }

  void _navigateToforgotPassword() {
    // Use navigateWithTransition instead of replaceWithTransition
    NavigationService().navigateWithTransition(const ForgotPasswordScreen());
  }

  void _navigateToRegister() {
    NavigationService().navigateWithTransition(const RegisterScreen());
  }

  bool _validateInputs() {
    bool isValid = true;
    setState(() {
      _emailError = null;
      _passwordError = null;

      if (_emailController.text.isEmpty) {
        _emailError = 'Email is required';
        isValid = false;
      } else if (!_emailController.text.contains('@')) {
        _emailError = 'Please enter a valid email';
        isValid = false;
      }

      if (_passwordController.text.isEmpty) {
        _passwordError = 'Password is required';
        isValid = false;
      } else if (_passwordController.text.length < 6) {
        _passwordError = 'Password must be at least 6 characters';
        isValid = false;
      }
    });
    return isValid;
  }

  Future<void> _login() async {
    if (!_validateInputs()) return;
  
    setState(() {
      _isLoading = true;
    });
  
    try {
      // Simulate network delay
      await Future.delayed(const Duration(seconds: 2));
      
      // Check for admin credentials
      if (_emailController.text.toLowerCase() == 'admin@vag2app.com' && 
          _passwordController.text == 'admin123') {
        // Navigate to admin dashboard
        if (mounted) {
          NavigationService().navigateToAdminDashboard();
        }
      } else {
        // Regular user login - navigate to home
        if (mounted) {
          NavigationService().replaceWithTransition(
            const HomeScreen(),
          );
        }
      }
    } catch (e) {
      // Show error dialog
      if (mounted) {
        showDialog(
          context: context,
          builder: (context) => PlatformDialog(
            title: 'Error',
            message: 'Failed to sign in. Please try again.',
            actions: [
              PlatformButton(
                text: 'OK',
                onPressed: () => Navigator.pop(context),
              ),
            ],
          ),
        );
      }
    } finally {
      if (mounted) {
        setState(() {
          _isLoading = false;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Center(
          child: Padding(
            padding: EdgeInsets.symmetric(
              horizontal: AppDimensions.screenPaddingHorizontal,
              vertical: AppDimensions.screenPaddingVertical,
            ),
            child: SingleChildScrollView(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  const SizedBox(height: AppDimensions.spacingLarge),
                  
                  // Welcome text centered
                  const Text(
                    'Welcome Back',
                    style: AppTextStyles.heading1,
                    textAlign: TextAlign.center,
                  ),
                  
                  const SizedBox(height: AppDimensions.spacingXLarge),
                  
                  // Email field
                  SizedBox(
                    width: AppDimensions.formFieldWidth,
                    child: PlatformTextField(
                      controller: _emailController,
                      placeholder: 'Email',
                      keyboardType: TextInputType.emailAddress,
                      errorText: _emailError,

                    ),
                  ),
                  
                  const SizedBox(height: AppDimensions.spacingSmall),
                  
                  // Password field
                  SizedBox(
                    width: AppDimensions.formFieldWidth,
                    child: PlatformTextField(
                      controller: _passwordController,
                      placeholder: 'Password',
                      obscureText: _obscurePassword,
                      suffixIcon: _obscurePassword 
                          ? Icons.visibility_off_outlined 
                          : Icons.visibility_outlined,
                      onSuffixIconPressed: _togglePasswordVisibility,
                      errorText: _passwordError,
                    ),
                  ),
                  
                  const SizedBox(height: AppDimensions.spacingSmall),
                  
                  // Forgot password
                  SizedBox(
                    width: AppDimensions.formFieldWidth,
                    child: Align(
                      alignment: Alignment.centerRight,
                      child: GestureDetector(
                        onTap: _navigateToforgotPassword,
                        child: Text(
                          'Forgot Password?',
                          style: AppTextStyles.bodyTextLink,
                        ),
                      ),
                    ),
                  ),
                  
                  const SizedBox(height: AppDimensions.spacingLarge),
                  
                  // Or sign in with
                  SizedBox(
                    width: AppDimensions.formFieldWidth,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Expanded(child: Divider(thickness: 0.75)),
                        Padding(
                          padding: EdgeInsets.symmetric(horizontal: AppDimensions.spacingMedium),
                          child: Text(
                            'Or Sign in With',
                            style: AppTextStyles.dividerText,
                          ),
                        ),
                        const Expanded(child: Divider(thickness: 0.75)),
                      ],
                    ),
                  ),
                  
                  const SizedBox(height: AppDimensions.spacingMedium),
                  
                  // Social login
                  Material(
                    color: Colors.transparent,
                    child: InkWell(
                      onTap: () {
                        // Add your Google sign-in logic here
                        print('Google sign-in tapped');
                      },
                      borderRadius: BorderRadius.circular(AppDimensions.socialIconSize / 2),
                      child: Container(
                        width: AppDimensions.socialIconSize,
                        height: AppDimensions.socialIconSize,
                        decoration: BoxDecoration(
                          border: Border.all(color: Colors.grey.shade300, width: 1.5),
                          shape: BoxShape.circle,
                        ),
                        child: Center(
                          child: Image.asset(
                            'assets/google_logo.png',
                            height: AppDimensions.socialIconImageSize,
                            width: AppDimensions.socialIconImageSize,
                          ),
                        ),
                      ),
                    ),
                  ),
                  
                  const SizedBox(height: AppDimensions.spacingLarge),
                  
                  // Login button
                  SizedBox(
                    width: AppDimensions.formFieldWidth,
                    height: AppDimensions.buttonHeight,
                    child: PlatformButton(
                      text: 'Sign In',
                      onPressed: _login,
                      isLoading: _isLoading,
                      backgroundColor: AppConstants.primaryColor,
                    ),
                  ),
                  
                  const SizedBox(height: AppDimensions.spacingMedium),
                  
                  // Sign up option
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        "Don't have an account yet? ",
                        style: AppTextStyles.bodyTextGrey,
                      ),
                      GestureDetector(
                        onTap: _navigateToRegister,
                        child: Text(
                          'Sign up',
                          style: AppTextStyles.bodyTextLink,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  // Widget _buildImageContainer(String imagePath) {
  //   return Container(
  //     width: 60,
  //     height: 60,
  //     decoration: BoxDecoration(
  //       borderRadius: BorderRadius.circular(12),
  //     ),
  //     child: ClipRRect(
  //       borderRadius: BorderRadius.circular(12),
  //       child: Image.asset(
  //         imagePath,
  //         fit: BoxFit.cover,
  //       ),
  //     ),
  //   );
  // }
}