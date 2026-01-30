import 'package:flutter/material.dart';
import 'package:vag2_app/core/constants.dart';
import 'package:vag2_app/core/dimensions.dart';
import 'package:vag2_app/core/text_styles.dart';
import 'package:vag2_app/core/responsive_helper.dart';
import 'package:vag2_app/widgets/custom_bottom_nav_bar.dart';
import 'package:vag2_app/widgets/platform_aware_widget.dart';
import 'package:vag2_app/services/navigation_service.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  int _currentIndex = 4; // Profile tab index

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppConstants.getSurfaceColor(context),
      appBar: PlatformAppBar(
        title: 'Profile',
        backgroundColor: AppConstants.getBackgroundColor(context),
        automaticallyImplyLeading: false,
      ),
      body: LayoutBuilder(
        builder: (context, constraints) {
          final isDesktop = ResponsiveHelper.isDesktop(context);
          final maxWidth = isDesktop ? 600.0 : constraints.maxWidth;
          
          return Center(
            child: ConstrainedBox(
              constraints: BoxConstraints(maxWidth: maxWidth),
              child: SingleChildScrollView(
                child: Column(
                  children: [
                    // Profile Header with responsive design
                    _buildProfileHeader(),
                    SizedBox(height: ResponsiveHelper.getResponsiveSpacing(context)),
                    
                    // Profile Options with responsive padding
                    Padding(
                      padding: EdgeInsets.symmetric(
                        horizontal: AppDimensions.spacingXSmall,
                      ),
                      child: Column(
                        children: [
                          _buildAccountSection(),
                          SizedBox(height: ResponsiveHelper.getResponsiveSpacing(context)),
                          
                          _buildPreferencesSection(),
                          SizedBox(height: ResponsiveHelper.getResponsiveSpacing(context)),
                          
                          _buildLogoutSection(),
                          SizedBox(height: ResponsiveHelper.getResponsiveSpacing(context)),
                                            _buildFooter(),
                          SizedBox(height: ResponsiveHelper.getResponsiveSpacing(context) * 2),

                        ],
                        
                      ),
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
      bottomNavigationBar: CustomBottomNavBar(
        currentIndex: _currentIndex,
        onTap: (index) => setState(() => _currentIndex = index),
      ),
    );
  }
Widget _buildFooter() {
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: AppDimensions.spacingSmall,
        // vertical: AppDimensions.spacingXSmall,
      ),
      child: Column(
        children: [
          Divider(
            color: AppConstants.lightTextColor.withOpacity(0.3),
            thickness: 0.5,
          ),
          const SizedBox(height: AppDimensions.spacingSmall),
          Text(
            'VAG App v1.0.0',
            style: AppTextStyles.bodyText.copyWith(
              color: AppConstants.getTextSecondaryColor(context),
              fontSize: 14,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            '© 2024 VAG App. All rights reserved.',
            style: AppTextStyles.bodyText.copyWith(
              color: AppConstants.getTextSecondaryColor(context).withOpacity(0.7),
              fontSize: 12,
            ),
          ),
        ],
      ),
    );
  }
  
  Widget _buildProfileHeader() {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            AppConstants.getBackgroundColor(context),
            AppConstants.getAccentColor(context).withOpacity(0.3),
          ],
        ),
      ),
      child: Padding(
        padding: EdgeInsets.fromLTRB(
          ResponsiveHelper.getResponsivePadding(context),
          ResponsiveHelper.getResponsivePadding(context),
          ResponsiveHelper.getResponsivePadding(context),
          ResponsiveHelper.getResponsiveSpacing(context) * 1.5,
        ),
        child: Column(
          children: [
            // Profile Avatar with responsive size
            Container(
              width: ResponsiveHelper.isMobile(context) ? 100 : 120,
              height: ResponsiveHelper.isMobile(context) ? 100 : 120,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: LinearGradient(
                  colors: [
                    AppConstants.primaryColor,
                    AppConstants.primaryColor.withOpacity(0.8),
                  ],
                ),
                boxShadow: [
                  BoxShadow(
                    color: AppConstants.primaryColor.withOpacity(0.3),
                    blurRadius: 20,
                    offset: const Offset(0, 8),
                  ),
                ],
              ),
              child: Icon(
                Icons.person,
                size: ResponsiveHelper.getResponsiveIconSize(context),
                color: AppConstants.getCardColor(context),
              ),
            ),
            SizedBox(height: ResponsiveHelper.getResponsiveSpacing(context)),
            
            // User Name with increased responsive font
            Text(
              'User',
              style: AppTextStyles.heading2.copyWith(
                fontWeight: FontWeight.w600,
                color: AppConstants.getTextColor(context),
                fontSize: ResponsiveHelper.getResponsiveFontSize(
                  context,
                  mobile: 22,
                  tablet: 24,
                  desktop: 26,
                ),
              ),
              textAlign: TextAlign.center,
            ),
            SizedBox(height: ResponsiveHelper.getResponsiveSpacing(context) * 0.25),
            
            // User Email with increased responsive font
            Text(
              'testuser@example.com',
              style: AppTextStyles.bodyText.copyWith(
                color: AppConstants.getSecondaryTextColor(context),
                fontSize: ResponsiveHelper.getResponsiveFontSize(
                  context,
                  mobile: 16,
                  tablet: 18,
                  desktop: 20,
                ),
              ),
              textAlign: TextAlign.center,
              overflow: TextOverflow.ellipsis,
            ),
            SizedBox(height: ResponsiveHelper.getResponsiveSpacing(context)),
            
            // Edit Profile Button with responsive design
            Container(
              decoration: BoxDecoration(
                color: AppConstants.primaryColor.withOpacity(0.1),
                borderRadius: BorderRadius.circular(15),
                border: Border.all(
                  color: AppConstants.primaryColor.withOpacity(0.3),
                  width: 1,
                ),
              ),
              child: TextButton(
                onPressed: _navigateToEditProfile,
                style: TextButton.styleFrom(
                  padding: EdgeInsets.symmetric(
                    horizontal: ResponsiveHelper.getResponsiveSpacing(context) * 1.5,
                    vertical: ResponsiveHelper.getResponsiveSpacing(context) * 0.5,
                  ),
                ),
                child: Text(
                  'Edit Profile',
                  style: AppTextStyles.labelText.copyWith(
                    color: AppConstants.primaryColor,
                    fontWeight: FontWeight.w600,
                    fontSize: ResponsiveHelper.getResponsiveFontSize(
                      context,
                      mobile: 16,
                      tablet: 18,
                      desktop: 20,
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

  Widget _buildAccountSection() {
    return _buildSection(
      title: 'Account',
      items: [
        _buildMenuItem(
          icon: Icons.location_on_outlined,
          title: 'Addresses',
          subtitle: 'Manage delivery addresses',
          onTap: _navigateToAddresses,
        ),
        _buildMenuItem(
          icon: Icons.payment_outlined,
          title: 'Payment Methods',
          subtitle: 'Cards and payment options',
          onTap: _navigateToPaymentMethods,
        ),
        _buildMenuItem(
          icon: Icons.history_outlined,
          title: 'Order History',
          subtitle: 'View your past orders',
          onTap: _navigateToOrderHistory,
        ),
        _buildMenuItem(
          icon: Icons.security_outlined,
          title: 'Security Settings',
          subtitle: 'Secure your account',
          onTap: _navigateToSecuritySettings,
        ),
      ],
    );
  }

  Widget _buildPreferencesSection() {
    return _buildSection(
      title: 'Preferences',
      items: [
        _buildMenuItem(
          icon: Icons.notifications_outlined,
          title: 'Notifications',
          subtitle: 'Push notifications and alerts',
          onTap: _navigateToNotifications,
        ),
        // _buildMenuItem(
        //   icon: Icons.language_outlined,
        //   title: 'Language',
        //   subtitle: 'English',
        //   onTap: _navigateToLanguage,
        // ),
        _buildMenuItem(
          icon: Icons.dark_mode_outlined,
          title: 'Appearance',
          subtitle: 'Theme and display settings',
          onTap: _navigateToAppearance,
        ),
      ],
    );
  }

  // Widget _buildSupportSection() {
  //   return _buildSection(
  //     title: 'Support',
  //     items: [
  //       _buildMenuItem(
  //         icon: Icons.chat_bubble_outline,
  //         title: 'Contact Us',
  //         subtitle: 'Get in touch with support',
  //         onTap: _navigateToContactUs,
  //       ),
  //     ],
  //   );
  // }

  Widget _buildLogoutSection() {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: AppDimensions.spacingMedium),
      child: Container(
        decoration: BoxDecoration(
          color: AppConstants.getBackgroundColor(context),
          borderRadius: BorderRadius.circular(12),
          boxShadow: [
            BoxShadow(
              color: AppConstants.getDividerColor(context),
              // blurRadius: 8,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: ListTile(
          contentPadding: EdgeInsets.symmetric(
            horizontal: AppDimensions.spacingMedium,
            vertical: AppDimensions.spacingXSmall,
          ),
          leading: Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: AppConstants.errorColor.withOpacity(0.1),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Icon(
              Icons.logout_outlined,
              color: AppConstants.errorColor,
              size: 20,
            ),
          ),
          title: Text(
            'Sign Out',
            style: AppTextStyles.labelText.copyWith(
              color: AppConstants.errorColor,
              fontWeight: FontWeight.w600,
            ),
          ),
          // subtitle: Text(
          //   'Sign out of your account',
          //   style: AppTextStyles.bodyText.copyWith(
          //     color: AppConstants.lightTextColor,
          //     fontSize: 12,
          //   ),
          // ),
          trailing: Icon(
            Icons.arrow_forward_ios,
            color: AppConstants.errorColor.withOpacity(0.5),
            size: 16,
          ),
          onTap: _handleLogout,
        ),
      ),
    );
  }

  Widget _buildSection({required String title, required List<Widget> items}) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: AppDimensions.spacingMedium),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: EdgeInsets.only(
              left: AppDimensions.spacingSmall,
              bottom: AppDimensions.spacingXSmall,
            ),
            child: Text(
              title.toUpperCase(),
              style: AppTextStyles.labelText.copyWith(
                color: AppConstants.getSecondaryTextColor(context),
                fontSize: 12,
                fontWeight: FontWeight.w600,
                letterSpacing: 0.5,
              ),
            ),
          ),
          Container(
            decoration: BoxDecoration(
              color: AppConstants.getBackgroundColor(context),
              borderRadius: BorderRadius.circular(12),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.05),
                  blurRadius: 10,
                  offset: const Offset(0, 2),
                ),
              ],
            ),
            child: Column(
              children: items.asMap().entries.map((entry) {
                final index = entry.key;
                final item = entry.value;
                return Column(
                  children: [
                    item,
                    if (index < items.length - 1)
                      Divider(
                        height: 1,
                        thickness: 0.5,
                        color: AppConstants.getSecondaryTextColor(context).withOpacity(0.2),
                        indent: 60,
                      ),
                  ],
                );
              }).toList(),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMenuItem({
    required IconData icon,
    required String title,
    required String subtitle,
    required VoidCallback onTap,
  }) {
    return ListTile(
      contentPadding: EdgeInsets.symmetric(
        horizontal: AppDimensions.spacingMedium,
        vertical: AppDimensions.spacingXSmall,
      ),
      leading: Container(
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: AppConstants.primaryColor.withOpacity(0.1),
          borderRadius: BorderRadius.circular(8),
        ),
        child: Icon(
          icon,
          color: AppConstants.primaryColor,
          size: 20,
        ),
      ),
      title: Text(
        title,
        style: AppTextStyles.labelText.copyWith(
          fontWeight: FontWeight.w600,
                              color : AppConstants.getTextColor(context)
,
        ),
      ),
      subtitle: Text(
        subtitle,
        style: AppTextStyles.bodyText.copyWith(
          color: AppConstants.getSecondaryTextColor(context),
          fontSize: 12,
        ),
      ),
      trailing: Icon(
        Icons.arrow_forward_ios,
        color: AppConstants.getSecondaryTextColor(context).withOpacity(0.5),
        size: 16,
      ),
      onTap: onTap,
    );
  }

  // Navigation Functions - Each section now has proper functionality
  void _navigateToEditProfile() {
    NavigationService().navigateToEditProfile();
  }

  void _navigateToAddresses() {
    NavigationService().navigateToAddresses();
  }

  void _navigateToPaymentMethods() {
    NavigationService().navigateToPaymentMethods();
  }

  void _navigateToOrderHistory() {
    NavigationService().navigateToOrderHistory();
  }

  void _navigateToNotifications() {
    NavigationService().navigateToNotifications();
  }

  // void _navigateToLanguage() {
  //   NavigationService().navigateToLanguage();
  // }
  void _navigateToSecuritySettings() {
    NavigationService().navigateToSecuritySettings();
  }

  void _navigateToAppearance() {
    NavigationService().navigateToAppearance();
  }

  // void _navigateToContactUs() {
  //   NavigationService().navigateToContact();
  // }

  void _handleLogout() {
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
          backgroundColor: AppConstants.getBackgroundColor(context),
          title: Row(
            children: [
              Text(
                'Sign out',
                style: AppTextStyles.heading2.copyWith(
                  color: AppConstants.getTextColor(context),
                  fontSize: 20,
                ),
              ),
            ],
          ),
          content: Text(
            'Are you sure you want to sign out?',
            style: AppTextStyles.bodyText.copyWith(
              color: AppConstants.getTextSecondaryColor(context),
              fontSize: 16,
            ),
          ),
          actions: [
            ElevatedButton(
              onPressed: () => Navigator.of(context).pop(),
              style: ElevatedButton.styleFrom(
                backgroundColor: AppConstants.getBackgroundColor(context),
                foregroundColor: AppConstants.getTextSecondaryColor(context),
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
                  color: AppConstants.getTextSecondaryColor(context),
                  fontSize: 16,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
            Container(
              margin: const EdgeInsets.only(left: 8),
              child: ElevatedButton(
                onPressed: () {
                  Navigator.of(context).pop(); // Close dialog
                  NavigationService().logout(); // Perform logout
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppConstants.errorColor,
                  foregroundColor: AppConstants.getCardColor(context),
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
                    color: AppConstants.getCardColor(context),
                    fontSize: 18, // Increased from 16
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
}