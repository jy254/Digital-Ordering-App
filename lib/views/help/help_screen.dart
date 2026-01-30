import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:vag2_app/core/constants.dart';
import 'package:vag2_app/core/dimensions.dart';
import 'package:vag2_app/core/responsive_helper.dart';
import 'package:vag2_app/core/text_styles.dart';
import 'package:vag2_app/services/navigation_service.dart';

class HelpScreen extends StatelessWidget {
  const HelpScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Help Center',
          style: AppTextStyles.heading1.copyWith(
            fontSize: ResponsiveHelper.getResponsiveFontSize(
              context,
              mobile: 20,
              tablet: 22,
              desktop: 24,
            ),
          ),
        ),
        backgroundColor: AppConstants.backgroundColor,
        elevation: 0,
        iconTheme: IconThemeData(color: AppConstants.textColor),
        leading: IconButton(
          icon: Icon(Icons.arrow_back, color: AppConstants.textColor),
          onPressed: () {
            if (Navigator.canPop(context)) {
              Navigator.pop(context);
            } else {
              // If there's no previous route, navigate to home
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
            Text(
              'How can we help you?',
              style: AppTextStyles.heading1.copyWith(
                fontSize: ResponsiveHelper.getResponsiveFontSize(
                  context,
                  mobile: 22,
                  tablet: 24,
                  desktop: 26,
                ),
              ),
            ),
            SizedBox(height: AppDimensions.spacingMedium),
            Text(
              'Browse help topics or contact our support team',
              style: AppTextStyles.bodyTextGrey,
            ),
            SizedBox(height: AppDimensions.spacingLarge),
            _buildHelpSection(
              context,
              'FAQs',
              'Find answers to common questions',
              Icons.question_answer_outlined,
              onTap: () {
                // Use NavigationService instead of Navigator.pushNamed
                NavigationService().navigateToFAQ();
              },
            ),
            _buildHelpSection(
              context,
              'Contact Support',
              'Get in touch with our support team',
              Icons.support_agent_outlined,
              onTap: () {
                _launchEmail('support@vagapp.com');
              },
            ),
            // _buildHelpSection(
            //   context,
            //   'Live Chat',
            //   'Chat with a support agent',
            //   Icons.chat_outlined,
            //   onTap: () {
            //     // Implement live chat functionality
            //     ScaffoldMessenger.of(context).showSnackBar(
            //       const SnackBar(content: Text('Live chat coming soon!')),
            //     );
            //   },
            // ),
            _buildHelpSection(
              context,
              'Call Us',
              '+1 (555) 123-4567',
              Icons.phone_outlined,
              onTap: () {
                _makePhoneCall('+15551234567');
              },
            ),
            SizedBox(height: AppDimensions.spacingLarge),
            Text(
              'Helpful Articles',
              style: AppTextStyles.subheading.copyWith(
                color: AppConstants.primaryColor,
              ),
            ),
            SizedBox(height: AppDimensions.spacingSmall),
            _buildArticleItem(
              context,
              'How to track your order',
              'Learn how to track your order status and delivery updates.',
            ),
            _buildArticleItem(
              context,
              'Return & Refund Policy',
              'Understand our return and refund process.',
            ),
            _buildArticleItem(
              context,
              'Payment Methods',
              'Information about accepted payment methods.',
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildHelpSection(
    BuildContext context,
    String title,
    String subtitle,
    IconData icon, {
    required VoidCallback onTap,
  }) {
    return Card(
      margin: EdgeInsets.only(bottom: AppDimensions.spacingMedium),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppConstants.getPlatformBorderRadius(context)),
      ),
      child: ListTile(
        onTap: onTap,
        leading: Container(
          padding: EdgeInsets.all(AppDimensions.spacingSmall),
          decoration: BoxDecoration(
            color: AppConstants.primaryColor.withOpacity(0.1),
            shape: BoxShape.circle,
          ),
          child: Icon(icon, color: AppConstants.primaryColor),
        ),
        title: Text(
          title,
          style: AppTextStyles.bodyTextBold,
        ),
        subtitle: Text(
          subtitle,
          style: AppTextStyles.bodyTextGrey,
        ),
        trailing: Icon(
          Icons.arrow_forward_ios,
          size: 16,
          color: AppConstants.lightTextColor,
        ),
      ),
    );
  }

  Widget _buildArticleItem(BuildContext context, String title, String subtitle) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: AppDimensions.spacingXSmall),
      child: ListTile(
        onTap: () {
          // Navigate to article detail
        },
        contentPadding: EdgeInsets.zero,
        title: Text(
          title,
          style: AppTextStyles.bodyTextBold,
        ),
        subtitle: Text(
          subtitle,
          style: AppTextStyles.bodyTextGrey,
        ),
        trailing: Icon(
          Icons.arrow_forward_ios,
          size: 16,
          color: AppConstants.lightTextColor,
        ),
      ),
    );
  }

  Future<void> _launchEmail(String email) async {
    final Uri emailLaunchUri = Uri(
      scheme: 'mailto',
      path: email,
    );
    if (await canLaunchUrl(emailLaunchUri)) {
      await launchUrl(emailLaunchUri);
    }
  }

  Future<void> _makePhoneCall(String phoneNumber) async {
    final Uri launchUri = Uri(
      scheme: 'tel',
      path: phoneNumber,
    );
    if (await canLaunchUrl(launchUri)) {
      await launchUrl(launchUri);
    }
  }
}
