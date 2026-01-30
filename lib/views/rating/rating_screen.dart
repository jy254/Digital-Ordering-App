import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import '../../core/constants.dart';
import '../../core/dimensions.dart';
import '../../core/responsive_helper.dart';
import '../../core/text_styles.dart';
import '../../services/navigation_service.dart';
import '../../widgets/platform_aware_widget.dart';

class RatingScreen extends StatefulWidget {
  const RatingScreen({super.key});

  @override
  State<RatingScreen> createState() => _RatingScreenState();
}

class _RatingScreenState extends State<RatingScreen> {
  double _rating = 0.0;
  final _feedbackController = TextEditingController();
  bool _isSubmitting = false;

  @override
  void dispose() {
    _feedbackController.dispose();
    super.dispose();
  }

  void _submitRating() async {
    if (_rating == 0) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: const Text('Please select a rating'),
          backgroundColor: AppConstants.errorColor,
          behavior: SnackBarBehavior.floating,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(
              AppConstants.getPlatformBorderRadius(context),
            ),
          ),
        ),
      );
      return;
    }

    setState(() {
      _isSubmitting = true;
    });

    // Simulate API call
    await Future.delayed(const Duration(seconds: 2));

    if (mounted) {
      setState(() {
        _isSubmitting = false;
      });

      // Show success message
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            'Thank you for your ${_rating.round()}-star rating! Your feedback helps us improve.',
          ),
          backgroundColor: AppConstants.primaryColor,
          behavior: SnackBarBehavior.floating,
          duration: const Duration(seconds: 3),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(
              AppConstants.getPlatformBorderRadius(context),
            ),
          ),
        ),
      );
     

      // Navigate back after a short delay
      Future.delayed(const Duration(milliseconds: 500), () {
        if (mounted) {
          NavigationService().navigateToHome();
        }
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppConstants.getBackgroundColor(context),
      appBar: PlatformAppBar(
        title: 'Rate Our App',
        backgroundColor: AppConstants.getBackgroundColor(context),
        foregroundColor: AppConstants.getTextColor(context),
        leading: 
            IconButton(
                icon: Icon(
                  Icons.arrow_back,
                  color: AppConstants.getTextColor(context),
                ),
                // onPressed: () => Navigator.pop(context),
                onPressed: () => NavigationService().navigateToHome(),
              )
            
      ),
       
      
      body: SingleChildScrollView(
        padding: EdgeInsets.all(AppDimensions.screenPaddingHorizontal),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            SizedBox(height: AppDimensions.spacingLarge),
            
            // App Icon/Logo
            Container(
              width: 90,
              height: 90,
              decoration: BoxDecoration(
                color: AppConstants.primaryColor.withAlpha((255 * 0.1).round()),
                borderRadius: BorderRadius.circular(20),
                border: Border.all(
                  color: AppConstants.primaryColor.withAlpha((255 * 0.2).round()),
                  width: 2,
                ),
              ),
              child: Icon(
                Icons.shopping_bag,
                size: 50,
                color: AppConstants.primaryColor,
              ),
            ),
            
            SizedBox(height: AppDimensions.spacingMedium),
            
            // Title
            Text(
              'How was your experience?',
              style: AppTextStyles.heading1.copyWith(
                fontSize: ResponsiveHelper.getResponsiveFontSize(
                  context,
                  mobile: 24,
                  tablet: 26,
                  desktop: 28,
                ),
                color: AppConstants.getTextColor(context),
              ),
              textAlign: TextAlign.center,
            ),
            
            SizedBox(height: AppDimensions.spacingSmall),
            
            // Subtitle
            Text(
              'Your feedback helps us improve our app and provide better service.',
              style: AppTextStyles.bodyText.copyWith(
                fontSize: ResponsiveHelper.getResponsiveFontSize(
                  context,
                  mobile: 16,
                  tablet: 17,
                  desktop: 18,
                ),
                color: AppConstants.lightTextColor,
              ),
              textAlign: TextAlign.center,
            ),
            
            SizedBox(height: AppDimensions.spacingMedium),
            
            // Star Rating
            Container(
              padding: EdgeInsets.all(AppDimensions.spacingMedium),
              decoration: BoxDecoration(
                color: AppConstants.getCardColor(context),
                borderRadius: BorderRadius.circular(
                  AppConstants.getPlatformBorderRadius(context),
                ),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withAlpha((255 * 0.05).round()),
                    blurRadius: 10,
                    offset: const Offset(0, 2),
                  ),
                ],
              ),
              child: Column(
                children: [
                  Text(
                    'Rate your experience',
                    style: AppTextStyles.bodyTextBold.copyWith(
                      fontSize: ResponsiveHelper.getResponsiveFontSize(
                        context,
                        mobile: 18,
                        tablet: 19,
                        desktop: 20,
                      ),
                      color: AppConstants.getTextColor(context),
                    ),
                  ),
                  SizedBox(height: AppDimensions.spacingSmall),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: List.generate(5, (index) {
                      return GestureDetector(
                        onTap: () {
                          setState(() {
                            _rating = index + 1.0;
                          });
                        },
                        child: Container(
                          padding: const EdgeInsets.all(5),
                          child: Icon(
                            index < _rating.round() 
                                ? Icons.star 
                                : Icons.star_border,
                            color: index < _rating.round() 
                                ? Colors.amber 
                                : Colors.grey.shade400,
                            size: 35,
                          ),
                        ),
                      );
                    }),
                  ),
                  if (_rating > 0) ...[
                    SizedBox(height: AppDimensions.spacingXSmall),
                    Text(
                      _getRatingText(_rating.round()),
                      style: AppTextStyles.bodyText.copyWith(
                        color: AppConstants.primaryColor,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ],
              ),
            ),
            
            SizedBox(height: AppDimensions.spacingLarge),
            
            // Feedback TextField
            Container(
              decoration: BoxDecoration(
                color: AppConstants.getCardColor(context),
                borderRadius: BorderRadius.circular(
                  AppConstants.getPlatformBorderRadius(context),
                ),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.05),
                    blurRadius: 10,
                    offset: const Offset(0, 2),
                  ),
                ],
              ),
              child: TextField(
                controller: _feedbackController,
                maxLines: 4,
                decoration: InputDecoration(
                  // labelText: 'Tell us more about your experience (optional)',
                  hintText: 'Share your thoughts, suggestions, or any issues you encountered...',
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(
                      AppConstants.getPlatformBorderRadius(context),
                    ),
                    borderSide: BorderSide.none,
                  ),
                  filled: true,
                  fillColor: AppConstants.getCardColor(context),
                  contentPadding: EdgeInsets.all(AppDimensions.spacingMedium),
                ),
                style: AppTextStyles.bodyText.copyWith(
                  color: AppConstants.getTextColor(context),
                ),  
              ),
            ),
            
            SizedBox(height: AppDimensions.spacingLarge),
            
            // Submit Button
            SizedBox(
              width: double.infinity,
              height: AppDimensions.buttonHeight,
              child: PlatformButton(
                text: 'Submit',
                onPressed: _submitRating,
                isLoading: _isSubmitting,
                backgroundColor: AppConstants.primaryColor,
              ),
            ),
                        
            // Maybe Later Button
            SizedBox(
              width: double.infinity,
              child: PlatformAwareWidget(
                materialBuilder: (context) => TextButton(
                  onPressed: () {
                    if (Navigator.canPop(context)) {
                      Navigator.pop(context);
                    } else {
                      NavigationService().navigateToHome();
                    }
                  },
                  child: Text(
                    'Maybe Later',
                    style: AppTextStyles.bodyText.copyWith(
                      color: AppConstants.lightTextColor,
                    ),
                  ),
                ),
                cupertinoBuilder: (context) => CupertinoButton(
                  onPressed: () {
                    if (Navigator.canPop(context)) {
                      Navigator.pop(context);
                    } else {
                      NavigationService().navigateToHome();
                    }
                  },
                  child: Text(
                    'Maybe Later',
                    style: AppTextStyles.bodyText.copyWith(
                      color: AppConstants.lightTextColor,
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  String _getRatingText(int rating) {
    switch (rating) {
      case 1:
        return 'Poor';
      case 2:
        return 'Fair';
      case 3:
        return 'Good';
      case 4:
        return 'Very Good';
      case 5:
        return 'Excellent';
      default:
        return '';
    }
  }
}