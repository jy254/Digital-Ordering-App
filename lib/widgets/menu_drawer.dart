import 'package:flutter/material.dart';
import 'package:vag2_app/core/constants.dart';
import 'package:vag2_app/core/dimensions.dart';
import 'package:vag2_app/core/responsive_helper.dart';
import 'package:vag2_app/core/text_styles.dart';
import 'package:vag2_app/services/navigation_service.dart';

class MenuDrawer extends StatelessWidget {
  const MenuDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      backgroundColor: AppConstants.getBackgroundColor(context),
      child: SafeArea(
        child: Column(
          children: [
            _buildHeader(context),
            _buildUserProfile(context),
            Expanded(
              child: _buildMenuItems(context),
            ),
            // Replace _buildLogoutItem with regular _buildDrawerItem
            Container(
              padding: EdgeInsets.symmetric(horizontal: AppDimensions.spacingSmall),
              child: _buildDrawerItem(
                context,
                'Sign Out',
                Icons.logout_outlined,
                onTap: () {
                  final navigationService = NavigationService();
                  _showLogoutConfirmation(context, navigationService);
                },
              ),
            ),
            const SizedBox(height: AppDimensions.spacingMedium),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(AppDimensions.spacingXSmall),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            AppConstants.getBackgroundColor(context),
            AppConstants.getBackgroundColor(context).withOpacity(0.8),
          ],
        ),
        // boxShadow: [
        //   BoxShadow(
        //     color: AppConstants.primaryColor.withOpacity(0.3),
        //     blurRadius: 8,
        //     offset: const Offset(0, 2),
        //   ),
        // ],
      ),
      child: Row(
        children: [
          IconButton(
            icon: Icon(
              Icons.arrow_back_ios,
              color: AppConstants.primaryColor,
              size: ResponsiveHelper.getResponsiveFontSize(
                context,
                mobile: 20,
                tablet: 22,
                desktop: 24,
              ),
            ),
            onPressed: () => Navigator.pop(context),
          ),
          Expanded(
            child: Center(
              child: Text(
                'Menu',
                style: AppTextStyles.heading2.copyWith(
                  fontSize: ResponsiveHelper.getResponsiveFontSize(
                    context,
                    mobile: 22,
                    tablet: 24,
                    desktop: 26,
                  ),
                  color: AppConstants.getTextPrimaryColor(context),
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ),
          const SizedBox(width: 48), // Balance for the back button
        ],
      ),
    );
  }

  Widget _buildUserProfile(BuildContext context) {
    return Container(
      margin: EdgeInsets.all(AppDimensions.spacingMedium),
      padding: EdgeInsets.all(AppDimensions.spacingSmall),
      decoration: BoxDecoration(
        color: AppConstants.getCardColor(context),
        borderRadius: BorderRadius.circular(
          AppConstants.getPlatformBorderRadius(context) + 4,
        ),
        border: Border.all(
          color: AppConstants.primaryColor.withOpacity(0.2),
          width: 0.3,
        ),
      ),
      child: Row(
        children: [
          Container(
            width: 50,
            height: 50,
            decoration: BoxDecoration(
              color: AppConstants.primaryColor,
              shape: BoxShape.circle,
              boxShadow: [
                BoxShadow(
                  color: AppConstants.primaryColor.withOpacity(0.3),
                  // blurRadius: 8,
                  // offset: const Offset(0, 2),
                ),
              ],
            ),
            child:  Icon(
              Icons.person,
              color: AppConstants.getCardColor(context),
              size: 28,
            ),
          ),
          SizedBox(width: AppDimensions.spacingMedium),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Welcome!',
                  style: AppTextStyles.subheading.copyWith(
                    color: AppConstants.getTextColor(context),
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 1),
                Text(
                  'Explore our features',
                  style: AppTextStyles.labelText.copyWith(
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

  Widget _buildMenuItems(BuildContext context) {
    final navigationService = NavigationService();
    
    return SingleChildScrollView(
      padding: EdgeInsets.symmetric(horizontal: AppDimensions.spacingSmall),
      child: Column(
        children: [
          _buildDrawerItem(
            context,
            'About Us',
            Icons.info_outline,
            onTap: () {
              Navigator.pop(context); // Close drawer first
              NavigationService().navigateToAbout(); // Then navigate
            },
          ),
          _buildDrawerItem(
            context,
            'FAQs',
            Icons.quiz_outlined,
            onTap: () {
              navigationService.goBack();
              navigationService.navigateToFAQ();
            },
          ),
          _buildDrawerItem(
            context,
            'Terms & Conditions',
            Icons.description_outlined,
            onTap: () {
              navigationService.goBack();
              navigationService.navigateToTerms();
            },
          ),
          // _buildDrawerItem(
          //   context,
          //   'Help Center',
          //   Icons.help_outline,
          //   onTap: () {
          //     navigationService.goBack();
          //     navigationService.navigateToHelp();
          //   },
          // ),
          _buildDrawerItem(
            context,
            'Rate This App',
            Icons.star_outline,
            onTap: () {
              navigationService.goBack();
              navigationService.navigateToRating();
            },
          ),
          _buildDrawerItem(
            context,
            'Privacy Policy',
            Icons.privacy_tip_outlined,
            onTap: () {
              navigationService.goBack();
              navigationService.navigateToPrivacy();
            },
          ),
          _buildDrawerItem(
            context,
            'Contact Us',
            Icons.mail_outline,
            onTap: () {
              navigationService.goBack();
              navigationService.navigateToContact();
            },
          ),
        ],
      ),
    );
  }

  void _showLogoutConfirmation(BuildContext context, NavigationService navigationService) {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (BuildContext context) {
        return AlertDialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(
              AppConstants.getPlatformBorderRadius(context) + 8,
            ),
          ),
          backgroundColor: AppConstants.backgroundColor,
          title: Row(
            children: [
              // Container(
              //   padding: const EdgeInsets.all(8),
              //   decoration: BoxDecoration(
              //     color: AppConstants.errorColor.withOpacity(0.1),
              //     shape: BoxShape.circle,
              //   ),
              //   // child: Icon(
              //   //   Icons.logout_outlined,
              //   //   color: AppConstants.errorColor,
              //   //   size: 24,
              //   // ),
              // ),
              // SizedBox(width: AppDimensions.spacingMedium),
              Text(
                'Sign out',
                style: AppTextStyles.heading2.copyWith(
                  color: AppConstants.textColor,
                  fontSize: 20,
                ),
              ),
            ],
          ),
          content: Text(
            'Are you sure you want to sign out?',
            style: AppTextStyles.bodyText.copyWith(
              color: AppConstants.lightTextColor,
              fontSize: 16,
            ),
          ),
          actions: [
            ElevatedButton(
              onPressed: () => navigationService.goBack(),
              style: ElevatedButton.styleFrom(
                backgroundColor: AppConstants.backgroundColor,
                foregroundColor: AppConstants.lightTextColor,
                padding: EdgeInsets.symmetric(
                  horizontal: AppDimensions.spacingMedium,
                  vertical: AppDimensions.spacingSmall,
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(
                    AppConstants.getPlatformBorderRadius(context),
                  ),
                ),
                elevation: 2,
                shadowColor: AppConstants.getDividerColor(context),
              ),
              child: Text(
                'Cancel',
                style: AppTextStyles.bodyText.copyWith(
                  color: AppConstants.lightTextColor,
                  fontSize: 16,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
            Container(
              margin: const EdgeInsets.only(left: 8),
              child: ElevatedButton(
                onPressed: () {
                  navigationService.logout();
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppConstants.errorColor,
                  foregroundColor: Colors.white,
                  padding: EdgeInsets.symmetric(
                    horizontal: AppDimensions.spacingMedium,
                    vertical: AppDimensions.spacingSmall,
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(
                      AppConstants.getPlatformBorderRadius(context),
                    ),
                  ),
                ),
                child: Text(
                  'Sign Out',
                  style: AppTextStyles.bodyText.copyWith(
                    color: Colors.white,
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ),
          ],
        );
      },
    );
  }

  Widget _buildDrawerItem(
    BuildContext context,
    String title,
    IconData icon, {
    required VoidCallback onTap,
  }) {
    final isLogout = title == 'Sign Out';
    final iconColor = isLogout ? AppConstants.errorColor : AppConstants.primaryColor;
    final textColor = isLogout ? AppConstants.errorColor : AppConstants.textColor;
    
    return Container(
      margin: EdgeInsets.symmetric(
        vertical: AppDimensions.spacingXSmall / 4,
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(
            AppConstants.getPlatformBorderRadius(context) + 4,
          ),
          splashColor: iconColor.withOpacity(0.1),
          onTap: () {
            if (!isLogout) {
              Navigator.pop(context);
            }
            onTap();
          },
          child: Container(
            padding: EdgeInsets.symmetric(
              horizontal: AppDimensions.spacingMedium,
              vertical: AppDimensions.spacingSmall,
            ),
            child: Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: iconColor.withOpacity(0.1),
                    shape: BoxShape.circle,
                  ),
                  child: Icon(
                    icon,
                    color: iconColor,
                    size: ResponsiveHelper.getResponsiveFontSize(
                      context,
                      mobile: 18,
                      tablet: 20,
                      desktop: 22,
                    ),
                  ),
                ),
                SizedBox(width: AppDimensions.spacingMedium),
                Expanded(
                  child: Text(
                    title,
                    style: AppTextStyles.bodyText.copyWith(
                      fontSize: ResponsiveHelper.getResponsiveFontSize(
                        context,
                        mobile: 16,
                        tablet: 17,
                        desktop: 18,
                      ),
                      fontWeight: FontWeight.w500,
                      color: AppConstants.getTextColor(context),
                    ),
                  ),
                ),
                Icon(
                  Icons.arrow_forward_ios,
                  color: AppConstants.lightTextColor,
                  size: ResponsiveHelper.getResponsiveFontSize(
                    context,
                    mobile: 14,
                    tablet: 16,
                    desktop: 18,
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
