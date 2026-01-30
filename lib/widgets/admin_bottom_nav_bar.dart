import 'package:flutter/material.dart';
import 'package:vag2_app/core/constants.dart';
import 'package:vag2_app/core/text_styles.dart';
import 'package:vag2_app/core/dimensions.dart';
import 'package:vag2_app/services/navigation_service.dart';

class AdminBottomNavBar extends StatelessWidget {
  final int currentIndex;
  final Function(int) onTap;

  const AdminBottomNavBar({
    super.key,
    required this.currentIndex,
    required this.onTap,
  });

  void _navigateToScreen(BuildContext context, int index) {
    if (currentIndex == index) return;
    
    final navigationService = NavigationService();

    switch (index) {
      case 0:
        navigationService.navigateToAdminDashboard();
        break;
      case 1:
        navigationService.navigateToAdminOrders();
        break;
      case 2:
        navigationService.navigateToAdminDeliveries();
        break;
      case 3:
        navigationService.navigateToAdminManage();
        break;
      case 4:
        navigationService.navigateToAdminProfile();
        break;
      default:
        return;
    }
    onTap(index);
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      height: AppDimensions.buttonHeight + 10, // Use core dimensions
      decoration: BoxDecoration(
        color: AppConstants.getCardColor(context),
        borderRadius: BorderRadius.circular(AppConstants.getPlatformBorderRadius(context)), // Use core constants
        boxShadow: [
          BoxShadow(
            color: AppConstants.getDividerColor(context),
            spreadRadius: 1,
            blurRadius: 10,
            offset: const Offset(0, -3),
          ),
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          _buildNavItem(
            context,
            Icons.home_outlined,
            'Dashboard',
            currentIndex == 0,
            () => _navigateToScreen(context, 0),
          ),
          _buildNavItem(
            context,
            Icons.receipt_long_outlined,
            'Orders',
            currentIndex == 1,
            () => _navigateToScreen(context, 1),
          ),
          _buildNavItem(
            context,
            Icons.local_shipping_outlined,
            'Deliveries',
            currentIndex == 2,
            () => _navigateToScreen(context, 2),
          ),
          _buildNavItem(
            context,
            Icons.inventory_2_outlined,
            'Manage',
            currentIndex == 3,
            () => _navigateToScreen(context, 3),
          ),
          _buildNavItem(
            context,
            Icons.person_outline,
            'Profile',
            currentIndex == 4,
            () => _navigateToScreen(context, 4),
          ),
        ],
      ),
    );
  }

  Widget _buildNavItem(
    BuildContext context,
    IconData icon,
    String label,
    bool isSelected,
    VoidCallback onTap,
  ) {
    return InkWell(
      onTap: onTap,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            icon,
            color: isSelected ? AppConstants.primaryColor : AppConstants.lightTextColor,
            size: 24,
          ),
          SizedBox(height: AppDimensions.spacingXSmall), // Use core dimensions
          Text(
            label,
            style: AppTextStyles.bodyText.copyWith( // Use core text styles
              fontSize: 10,
              color: isSelected ? AppConstants.primaryColor : AppConstants.lightTextColor,
              fontWeight: isSelected ? FontWeight.w600 : FontWeight.normal,
            ),
          ),
        ],
      ),
    );
  }
}