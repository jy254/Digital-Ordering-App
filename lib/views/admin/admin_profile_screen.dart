import 'package:flutter/material.dart';
import 'package:vag2_app/core/constants.dart';
import 'package:vag2_app/core/text_styles.dart';
import 'package:vag2_app/widgets/platform_aware_widget.dart';
import 'package:vag2_app/widgets/admin_bottom_nav_bar.dart';
import 'package:vag2_app/services/navigation_service.dart';
import 'package:vag2_app/core/dimensions.dart';
import 'package:vag2_app/core/responsive_helper.dart';
import 'package:vag2_app/views/admin/view_users_screen.dart';
import 'package:vag2_app/views/admin/system_settings_screen.dart';
import 'package:vag2_app/views/terms/terms_screen.dart';
import 'package:vag2_app/views/privacy/privacy_screen.dart';



class AdminProfileScreen extends StatefulWidget {
  const AdminProfileScreen({super.key});

  @override
  State<AdminProfileScreen> createState() => _AdminProfileScreenState();
}

class _AdminProfileScreenState extends State<AdminProfileScreen>
    with TickerProviderStateMixin {
  int _currentIndex = 4;
  final bool _isAdmin = true;
  late AnimationController _animationController;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      duration: const Duration(milliseconds: 300),
      vsync: this,
    );
    _animationController.forward();
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  void _navigateToEditProfile() {
    NavigationService().navigateToEditProfile();
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppConstants.backgroundColor,
      appBar: PlatformAppBar(
        title: 'Admin Profile',
        backgroundColor: AppConstants.backgroundColor,
        foregroundColor: AppConstants.textColor,
        automaticallyImplyLeading: false,
      ),
      body: LayoutBuilder(
        builder: (context, constraints) {
          final isVerySmall = constraints.maxWidth < 320;
          final isSmall = constraints.maxWidth < 600;
          
          return SingleChildScrollView(
            physics: const BouncingScrollPhysics(),
            child: Padding(
              padding: EdgeInsets.all(
                isVerySmall ? AppDimensions.spacingMedium : AppDimensions.spacingSmall
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Profile header
                  _buildProfileHeader(),
                  
                  const SizedBox(height: 32),
                  
                  // Personal Information Section
                  _buildSection('Personal Information', [
                    _buildMenuItem('Personal Information', Icons.person_outline, _navigateToPersonalInfo),
                    _buildMenuItem('Security Settings', Icons.security_outlined, _navigateToSecuritySettings),
                    _buildMenuItem('Notification Preferences', Icons.notifications_outlined, _navigateToNotificationPreferences),
                  ]),
                  
                  const SizedBox(height: 32),
                  
                  // Admin Settings
                  if (_isAdmin) ...[
                    _buildSection('Admin Settings', [
                      _buildMenuItem('User Management', Icons.group_outlined, _navigateToUserManagement),
                      _buildMenuItem('System Configuration', Icons.settings_outlined, _navigateToSystemConfiguration),
                    ]),
                    
                    const SizedBox(height: 32),
                  ],
                  
                  // System Settings
                  _buildSection('System', [
                    _buildMenuItem('Terms of Service', Icons.description_outlined, _navigateToTermsOfService),
                    _buildMenuItem('Privacy Policy', Icons.policy_outlined, _navigateToPrivacyPolicy),
                    _buildMenuItem('Help & Support', Icons.help_outline, _navigateToHelpSupport),
                  ]),
                  
                  const SizedBox(height: 32),
                  
                  // Logout Button
                  _buildLogoutButton(),
                  
                  const SizedBox(height: 32),
                  
                  // Footer with App Version
                  _buildFooter(),
                  
                  const SizedBox(height: 50), // Bottom padding
                ],
              ),
            ),
          );
        },
      ),
      bottomNavigationBar: AdminBottomNavBar(
        currentIndex: _currentIndex,
        onTap: (index) => setState(() => _currentIndex = index),
      ),
    );
  }

  Widget _buildProfileHeader() {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(
        ResponsiveHelper.getResponsiveSpacing(context) * 1.5,
      ),
      child: Column(
        children: [
          // Circular Avatar with gradient and shadow (like user profile)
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
              color: Colors.white,
            ),
          ),
          SizedBox(height: ResponsiveHelper.getResponsiveSpacing(context)),
          
          // Admin Name with responsive font (like user profile)
          Text(
            'Admin',
            style: AppTextStyles.heading2.copyWith(
              fontSize: ResponsiveHelper.getResponsiveFontSize(
                context,
                mobile: 24,
                tablet: 28,
                desktop: 32,
              ),
              fontWeight: FontWeight.bold,
            ),
          ),
          SizedBox(height: ResponsiveHelper.getResponsiveSpacing(context) * 0.5),
          
          // Admin Email
          Text(
            'admin@vag2app.com',
            style: AppTextStyles.bodyText.copyWith(
              color: AppConstants.lightTextColor,
              fontSize: ResponsiveHelper.getResponsiveFontSize(
                context,
                mobile: 16,
                tablet: 18,
                desktop: 20,
              ),
            ),
          ),
          // SizedBox(height: ResponsiveHelper.getResponsiveSpacing(context)),
          
          // Edit Profile Button
          //  Container(
          //     decoration: BoxDecoration(
          //       color: AppConstants.primaryColor.withOpacity(0.1),
          //       borderRadius: BorderRadius.circular(15),
          //       border: Border.all(
          //         color: AppConstants.primaryColor.withOpacity(0.3),
          //         width: 1,
          //       ),
          //     ),
          //     child: TextButton(
          //       onPressed: _navigateToEditProfile,
          //       style: TextButton.styleFrom(
          //         padding: EdgeInsets.symmetric(
          //           horizontal: ResponsiveHelper.getResponsiveSpacing(context) * 1.5,
          //           vertical: ResponsiveHelper.getResponsiveSpacing(context) * 0.5,
          //         ),
          //       ),
          //     child: Text(
          //       'Edit Profile',
          //       style: AppTextStyles.labelText.copyWith(
          //         color: AppConstants.primaryColor,
          //         fontWeight: FontWeight.w600,
          //         fontSize: ResponsiveHelper.getResponsiveFontSize(
          //           context,
          //           mobile: 16,
          //           tablet: 18,
          //           desktop: 20,
          //         ),
          //       ),
          //     ),
          //   ),
          // ),
        ],
      ),
    );
  }

  Widget _buildSection(String title, List<Widget> items) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: AppDimensions.spacingSmall),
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
                color: AppConstants.lightTextColor,
                fontSize: 12,
                fontWeight: FontWeight.w600,
                letterSpacing: 0.5,
              ),
            ),
          ),
          Container(
            decoration: BoxDecoration(
              color: AppConstants.backgroundColor,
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
                        color: AppConstants.lightTextColor.withOpacity(0.2),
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

  Widget _buildMenuItem(String title, IconData icon, VoidCallback onTap, {String? trailing}) {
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
        ),
      ),
      // subtitle: trailing != null ? Text(
      //   trailing,
      //   style: AppTextStyles.bodyText.copyWith(
      //     color: AppConstants.lightTextColor,
      //     fontSize: 12,
      //   ),
      // ) : null,
      trailing: Icon(
        Icons.arrow_forward_ios,
        color: AppConstants.lightTextColor.withOpacity(0.5),
        size: 16,
      ),
      onTap: onTap,
    );
  }

  Widget _buildLogoutButton() {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: AppDimensions.spacingSmall),
      child: Container(
        decoration: BoxDecoration(
          color: AppConstants.backgroundColor,
          borderRadius: BorderRadius.circular(12),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.05),
              blurRadius: 10,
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
          trailing: Icon(
            Icons.arrow_forward_ios,
            color: AppConstants.errorColor.withOpacity(0.5),
            size: 16,
          ),
          onTap: _showLogoutDialog,
        ),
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
              color: AppConstants.lightTextColor,
              fontSize: 14,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            '© 2024 VAG App. All rights reserved.',
            style: AppTextStyles.bodyText.copyWith(
              color: AppConstants.lightTextColor.withOpacity(0.7),
              fontSize: 12,
            ),
          ),
        ],
      ),
    );
  }

  // Navigation Methods
  void _navigateToPersonalInfo() {
    NavigationService().navigateToAdminPersonalInfo();
  }

  void _navigateToSecuritySettings() {
    NavigationService().navigateToAdminSecuritySettings();
  }

  void _navigateToNotificationPreferences() {
    NavigationService().navigateToAdminNotificationPreferences();
  }

  // Remove privacy settings navigation method
  // void _navigateToPrivacySettings() {
  //   NavigationService().navigateToAdminPrivacySettings();
  // }

  void _navigateToHelpSupport() {
    NavigationService().navigateToAdminHelpSupport();
  }

  // Update the Terms and Privacy navigation to pass admin editing flag
  void _navigateToTermsOfService() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => const TermsScreen(isAdminEditing: true),
      ),
    );
  }

  void _navigateToPrivacyPolicy() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => const PrivacyScreen(isAdminEditing: true),
      ),
    );
  }

  void _navigateToUserManagement() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => const ViewUsersScreen(),
      ),
    );
  }

  void _navigateToSystemConfiguration() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => const SystemSettingsScreen(),
      ),
    );
  }

  // void _navigateToTermsOfService() {
  //   Navigator.push(
  //     context,
  //     MaterialPageRoute(
  //       builder: (context) => const TermsScreen(),
  //     ),
  //   );
  // }

  // void _navigateToPrivacyPolicy() {
  //   Navigator.push(
  //     context,
  //     MaterialPageRoute(
  //       builder: (context) => const PrivacyScreen(),
  //     ),
  //   );
  // }

  
  void _showLogoutDialog() {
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
              onPressed: () => Navigator.of(context).pop(),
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
                shadowColor: Colors.black.withOpacity(0.1),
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
                  Navigator.of(context).pop(); // Close dialog
                  NavigationService().logout(); // Perform logout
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
                    fontSize: 18,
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