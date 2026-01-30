import 'package:flutter/material.dart';
import 'package:vag2_app/core/constants.dart';
import 'package:vag2_app/core/text_styles.dart';
import 'package:vag2_app/core/dimensions.dart';
import 'package:vag2_app/widgets/admin_bottom_nav_bar.dart';
import 'package:vag2_app/widgets/platform_aware_widget.dart';
import 'package:vag2_app/views/admin/total_sales_screen.dart';
import 'package:vag2_app/views/admin/orders_details_screen.dart';
import 'package:vag2_app/views/admin/aov_details_screen.dart';
import 'package:vag2_app/views/admin/deliveries_details_screen.dart';
import 'package:vag2_app/views/admin/unassigned_deliveries_screen.dart';
import 'package:vag2_app/views/admin/late_routes_screen.dart';
import 'package:vag2_app/views/admin/low_stock_screen.dart';
import 'package:vag2_app/views/admin/create_order_screen.dart';
import 'package:vag2_app/views/admin/assign_driver_screen.dart';
import 'package:vag2_app/views/admin/view_products_screen.dart';

class AdminDashboardScreen extends StatefulWidget {
  const AdminDashboardScreen({super.key});

  @override
  State<AdminDashboardScreen> createState() => _AdminDashboardScreenState();
}

class _AdminDashboardScreenState extends State<AdminDashboardScreen>
    with TickerProviderStateMixin {
  int _currentIndex = 0;
  late AnimationController _animationController;
  late Animation<double> _fadeAnimation;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      duration: const Duration(milliseconds: 800),
      vsync: this,
    );
    _fadeAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _animationController, curve: Curves.easeInOut),
    );
    _animationController.forward();
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppConstants.backgroundColor,
      appBar: PlatformAppBar(
        title: 'Dashboard',
        backgroundColor: AppConstants.backgroundColor,
        foregroundColor: AppConstants.textColor,
        automaticallyImplyLeading: false,
        // centerTitle: true,
      ),
      body: LayoutBuilder(
        builder: (context, constraints) {
          final screenWidth = constraints.maxWidth;
          final isVerySmall = screenWidth < 320;
          final isSmall = screenWidth < 600;
          
          return SingleChildScrollView(
            physics: const BouncingScrollPhysics(),
            child: FadeTransition(
              opacity: _fadeAnimation,
              child: Padding(
                padding: const EdgeInsets.all(22),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Today's Overview Section
                    _buildSectionHeader('Today\'s Overview'),
                    const SizedBox(height: 16),
                    _buildKPISection(screenWidth),
                    
                    const SizedBox(height:AppDimensions.spacingSmall),
                    const Divider(
              color: Colors.black12, // Optional: change the color
              thickness: 1,         // Optional: change the thickness
              height: 40,           // Optional: adds space above and below the line
              indent: 3,           // Optional: space from the left edge
              endIndent: 3,        // Optional: space from the right edge
            ),
                    // Alerts Section
                    _buildSectionHeader('Alerts & Notifications'),
                    const SizedBox(height:AppDimensions.spacingSmall),
                    
                    _buildAlertsSection(screenWidth),
                    
                    const SizedBox(height:AppDimensions.spacingSmall),
                    const Divider(
              color: Colors.black12, // Optional: change the color
              thickness: 1,         // Optional: change the thickness
              height: 40,           // Optional: adds space above and below the line
              indent: 3,           // Optional: space from the left edge
              endIndent: 3,        // Optional: space from the right edge
            ),
                    // Quick Actions Section
                    _buildSectionHeader('Quick Actions'),
                    const SizedBox(height: 16),
                    _buildQuickActionsSection(screenWidth),
                    const SizedBox(height:AppDimensions.spacingMedium),
                  ],
                ),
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

  Widget _buildSectionHeader(String title) {
    return Text(
      title,
      style: AppTextStyles.heading2.copyWith(
        fontSize: 20,
        fontWeight: FontWeight.w500,

        color: AppConstants.textColor,
      ),
    );
  }

  Widget _buildKPISection(double screenWidth) {
    final isSmall = screenWidth < 600;
    
    return GridView.count(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      crossAxisCount: isSmall ? 2 : 4,
      crossAxisSpacing: 12,
      mainAxisSpacing: 12,
      childAspectRatio: isSmall ? 1.4 : 1.1,
      children: [
        _buildKPICard('Total Sales', 'RM2,450', '+12.5%', Icons.attach_money, AppConstants.successColor, () => _navigateToTotalSales()),
        _buildKPICard('Orders', '127', '+8.2%', Icons.receipt_long, AppConstants.primaryColor, () => _navigateToOrders()),
        _buildKPICard('AOV', 'RM19.29', '+5.1%', Icons.trending_up, AppConstants.secondaryColor, () => _navigateToAOV()),
        _buildKPICard('Deliveries', '89', '+15.3%', Icons.local_shipping, AppConstants.warningColor, () => _navigateToDeliveries()),
      ],
    );
  }

  Widget _buildKPICard(String title, String value, String change, IconData icon, Color color, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          color: AppConstants.getCardColor(context),
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: AppConstants.getDividerColor(context),
              blurRadius: 10,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: color.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Icon(icon, color: color, size: 18),
                ),
                Text(
                  change,
                  style: AppTextStyles.bodyText.copyWith(
                    color: AppConstants.successColor,
                    fontWeight: FontWeight.w600,
                    fontSize: 14,
                  ),
                ),
              ],
            ),
            // const Spacer(),
            SizedBox(height: 4),

            Text(
              value,
              style: AppTextStyles.heading2.copyWith(
                fontWeight: FontWeight.bold,
                fontSize:20,

                color: AppConstants.textColor,

              ),
            ),
            Text(
              title,
              style: AppTextStyles.bodyText.copyWith(
                color: AppConstants.getTextSecondaryColor(context),
                fontSize: 12,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildAlertsSection(double screenWidth) {
    return Column(
      children: [
        _buildAlertCard(
          'Unassigned Deliveries',
          '3 orders need driver assignment',
          Icons.warning_amber_outlined,
          AppConstants.warningColor,
          () => Navigator.push(context, MaterialPageRoute(builder: (context) => const UnassignedDeliveriesScreen())),
        ),
        const SizedBox(height: 12),
        _buildAlertCard(
          'Late Routes',
          '2 routes are running behind schedule',
          Icons.schedule_outlined,
          AppConstants.errorColor,
          () => Navigator.push(context, MaterialPageRoute(builder: (context) => const LateRoutesScreen())),
        ),
        const SizedBox(height: 12),
        _buildAlertCard(
          'Low Stock',
          '5 products are running low',
          Icons.inventory_2_outlined,
          AppConstants.primaryColor,
          () => Navigator.push(context, MaterialPageRoute(builder: (context) => const LowStockScreen())),
        ),
      ],
    );
  }

  Widget _buildAlertCard(String title, String subtitle, IconData icon, Color color, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.06),
              blurRadius: 8,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        padding: const EdgeInsets.all(16),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: color.withOpacity(0.1),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Icon(icon, color: color, size: 20),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: AppTextStyles.labelText.copyWith(
                      fontWeight: FontWeight.w600,
                      color: AppConstants.getTextPrimaryColor(context),
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    subtitle,
                    style: AppTextStyles.bodyText.copyWith(
                      color: Colors.grey[600],
                      fontSize: 12,
                    ),
                  ),
                ],
              ),
            ),
            Icon(
              Icons.chevron_right,
              color: AppConstants.getIconColor(context),
              size: 20,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildQuickActionsSection(double screenWidth) {
    final isSmall = screenWidth < 600;
    
    final actions = [
      {
        'title': 'Create Order',
        'subtitle': 'Add new order',
        'icon': Icons.add_shopping_cart_outlined,
        'color': AppConstants.primaryColor,
        'onTap': () => Navigator.push(context, MaterialPageRoute(builder: (context) => const CreateOrderScreen())),
      },
      {
        'title': 'Assign Driver',
        'subtitle': 'Manage deliveries',
        'icon': Icons.local_shipping_outlined,
        'color': AppConstants.secondaryColor,
        'onTap': () => Navigator.push(context, MaterialPageRoute(builder: (context) => const AssignDriverScreen())),
      },
      {
        'title': 'Stock Management',
        'subtitle': 'Update inventory',
        'icon': Icons.inventory_2_outlined,
        'color': AppConstants.warningColor,
        'onTap': () => Navigator.push(context, MaterialPageRoute(builder: (context) => const ViewProductsScreen())),
      },
      {
        'title': 'Generate Report',
        'subtitle': 'Analytics & insights',
        'icon': Icons.analytics_outlined,
        'color': AppConstants.successColor,
        'onTap': () => _showGenerateReportDialog(),
      },
    ];

    return GridView.count(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      crossAxisCount: isSmall ? 2 : 4,
      crossAxisSpacing: 12,
      mainAxisSpacing: 12,
      childAspectRatio: isSmall ? 1.2 : 1.0,
      children: actions.map((action) => _buildQuickActionCard(
        action['title'] as String,
        action['subtitle'] as String,
        action['icon'] as IconData,
        action['color'] as Color,
        action['onTap'] as VoidCallback,
      )).toList(),
    );
  }

  Widget _buildQuickActionCard(String title, String subtitle, IconData icon, Color color, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.08),
              blurRadius: 10,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        padding: const EdgeInsets.all(16),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              padding: const EdgeInsets.all(AppDimensions.spacingXSmall),
              decoration: BoxDecoration(
                color: color.withOpacity(0.1),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(icon, color: color, size: 24),
            ),
            const SizedBox(height: 12),
            Text(
              title,
              style: AppTextStyles.labelText.copyWith(
                fontWeight: FontWeight.w600,
                color: Colors.black87,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 4),
            Text(
              subtitle,
              style: AppTextStyles.bodyText.copyWith(
                color: Colors.grey[600],
                fontSize: 11,
              ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }

  // Navigation methods
  void _navigateToTotalSales() {
    Navigator.push(context, MaterialPageRoute(builder: (context) => const TotalSalesScreen()));
  }

  void _navigateToOrders() {
    Navigator.push(context, MaterialPageRoute(builder: (context) => const OrdersDetailsScreen()));
  }

  void _navigateToAOV() {
    Navigator.push(context, MaterialPageRoute(builder: (context) => const AOVDetailsScreen()));
  }

  void _navigateToDeliveries() {
    Navigator.push(context, MaterialPageRoute(builder: (context) => const DeliveriesDetailsScreen()));
  }

  void _showGenerateReportDialog() {
    String selectedReportType = 'Sales Report';
    String selectedPeriod = 'This Month';
    String selectedFormat = 'PDF';
    
    final List<String> reportTypes = ['Sales Report', 'Customer Report', 'Product Report', 'AOV Report'];
    final List<String> periods = ['Today', 'This Week', 'This Month', 'This Quarter', 'This Year'];
    final List<String> formats = ['PDF', 'Excel', 'CSV'];

    showDialog(
  context: context,
  builder: (BuildContext context) {
    return StatefulBuilder(
      builder: (context, setState) {
        return AlertDialog(
          // Add a modern rounded corner shape to the dialog
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16.0),
          ),
          title: Row(
            children: [
              Icon(Icons.analytics_outlined, color: AppConstants.primaryColor),
              const SizedBox(width: 12),
              Text('Generate Report', style: AppTextStyles.heading3),
            ],
          ),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Section 1: Report Type
                Text('Report Type', style: AppTextStyles.bodyTextBold),
                const SizedBox(height: 12),
                Wrap(
                  spacing: 8,
                  runSpacing: 8, // Adds vertical spacing if chips wrap to a new line
                  children: reportTypes.map((type) => _buildReportTypeChip(
                    type,
                    selectedReportType == type,
                    () => setState(() => selectedReportType = type),
                  )).toList(),
                ),

                // Use a Divider for clean visual separation and spacing
                const Divider(
              color: Colors.black12, // Optional: change the color
              thickness: 1,         // Optional: change the thickness
              height: 30,           // Optional: adds space above and below the line
              indent: 3,           // Optional: space from the left edge
              endIndent: 3,        // Optional: space from the right edge
            ),

                // Section 2: Time Period
                Text('Time Period', style: AppTextStyles.bodyTextBold),
                const SizedBox(height: 12),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: periods.map((period) => _buildPeriodChip(
                    period,
                    selectedPeriod == period,
                    () => setState(() => selectedPeriod = period),
                  )).toList(),
                ),

                const Divider(
              color: Colors.black12, // Optional: change the color
              thickness: 1,         // Optional: change the thickness
              height: 30,           // Optional: adds space above and below the line
              indent: 3,           // Optional: space from the left edge
              endIndent: 3,        // Optional: space from the right edge
            ),

                // Section 3: Export Format
                Text('Export Format', style: AppTextStyles.bodyTextBold),
                const SizedBox(height: 8), // Less space needed before radio buttons
                Column(
                  children: formats.map((format) => _buildFormatOption(
                    format,
                    selectedFormat == format,
                    () => setState(() => selectedFormat = format),
                  )).toList(),
                ),
              ],
            ),
          ),
          // Add padding to the action buttons for better spacing from the dialog edge
          actionsPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: const Text('Cancel'),
            ),
            ElevatedButton(
              onPressed: () {
                Navigator.of(context).pop();
                _generateReport(selectedReportType, selectedPeriod, selectedFormat);
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: AppConstants.primaryColor,
                foregroundColor: Colors.white,
                // Give the button a softer, rounded shape
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
              child: const Text('Generate'),
            ),
          ],
        );
      },
    );
  },
);
  }

  Widget _buildReportTypeChip(String type, bool isSelected, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        decoration: BoxDecoration(
          color: isSelected ? AppConstants.primaryColor : Colors.grey[200],
          borderRadius: BorderRadius.circular(20),
        ),
        child: Text(
          type,
          style: AppTextStyles.bodyText.copyWith(
            color: isSelected ? Colors.white : AppConstants.textColor,
            fontSize: 12,
          ),
        ),
      ),
    );
  }

  Widget _buildPeriodChip(String period, bool isSelected, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        decoration: BoxDecoration(
          color: isSelected ? AppConstants.successColor : Colors.grey[200],
          borderRadius: BorderRadius.circular(20),
        ),
        child: Text(
          period,
          style: AppTextStyles.bodyText.copyWith(
            color: isSelected ? Colors.white : AppConstants.textColor,
            fontSize: 12,
          ),
        ),
      ),
    );
  }

  Widget _buildFormatOption(String format, bool isSelected, VoidCallback onTap) {
    IconData icon;
    switch (format) {
      case 'PDF':
        icon = Icons.picture_as_pdf;
        break;
      case 'Excel':
        icon = Icons.table_chart;
        break;
      case 'CSV':
        icon = Icons.description;
        break;
      default:
        icon = Icons.file_copy;
    }

    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: EdgeInsets.symmetric(vertical: 4),
        padding: EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: isSelected ? AppConstants.primaryColor.withOpacity(0.1) : Colors.transparent,
          borderRadius: BorderRadius.circular(8),
          border: Border.all(
            color: isSelected ? AppConstants.primaryColor : Colors.grey[300]!,
          ),
        ),
        child: Row(
          children: [
            Icon(
              icon,
              color: isSelected ? AppConstants.primaryColor : AppConstants.lightTextColor,
              size: 20,
            ),
            SizedBox(width: 12),
            Text(
              format,
              style: AppTextStyles.bodyText.copyWith(
                color: isSelected ? AppConstants.primaryColor : AppConstants.textColor,
              ),
            ),
            Spacer(),
            if (isSelected)
              Icon(
                Icons.check_circle,
                color: AppConstants.primaryColor,
                size: 20,
              ),
          ],
        ),
      ),
    );
  }

  void _generateReport(String reportType, String period, String format) {
    // Show loading dialog
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (BuildContext context) {
        return AlertDialog(
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              CircularProgressIndicator(color: AppConstants.primaryColor),
              SizedBox(height: 16),
              Text('Generating $reportType...', style: AppTextStyles.bodyText),
            ],
          ),
        );
      },
    );

    // Simulate report generation
    Future.delayed(Duration(seconds: 2), () {
      Navigator.of(context).pop(); // Close loading dialog
      
      // Show success dialog
      showDialog(
        context: context,
        builder: (BuildContext context) {
          return AlertDialog(
            title: Row(
              children: [
                Icon(Icons.check_circle, color: AppConstants.successColor),
                SizedBox(width: 8),
                Text('Report Generated', style: AppTextStyles.heading3),
              ],
            ),
            content: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Your $reportType has been successfully generated.', style: AppTextStyles.bodyText),
                SizedBox(height: 8),
                Container(
                  padding: EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: AppConstants.backgroundColor,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Report Details:', style: AppTextStyles.bodyTextBold),
                      SizedBox(height: 4),
                      Text('• Type: $reportType', style: AppTextStyles.bodyText.copyWith(fontSize: 12)),
                      Text('• Period: $period', style: AppTextStyles.bodyText.copyWith(fontSize: 12)),
                      Text('• Format: $format', style: AppTextStyles.bodyText.copyWith(fontSize: 12)),
                      Text('• Generated: ${DateTime.now().toString().substring(0, 16)}', style: AppTextStyles.bodyText.copyWith(fontSize: 12)),
                    ],
                  ),
                ),
              ],
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.of(context).pop(),
                child: Text('Close'),
              ),
              ElevatedButton(
                onPressed: () {
                  Navigator.of(context).pop();
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text('Report downloaded to Downloads folder'),
                      backgroundColor: AppConstants.successColor,
                    ),
                  );
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppConstants.primaryColor,
                  foregroundColor: Colors.white,
                ),
                child: Text('Download'),
              ),
            ],
          );
        },
      );
    });
  }

    }