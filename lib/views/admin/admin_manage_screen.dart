import 'package:flutter/material.dart';
import 'package:vag2_app/core/constants.dart';
import 'package:vag2_app/core/text_styles.dart';
import 'package:vag2_app/core/responsive_helper.dart';
import 'package:vag2_app/views/admin/stock_management_screen.dart';
import 'package:vag2_app/views/admin/view_drivers_screen.dart';
import 'package:vag2_app/widgets/platform_aware_widget.dart';
import 'package:vag2_app/widgets/admin_bottom_nav_bar.dart';
import 'package:vag2_app/core/dimensions.dart';
import 'package:vag2_app/views/admin/assign_driver_screen.dart';
import 'package:vag2_app/views/admin/user_management_screen.dart';
// import 'package:vag2_app/views/admin/product_management_screen.dart';
import 'package:vag2_app/views/admin/driver_management_screen.dart';
import 'package:vag2_app/views/admin/add_driver_screen.dart';
import 'package:vag2_app/views/admin/promotions_screen.dart';
import 'package:vag2_app/views/admin/reports_screen.dart';
import 'package:vag2_app/views/admin/system_settings_screen.dart';
import 'package:vag2_app/views/admin/view_users_screen.dart';
import 'package:vag2_app/views/admin/add_user_screen.dart';
import 'package:vag2_app/views/admin/user_roles_screen.dart';
import 'package:vag2_app/views/admin/driver_performance_screen.dart';
import 'package:vag2_app/views/admin/view_drivers_screen.dart';
import 'package:vag2_app/views/admin/add_driver_screen.dart';
import 'package:vag2_app/views/admin/view_products_screen.dart';
import 'package:vag2_app/views/admin/add_product_screen.dart';
import 'package:vag2_app/views/admin/product_categories_screen.dart';


class AdminManageScreen extends StatefulWidget {
  const AdminManageScreen({super.key});

  @override
  State<AdminManageScreen> createState() => _AdminManageScreenState();
}

class _AdminManageScreenState extends State<AdminManageScreen> {
  int _currentIndex = 3;
  final bool _isAdmin = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppConstants.backgroundColor,
      appBar: PlatformAppBar(
        title: 'Manage',
        backgroundColor: AppConstants.backgroundColor,
        foregroundColor: AppConstants.textColor,
        automaticallyImplyLeading: false,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(22),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // User Management Section
            _buildSectionCard(
              'User Management',
              Icons.people_outline,
              [
                _buildManageItem(
                  'View All Users',
                  'Browse and search all registered users',
                  Icons.people_outline,
                  () => _navigateToUsersList(),
                ),
                // Remove this entire _buildManageItem for 'Add New User'
                // _buildManageItem(
                //   'Add New User',
                //   'Create a new user account',
                //   Icons.person_add_outlined,
                //   () => _navigateToAddUser(),
                // ),
                _buildManageItem(
                  'User Roles & Permissions',
                  'Manage user access levels',
                  Icons.admin_panel_settings_outlined,
                  () => _navigateToUserRoles(),
                ),
              ],
            ),
            const SizedBox(height: 24),
            
            // Product Management Section
            _buildSectionCard(
              'Product Management',
              Icons.inventory_2_outlined,
              [
                _buildManageItem(
                  'View All Products',
                  'Browse and manage product catalog with integrated stock management',
                  Icons.inventory_2_outlined,
                  () => _navigateToProductsList(),
                ),
                _buildManageItem(
                  'Product Categories',
                  'Manage product categories and tags',
                  Icons.category_outlined,
                  () => _navigateToProductCategories(),
                ),
              ],
            ),
            const SizedBox(height: 24),
            
            // Driver Management Section
            _buildSectionCard(
              'Driver Management',
              Icons.local_shipping_outlined,
              [
                _buildManageItem(
                  'View All Drivers',
                  'Browse and manage delivery drivers',
                  Icons.local_shipping_outlined,
                  () => _navigateToDriversList(),
                ),
                // _buildManageItem(
                //   'Add New Driver',
                //   'Register a new delivery driver',
                //   Icons.person_add_alt_outlined,
                //   () => _navigateToAddDriver(),
                // ),
                _buildManageItem(
                  'Driver Assignments',
                  'Manage delivery routes and schedules',
                  Icons.assignment_outlined,
                  () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const AssignDriverScreen(),
                      ),
                    );
                  },
                ),
                _buildManageItem(
                  'Driver Performance',
                  'View ratings and delivery statistics',
                  Icons.analytics_outlined,
                  () => _navigateToDriverPerformance(),
                ),
              ],
            ),
            const SizedBox(height: 24),
            
            // Admin Tools Section
            _buildSectionCard(
              'Admin Tools',
              Icons.settings_outlined,
              [
                _buildManageItem(
                  'Promotions',
                  'Manage coupons, discounts and offers',
                  Icons.local_offer_outlined,
                  () => _navigateToPromotions(),
                ),
                _buildManageItem(
                  'Reports',
                  'Sales analytics and business insights',
                  Icons.analytics_outlined,
                  () => _navigateToReports(),
                ),
                // _buildManageItem(
                //   'System Settings',
                //   'Configure application settings',
                //   Icons.settings_outlined,
                //   () => _navigateToSystemSettings(),
                // ),
              ],
            ),
             SizedBox(height: AppDimensions.spacingMedium), // Bottom padding for navigation
          ],
        ),
      ),
      bottomNavigationBar: AdminBottomNavBar(
        currentIndex: _currentIndex,
        onTap: (index) {
          setState(() {
            _currentIndex = index;
          });
        },
      ),
    );
  }

  Widget _buildSectionCard(String title, IconData sectionIcon, List<Widget> items) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 10,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,

        children: [
          // Section Header
          Padding(
            padding: const EdgeInsets.all(20),
            
            child: Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: AppConstants.primaryColor.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Icon(
                    sectionIcon,
                    color: AppConstants.primaryColor,
                    size: 20,
                  ),
                ),
                const SizedBox(width: 12),
                Text(
                  title,
                  style: AppTextStyles.heading2.copyWith(
                    fontSize: 17,
                    color: AppConstants.primaryColor,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),
          // Divider
          Container(
            height: 0.5,
            color: Colors.grey.withOpacity(0.3),
            margin: const EdgeInsets.symmetric(horizontal: 20),
          ),
          // Items
          ...items,
        ],
      ),
    );
  }

  Widget _buildManageItem(String title, String subtitle, IconData icon, VoidCallback onTap) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
          child: Row(
            children: [
              Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  color: AppConstants.primaryColor.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Icon(
                  icon,
                  color: AppConstants.primaryColor,
                  size: 20,
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: const TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w500,
                        color: Colors.black,
                      ),
                    ),
                    // const SizedBox(height: 2),
                    // Text(
                    //   subtitle,
                    //   style: TextStyle(
                    //     fontSize: 13,
                    //     color: Colors.grey[600],
                    //   ),
                    // ),
                  ],
                ),
              ),
              Icon(
                Icons.chevron_right,
                color: Colors.grey[400],
                size: 20,
              ),
            ],
          ),
        ),
      ),
    );
  }

  // Navigation methods for User Management
  void _navigateToUsersList() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => const ViewUsersScreen(),
      ),
    );
  }

  void _navigateToAddUser() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => const AddUserScreen(),
      ),
    );
  }

  void _navigateToUserRoles() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => const UserRolesScreen(),
      ),
    );
  }

  // Navigation methods for Product Management
  void _navigateToProductsList() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => const ViewProductsScreen(),
      ),
    );
  }

  void _navigateToAddProduct() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => const AddProductScreen(),
      ),
    );
  }

  void _navigateToProductCategories() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => const ProductCategoriesScreen(),
      ),
    );
  }

  void _navigateToStockManagement() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => const StockManagementScreen(),
      ),
    );
  }

  // Navigation methods for Driver Management
  void _navigateToDriversList() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => const ViewDriversScreen(),
      ),
    );
  }

  // void _navigateToAddDriver() {
  //   Navigator.push(
  //     context,
  //     MaterialPageRoute(
  //       builder: (context) => const DriverManagementScreen(),
  //     ),
  //   );
  // }

  void _navigateToDriverPerformance() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => const DriverPerformanceScreen(),  
      ),
    );
  }

  // Navigation methods for Admin Tools
  void _navigateToPromotions() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => const PromotionsScreen(),
      ),
    );
  }

  void _navigateToReports() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => const ReportsScreen(),
      ),
    );
  }

  void _navigateToSystemSettings() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => const SystemSettingsScreen(),
      ),
    );
  }

  void _navigateToAddDriver() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => const AddDriverScreen(),
      ),
    );
  }
}