import 'package:flutter/material.dart';
import 'package:vag2_app/core/constants.dart';
import 'package:vag2_app/services/navigation_service.dart';

class CustomBottomNavBar extends StatelessWidget {
  final int currentIndex;
  final Function(int) onTap;

  const CustomBottomNavBar({
    super.key,
    required this.currentIndex,
    required this.onTap,
  });

  void _navigateToScreen(BuildContext context, int index) {
    if (currentIndex == index) return;
    
    final navigationService = NavigationService();

    
  switch (index) {
    case 0:
      navigationService.navigateToHome();
      break;
    case 1:
      navigationService.navigateToMenu();
      break;
    case 2:
      navigationService.navigateToCart();
      break;
    case 3:
      navigationService.navigateToSavedItems();
      break;
    case 4:
      navigationService.navigateToProfile();
      break;
    default:
      return;
  }
  onTap(index);
}

  @override
  Widget build(BuildContext context) {
    return Stack(
      clipBehavior: Clip.none,
      alignment: Alignment.topCenter,
      children: [
        Container(
          height: 70,
          decoration: BoxDecoration(
            color: AppConstants.getCardColor(context),
            borderRadius: const BorderRadius.only(
              topLeft: Radius.circular(20),
              topRight: Radius.circular(20),
            ),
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
                'Home',
                currentIndex == 0,
                () => _navigateToScreen(context, 0),
              ),
              _buildNavItem(
                context,
                Icons.menu,
                'Menu',
                currentIndex == 1,
                () => _navigateToScreen(context, 1),
              ),
              // Empty space for the floating button
              const SizedBox(width: 60),
              _buildNavItem(
                context,
                Icons.bookmark_border,
                'Save',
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
        ),
        Positioned(
          top: -30, // Move it up more for better visual impact
          child: GestureDetector(
            onTap: () => _navigateToScreen(context, 2),
            child: TweenAnimationBuilder(
              duration: const Duration(milliseconds: 200),
              tween: Tween<double>(begin: 1, end: currentIndex == 2 ? 1.15 : 1),
              builder: (context, double scale, child) {
                return Transform.scale(
                  scale: scale,
                  child: Container(
                    padding: const EdgeInsets.all(18), // Increased from 15 to 18
                    decoration: BoxDecoration(
                      color: currentIndex == 2 
                        ? AppConstants.primaryColor 
                        : AppConstants.primaryColor.withOpacity(0.9),
                      shape: BoxShape.circle,
                      boxShadow: [
                        BoxShadow(
                          color: AppConstants.primaryColor.withOpacity(0.3),
                          spreadRadius: currentIndex == 2 ? 6 : 3, // Increased shadow
                          blurRadius: currentIndex == 2 ? 20 : 15, // Increased blur
                          offset: const Offset(0, 3),
                        ),
                      ],
                    ),
                    child: const Icon(
                      Icons.shopping_cart_outlined,
                      color: Colors.white,
                      size: 28, // Increased from 24 to 28
                    ),
                  ),
                );
              },
            ),
          ),
        ),
      ],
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
            color: isSelected ? AppConstants.primaryColor : AppConstants.getIconColor(context),
          ),
          const SizedBox(height: 4),
          Text(
            label,
            style: TextStyle(
              fontSize: 12,
              color: isSelected ? AppConstants.primaryColor : Colors.grey,
            ),
          ),
        ],
      ),
    );
  }
}
