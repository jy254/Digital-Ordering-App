import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';
import 'package:vag2_app/core/constants.dart';
import 'package:vag2_app/core/dimensions.dart';
import 'package:vag2_app/core/text_styles.dart';
import 'package:vag2_app/services/navigation_service.dart';
import 'package:vag2_app/widgets/platform_aware_widget.dart';

class ForgotPasswordScreen extends StatefulWidget {
  const ForgotPasswordScreen({super.key});

  @override
  State<ForgotPasswordScreen> createState() => _ForgotPasswordScreenState();
}

class _ForgotPasswordScreenState extends State<ForgotPasswordScreen> {
  final _emailController = TextEditingController();
  bool _isLoading = false;
  String? _emailError;

  @override
  void dispose() {
    _emailController.dispose();
    super.dispose();
  }

  bool _validateInputs() {
    bool isValid = true;
    
    // Validate email
    if (_emailController.text.isEmpty) {
      setState(() {
        _emailError = 'Please enter your email';
      });
      isValid = false;
    } else if (!_emailController.text.contains('@')) {
      setState(() {
        _emailError = 'Please enter a valid email';
      });
      isValid = false;
    } else {
      setState(() {
        _emailError = null;
      });
    }
    
    return isValid;
  }

  Future<void> _sendResetLink() async {
    if (_validateInputs()) {
      setState(() {
        _isLoading = true;
      });

      // Simulate network delay
      await Future.delayed(const Duration(seconds: 2));

      if (mounted) {
        setState(() {
          _isLoading = false;
        });
        
        showDialog(
          context: context,
          barrierDismissible: false,
          builder: (BuildContext context) {
            return Dialog(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(AppConstants.getPlatformBorderRadius(context) * 2),
              ),
              child: Container(
                padding: EdgeInsets.all(AppDimensions.spacingMedium),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      'Success',
                      style: AppTextStyles.subheading,
                    ),
                    SizedBox(height: AppDimensions.spacingXSmall),
                    Text(
                      'Password reset link sent to your email',
                      style: AppTextStyles.bodyText,
                      textAlign: TextAlign.center,
                    ),
                    SizedBox(height: AppDimensions.spacingMedium),
                    SizedBox(
                      width: double.infinity,
                      height: AppDimensions.buttonHeight,
                      child: PlatformButton(
                        text: 'OK',
                        onPressed: () {
                          // Close dialog
                          Navigator.pop(context);

                          // Navigate back to login screen
                          NavigationService().goBack();
                        },
                        backgroundColor: AppConstants.primaryColor,
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final primaryColor = AppConstants.primaryColor;

    return Scaffold(
      backgroundColor: AppConstants.backgroundColor,
      appBar: AppConstants.isIOS(context)
          ? CupertinoNavigationBar(
              backgroundColor: AppConstants.backgroundColor,
              border: const Border(),
              leading: CupertinoNavigationBarBackButton(
                color: primaryColor,
                onPressed: () => NavigationService().goBack(),
              ),
            )
          : AppBar(
              backgroundColor: Colors.transparent,
              elevation: 0,
              iconTheme: IconThemeData(color: primaryColor),
            ),
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(
            horizontal: AppDimensions.screenPaddingHorizontal,
            vertical: AppDimensions.screenPaddingVertical,
          ),
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                SizedBox(height: AppDimensions.spacingSmall),
                
                // Reset Password Logo
                Container(
                  width: 80,
                  height: 80,
                  decoration: BoxDecoration(
                    color: AppConstants.surfaceColor,
                    shape: BoxShape.circle,
                  ),
                  child: Icon(
                    Icons.lock_reset,
                    size: 40,
                    color: AppConstants.primaryColor,
                  ),
                ),
                
                SizedBox(height: AppDimensions.spacingMedium),
                
                // Forgot Password text
                Text(
                  'Forgot Password',
                  style: AppTextStyles.heading1,
                  textAlign: TextAlign.center,
                ),
                
                SizedBox(height: AppDimensions.spacingXSmall),
                
                // Description text
                Text(
                  'We\'ll send you a link to reset your password.',
                  style: AppTextStyles.bodyText.copyWith(
                    color: AppConstants.lightTextColor,
                  ),
                  textAlign: TextAlign.center,
                ),
                
                SizedBox(height: AppDimensions.spacingMedium),
                
                // Email field
                PlatformTextField(
                  controller: _emailController,
                  placeholder: 'Enter your email address',
                  keyboardType: TextInputType.emailAddress,
                  errorText: _emailError,
                ),
                
                SizedBox(height: AppDimensions.spacingLarge),
                
                // Send button
                SizedBox(
                  width: double.infinity,
                  height: AppDimensions.buttonHeight,
                  child: PlatformButton(
                    text: 'Send Reset Link',
                    onPressed: _sendResetLink,
                    isLoading: _isLoading,
                    backgroundColor: AppConstants.primaryColor,
                    textColor: Colors.white,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}