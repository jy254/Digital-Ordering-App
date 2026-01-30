import 'package:flutter/material.dart';
import 'package:vag2_app/core/constants.dart';
import 'package:vag2_app/core/dimensions.dart';
// import 'package:vag2_app/core/responsive_helper.dart'; // We no longer need this
import 'package:vag2_app/core/text_styles.dart';
import 'package:vag2_app/services/navigation_service.dart';
import 'package:vag2_app/widgets/platform_aware_widget.dart';


class AboutScreen extends StatelessWidget {
  const AboutScreen({super.key});
 
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: PlatformAppBar(
        title: 'About Us', // Fixed: was showing 'Terms & Conditions'
        backgroundColor: AppConstants.getBackgroundColor(context),
        foregroundColor: AppConstants.getTextColor(context),
        leading: IconButton(
          icon: Icon(Icons.arrow_back, color: AppConstants.getTextColor(context)),
          onPressed: () {
            if (Navigator.canPop(context)) {
              Navigator.pop(context);
            } else {
              NavigationService().navigateToHome();
            }
          },
        ),
      ),
      
      body: SingleChildScrollView(
        padding: EdgeInsets.all(AppDimensions.screenPaddingHorizontal),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: Container(
                width: 150,
                height: 150,
                decoration: BoxDecoration(
                  color: AppConstants.primaryColor.withOpacity(0.1),
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  Icons.business,
                  size: 80,
                  color: AppConstants.primaryColor,
                ),
              ),
            ),
            SizedBox(height: AppDimensions.spacingLarge),
            
            // Use the new responsive text builder here
            _buildResponsiveText(
              context,
              text: 'Welcome to VAG App',
              style: AppTextStyles.heading1,
              mobileSize: 24,
              tabletSize: 26,
              desktopSize: 28,
            ),
            
            SizedBox(height: AppDimensions.spacingMedium),
            Text(
              'Our Mission',
              style: AppTextStyles.subheading.copyWith(
                color: AppConstants.primaryColor,
              ),
            ),
            SizedBox(height: AppDimensions.spacingSmall),
            Text(
              'We are committed to providing fresh, high-quality agricultural products to our customers while supporting local farmers and sustainable farming practices.',
              style: AppTextStyles.bodyText.copyWith(
                color: AppConstants.getTextColor(context),
              ),
            ),
            SizedBox(height: AppDimensions.spacingLarge),
            Text(
              'Our Story',
              style: AppTextStyles.subheading.copyWith(
                color: AppConstants.primaryColor,
              ),
            ),
            SizedBox(height: AppDimensions.spacingSmall),
            Text(
              'Founded in 2023, VAG App has grown from a small local business to a trusted name in agricultural products. Our journey has been guided by our commitment to quality, sustainability, and customer satisfaction.',
              style: AppTextStyles.bodyText.copyWith(
                color: AppConstants.getTextColor(context),
              ),
            ),
            SizedBox(height: AppDimensions.spacingLarge),
            Text(
              'Our Values',
              style: AppTextStyles.subheading.copyWith(
                color: AppConstants.primaryColor,
              ),
            ),
            SizedBox(height: AppDimensions.spacingSmall),
            _buildValueItem(context, 'Quality', 'We source only the freshest and highest quality products.'),
            _buildValueItem(context, 'Sustainability', 'We support environmentally friendly farming practices.'),
            _buildValueItem(context, 'Community', 'We believe in giving back to the communities we serve.'),
            _buildValueItem(context, 'Innovation', 'We continuously improve our services and products.'),
          ],
        ),
      ),
    );
  }

  /// Safely builds a responsive Text widget using LayoutBuilder.
  Widget _buildResponsiveText(
    BuildContext context, {
    required String text,
    required TextStyle style,
    required double mobileSize,
    required double tabletSize,
    required double desktopSize,
  }) {
    return LayoutBuilder(
      builder: (BuildContext context, BoxConstraints constraints) {
        final double fontSize;
        // Use the available width from constraints to determine font size
        if (constraints.maxWidth >= 1100) { // Desktop
          fontSize = desktopSize;
        } else if (constraints.maxWidth >= 650) { // Tablet
          fontSize = tabletSize;
        } else { // Mobile
          fontSize = mobileSize;
        }

        return Text(
          text,
          style: style.copyWith(fontSize: fontSize),
        );
      },
    );
  }

  Widget _buildValueItem(BuildContext context, String title, String description) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: AppDimensions.spacingXSmall),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(
            Icons.check_circle,
            color: AppConstants.primaryColor,
            size: 20,
          ),
          SizedBox(width: AppDimensions.spacingSmall),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: AppTextStyles.bodyTextBold.copyWith(
                    color: AppConstants.getTextColor(context),
                  ),
                ),
                Text(
                  description,
                  style: AppTextStyles.bodyTextGrey.copyWith(
                    color: AppConstants.getTextColor(context),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}