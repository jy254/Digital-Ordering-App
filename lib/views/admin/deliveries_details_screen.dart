import 'package:flutter/material.dart';
import 'package:vag2_app/core/constants.dart';
import 'package:vag2_app/core/dimensions.dart';
import 'package:vag2_app/core/text_styles.dart';
import 'package:vag2_app/widgets/platform_aware_widget.dart';
import 'package:vag2_app/widgets/admin_bottom_nav_bar.dart';

class DeliveriesDetailsScreen extends StatefulWidget {
  const DeliveriesDetailsScreen({Key? key}) : super(key: key);

  @override
  State<DeliveriesDetailsScreen> createState() =>
      _DeliveriesDetailsScreenState();
}

class _DeliveriesDetailsScreenState extends State<DeliveriesDetailsScreen>
    with TickerProviderStateMixin {
  late TabController _tabController;
  String _selectedPeriod = 'Today';
  final List<String> _periods = ['Yesterday', 'Today', 'Week', 'Month', 'Year'];
  int _currentIndex = 1;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppConstants.surfaceColor,
      appBar: PlatformAppBar(
        title: 'Deliveries Details',
        backgroundColor: Colors.white, // Clean white app bar
        foregroundColor: AppConstants.textColor,
      ),
      // NestedScrollView provides a single, unified scrolling experience.
      body: NestedScrollView(
        headerSliverBuilder: (BuildContext context, bool innerBoxIsScrolled) {
          return <Widget>[
            // This SliverToBoxAdapter holds the content that scrolls away.
            SliverToBoxAdapter(
              child: Column(
                // crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildPeriodSelector(),
                  Padding(
                    padding: EdgeInsets.all(AppDimensions.spacingSmall),

                    child: _buildSummaryCard(),
                  ),
                ],
              ),
            ),
            // This SliverPersistentHeader makes the TabBar "sticky" below the AppBar.
            SliverPersistentHeader(
              delegate: _SliverTabBarDelegate(
                TabBar(
                  controller: _tabController,
                  labelColor: AppConstants.primaryColor,
                  unselectedLabelColor: AppConstants.lightTextColor,
                  // Modern pill-shaped indicator for the active tab.
                  indicator: BoxDecoration(
                    color: AppConstants.primaryColor.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(
                        AppConstants.getPlatformBorderRadius(context)),
                  ),
                  indicatorPadding:
                      const EdgeInsets.symmetric(vertical: 6, horizontal: 0),
                  dividerColor: Colors.transparent,
                  labelStyle: AppTextStyles.labelText
                      .copyWith(fontWeight: FontWeight.w600),
                  unselectedLabelStyle: AppTextStyles.labelText,
                  tabs: const [
                    Tab(text: 'Active'),
                    Tab(text: 'Completed'),
                    Tab(text: 'Analytics'),
                  ],
                ),
              ),
              pinned: true,
            ),
          ];
        },
        // The TabBarView contains the scrollable content for each tab.
        body: TabBarView(
          controller: _tabController,
          children: [
            _buildActiveTab(),
            _buildCompletedTab(),
            _buildAnalyticsTab(),
          ],
        ),
      ),
      bottomNavigationBar: AdminBottomNavBar(
        currentIndex: _currentIndex,
        onTap: (index) => setState(() => _currentIndex = index),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _showAssignDriverDialog,
        backgroundColor: AppConstants.primaryColor,
        child: const Icon(Icons.add, color: Colors.white),
      ),
    );
  }

  Widget _buildPeriodSelector() {
    return Container(
      padding: EdgeInsets.symmetric(
        vertical: AppDimensions.spacingXSmall,
        horizontal: AppDimensions.spacingMedium,
      ),
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        // showsHorizontalScrollIndicator: false,
        child: Row(
          children: _periods.map((period) {
            final isSelected = period == _selectedPeriod;
            return Padding(
              padding: const EdgeInsets.only(right: 8),
              child: FilterChip(
                label: Text(period),
                selected: isSelected,
                onSelected: (selected) {
                  if (selected) {
                    setState(() {
                      _selectedPeriod = period;
                    });
                  }
                },
                backgroundColor: Colors.white,
                selectedColor: AppConstants.primaryColor.withOpacity(0.1),
                labelStyle: AppTextStyles.bodyText.copyWith(
                  color:
                      isSelected ? AppConstants.primaryColor : Colors.grey[700],
                  fontWeight:
                      isSelected ? FontWeight.w600 : FontWeight.normal,
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(20),
                  side: BorderSide(
                    color: isSelected
                        ? AppConstants.primaryColor
                        : Colors.grey[300]!,
                    width: 1.0,
                  ),
                ),
                showCheckmark: false,
              ),
            );
          }).toList(),
        ),
      ),
    );
  }

  Widget _buildSummaryCard() {
    return Container(
      padding: EdgeInsets.all(AppDimensions.spacingMedium),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            AppConstants.primaryColor,
            AppConstants.primaryColor.withOpacity(0.8),
          ],
        ),
        borderRadius: BorderRadius.circular(
            AppConstants.getPlatformBorderRadius(context) + 4),
        boxShadow: [
          BoxShadow(
            color: AppConstants.primaryColor.withOpacity(0.3),
            spreadRadius: 0,
            blurRadius: 20,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Total Deliveries ($_selectedPeriod)',
                style: AppTextStyles.bodyText.copyWith(
                  color: Colors.white.withOpacity(0.9),
                ),
              ),
              Container(
                padding: EdgeInsets.symmetric(
                  horizontal: AppDimensions.spacingXSmall,
                  vertical: 4,
                ),
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.2),
                  borderRadius: BorderRadius.circular(
                      AppConstants.getPlatformBorderRadius(context)),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Icon(Icons.trending_up, color: Colors.white, size: 16),
                    const SizedBox(width: 4),
                    Text(
                      '+15.3%',
                      style: AppTextStyles.labelText.copyWith(
                        color: Colors.white,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 4),
          Text(
            '89',
            style: AppTextStyles.heading1.copyWith(
              fontSize: 34,
              fontWeight: FontWeight.w700,
              color: Colors.white,
            ),
          ),
                    SizedBox(height: AppDimensions.spacingXSmall),

          Text(
            'vs 77 previous period',
            style: AppTextStyles.bodyText.copyWith(
              color: Colors.white.withOpacity(0.8),
              fontSize: 11,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildActiveTab() {
    return ListView(
      padding: EdgeInsets.all(AppDimensions.spacingMedium),
      children: [
        _buildDeliveryStats(),
        SizedBox(height: AppDimensions.spacingLarge),
        Text(
          'Active Deliveries',
          style: AppTextStyles.heading3,
        ),
        SizedBox(height: AppDimensions.spacingMedium),
        ListView.separated(
          physics: const NeverScrollableScrollPhysics(),
          shrinkWrap: true,
          itemCount: 5,
          itemBuilder: (context, index) => _buildDeliveryItem(index, true),
          separatorBuilder: (context, index) =>
              SizedBox(height: AppDimensions.spacingSmall),
        ),
      ],
    );
  }

  Widget _buildCompletedTab() {
    return ListView(
      padding: EdgeInsets.all(AppDimensions.spacingMedium),
      children: [
        Text(
          'Completed Deliveries',
          style: AppTextStyles.heading3,
        ),
        SizedBox(height: AppDimensions.spacingMedium),
        ListView.separated(
          physics: const NeverScrollableScrollPhysics(),
          shrinkWrap: true,
          itemCount: 8,
          itemBuilder: (context, index) => _buildDeliveryItem(index, false),
          separatorBuilder: (context, index) =>
              SizedBox(height: AppDimensions.spacingSmall),
        ),
      ],
    );
  }

  Widget _buildAnalyticsTab() {
    return ListView(
      padding: EdgeInsets.all(AppDimensions.spacingMedium),
      children: [
        // _buildDeliveryChart(),
        // SizedBox(height: AppDimensions.spacingLarge),
        _buildPerformanceMetrics(),
      ],
    );
  }

  Widget _buildDeliveryStats() {
    return Container(
      padding: EdgeInsets.all(AppDimensions.spacingMedium),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius:
            BorderRadius.circular(AppConstants.getPlatformBorderRadius(context)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.04),
            spreadRadius: 0,
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        children: [
          Expanded(
            child: _buildStatItem('In Transit', '23', Icons.directions_car,
                AppConstants.primaryColor),
          ),
          Container(
            width: 1,
            height: 40,
            color: AppConstants.lightTextColor.withOpacity(0.2),
          ),
          Expanded(
            child: _buildStatItem('Delivered', '66', Icons.check_circle,
                AppConstants.successColor),
          ),
        ],
      ),
    );
  }

  Widget _buildStatItem(
      String title, String value, IconData icon, Color color) {
    return Column(
      children: [
        Icon(icon, color: color, size: 24),
        SizedBox(height: AppDimensions.spacingXSmall),
        Text(
          value,
          style: AppTextStyles.heading2.copyWith(
            color: AppConstants.textColor,
            fontWeight: FontWeight.bold,
          ),
        ),
        Text(
          title,
          style: AppTextStyles.labelText.copyWith(
            color: AppConstants.lightTextColor,
          ),
        ),
      ],
    );
  }

  Widget _buildDeliveryChart() {
    return Container(
      height: 250,
      padding: EdgeInsets.all(AppDimensions.spacingMedium),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius:
            BorderRadius.circular(AppConstants.getPlatformBorderRadius(context)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.04),
            spreadRadius: 0,
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Delivery Performance',
                style: AppTextStyles.heading3.copyWith(fontSize: 18),
              ),
              Icon(Icons.more_horiz, color: AppConstants.lightTextColor),
            ],
          ),
          SizedBox(height: AppDimensions.spacingMedium),
          Expanded(
            child: Container(
              decoration: BoxDecoration(
                color: AppConstants.backgroundColor,
                borderRadius: BorderRadius.circular(
                    AppConstants.getPlatformBorderRadius(context)),
              ),
              child: Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      Icons.local_shipping,
                      size: 48,
                      color: AppConstants.primaryColor.withOpacity(0.5),
                    ),
                    SizedBox(height: AppDimensions.spacingSmall),
                    Text(
                      'Delivery Chart Placeholder',
                      style: AppTextStyles.bodyTextBold.copyWith(
                        color: AppConstants.primaryColor,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPerformanceMetrics() {
    return Container(
      padding: EdgeInsets.all(AppDimensions.spacingMedium),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius:
            BorderRadius.circular(AppConstants.getPlatformBorderRadius(context)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.04),
            spreadRadius: 0,
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Performance Metrics',
            style: AppTextStyles.heading3.copyWith(fontSize: 18),
          ),
          SizedBox(height: AppDimensions.spacingMedium),
          Row(
            children: [
              Expanded(
                child: _buildMetricCard(
                  'Avg. Delivery Time',
                  '45 min',
                  Icons.timer,
                  AppConstants.primaryColor,
                ),
              ),
              SizedBox(width: AppDimensions.spacingMedium),
              Expanded(
                child: _buildMetricCard(
                  'Success Rate',
                  '94.2%',
                  Icons.check_circle,
                  AppConstants.successColor,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildMetricCard(
      String title, String value, IconData icon, Color color) {
    return Container(
      padding: EdgeInsets.all(AppDimensions.spacingMedium),
      decoration: BoxDecoration(
        color: color.withOpacity(0.05),
        borderRadius:
            BorderRadius.circular(AppConstants.getPlatformBorderRadius(context)),
        border: Border.all(color: color.withOpacity(0.2)),
      ),
      child: Column(
        children: [
          Icon(icon, color: color, size: 24),
          SizedBox(height: AppDimensions.spacingXSmall),
          Text(
            value,
            style: AppTextStyles.heading3.copyWith(
              color: AppConstants.textColor,
              fontWeight: FontWeight.bold,
            ),
          ),
          SizedBox(height: 2),
          Text(
            title,
            style: AppTextStyles.labelText.copyWith(
              fontSize: 12,
              color: AppConstants.lightTextColor,
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }

  Widget _buildDeliveryItem(int index, bool isActive) {
    final orderIds = [
      '#ORD-${1001 + index}',
      '#ORD-${1010 + index}',
      '#ORD-${1020 + index}',
      '#ORD-${1030 + index}',
      '#ORD-${1040 + index}'
    ];
    final addresses = [
      '123 Main St',
      '456 Oak Ave',
      '789 Pine Rd',
      '321 Elm St',
      '654 Maple Dr'
    ];
    final times = [
      '2 min ago',
      '15 min ago',
      '1 hour ago',
      '2 hours ago',
      '3 hours ago'
    ];

    return Container(
      padding: EdgeInsets.all(AppDimensions.spacingMedium),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius:
            BorderRadius.circular(AppConstants.getPlatformBorderRadius(context)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.04),
            spreadRadius: 0,
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        children: [
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: isActive
                  ? AppConstants.primaryColor.withOpacity(0.1)
                  : AppConstants.successColor.withOpacity(0.1),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Icon(
              isActive ? Icons.local_shipping : Icons.check_circle,
              color:
                  isActive ? AppConstants.primaryColor : AppConstants.successColor,
              size: 20,
            ),
          ),
          SizedBox(width: AppDimensions.spacingMedium),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  orderIds[index % orderIds.length],
                  style: AppTextStyles.bodyTextBold,
                ),
                const SizedBox(height: 2),
                Text(
                  addresses[index % addresses.length],
                  style: AppTextStyles.bodyText.copyWith(
                    color: AppConstants.lightTextColor,
                    fontSize: 13,
                  ),
                ),
              ],
            ),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                decoration: BoxDecoration(
                  color: isActive
                      ? AppConstants.primaryColor.withOpacity(0.1)
                      : AppConstants.successColor.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Text(
                  isActive ? 'In Transit' : 'Delivered',
                  style: AppTextStyles.labelText.copyWith(
                    color: isActive
                        ? AppConstants.primaryColor
                        : AppConstants.successColor,
                    fontWeight: FontWeight.w600,
                    fontSize: 11,
                  ),
                ),
              ),
              const SizedBox(height: 4),
              Text(
                times[index % times.length],
                style: AppTextStyles.labelText.copyWith(
                  color: AppConstants.lightTextColor,
                  fontSize: 11,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  void _showAssignDriverDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Assign Driver'),
        content: const Text('Driver assignment feature coming soon.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('OK'),
          ),
        ],
      ),
    );
  }
}

/// A helper class to make the TabBar a "SliverPersistentHeader".
/// This delegate tells the NestedScrollView how to handle the TabBar during scrolling.
class _SliverTabBarDelegate extends SliverPersistentHeaderDelegate {
  _SliverTabBarDelegate(this._tabBar);

  final TabBar _tabBar;

  @override
  double get minExtent => _tabBar.preferredSize.height;
  @override
  double get maxExtent => _tabBar.preferredSize.height;

  @override
  Widget build(
      BuildContext context, double shrinkOffset, bool overlapsContent) {
    // This container ensures the TabBar has a background that matches the AppBar,
    // which is important when it becomes "stuck" at the top.
    return Container(
      color: Colors.white,
      child: _tabBar,
    );
  }

  @override
  bool shouldRebuild(_SliverTabBarDelegate oldDelegate) {
    return false;
  }
}