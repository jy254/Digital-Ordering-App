import 'package:flutter/material.dart';
import 'package:vag2_app/core/constants.dart';
import 'package:vag2_app/core/dimensions.dart';
import 'package:vag2_app/core/text_styles.dart';
import 'package:vag2_app/widgets/platform_aware_widget.dart';
import 'package:vag2_app/widgets/admin_bottom_nav_bar.dart';

class AOVDetailsScreen extends StatefulWidget {
  const AOVDetailsScreen({Key? key}) : super(key: key);

  @override
  State<AOVDetailsScreen> createState() => _AOVDetailsScreenState();
}

class _AOVDetailsScreenState extends State<AOVDetailsScreen>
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
      backgroundColor: AppConstants.surfaceColor, // Use the lighter background
      appBar: PlatformAppBar(
        title: 'Average Order Value',
        backgroundColor: Colors.white, // Clean white app bar
        foregroundColor: AppConstants.textColor,
      ),
      // NestedScrollView creates the unified, superior scrolling experience.
      body: NestedScrollView(
        headerSliverBuilder: (BuildContext context, bool innerBoxIsScrolled) {
          return <Widget>[
            // This SliverToBoxAdapter holds the content that scrolls away.
            SliverToBoxAdapter(
              child: Column(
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
                    borderRadius: BorderRadius.circular(AppConstants.getPlatformBorderRadius(context)),
                  ),
                  indicatorPadding: EdgeInsets.symmetric(vertical: 6, horizontal: 0),
                  dividerColor: Colors.transparent,
                  labelStyle: AppTextStyles.labelText.copyWith(fontWeight: FontWeight.w600),
                  unselectedLabelStyle: AppTextStyles.labelText,
                  tabs: const [
                    Tab(text: 'Trends'),
                    Tab(text: 'Breakdown'),
                    Tab(text: 'Insights'),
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
            _buildTrendsTab(),
            _buildBreakdownTab(),
            _buildInsightsTab(),
          ],
        ),
      ),
      bottomNavigationBar: AdminBottomNavBar(
        currentIndex: _currentIndex,
        onTap: (index) => setState(() => _currentIndex = index),
      ),
    );
  }

  Widget _buildPeriodSelector() {
    return Container(
      padding: EdgeInsets.symmetric(
        vertical: AppDimensions.spacingXSmall,
        horizontal: AppDimensions.spacingSmall,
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
                backgroundColor:  AppConstants.backgroundColor,
                selectedColor: AppConstants.primaryColor.withOpacity(0.1),
                labelStyle: AppTextStyles.bodyText.copyWith(
                  color: isSelected ? AppConstants.primaryColor : Colors.grey[700],
                  fontWeight: isSelected ? FontWeight.w600 : FontWeight.normal,
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(20),
                  side: BorderSide(
                    color: isSelected ? AppConstants.primaryColor : Colors.grey[300]!,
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
        borderRadius: BorderRadius.circular(AppConstants.getPlatformBorderRadius(context) + 4),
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
                'Average Order Value ($_selectedPeriod)',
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
                  borderRadius: BorderRadius.circular(AppConstants.getPlatformBorderRadius(context)),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(Icons.trending_up, color: Colors.white, size: 16),
                    SizedBox(width: 4),
                    Text(
                      '+5.1%',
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
          SizedBox(height: 4),
          Text(
            'RM19.29',
            style: AppTextStyles.heading1.copyWith(
              fontSize: 34,
              fontWeight: FontWeight.w700,
              color: Colors.white,
            ),
          ),
          SizedBox(height: AppDimensions.spacingXSmall),
          Text(
            'vs RM18.32 previous period',
            style: AppTextStyles.bodyText.copyWith(
              color: Colors.white.withOpacity(0.8),
              fontSize: 11,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTrendsTab() {
    return ListView(
      padding: EdgeInsets.all(AppDimensions.spacingSmall),
      children: [
        // _buildAOVChart(),
        // SizedBox(height: AppDimensions.spacingSmall),
        _buildTrendAnalysis(),
      ],
    );
  }

  // UPDATED WIDGET
  Widget _buildBreakdownTab() {
    // 1. A more structured way to hold the data
    final List<Map<String, dynamic>> breakdownData = [
      {'category': 'Meat', 'aov': 45.80, 'icon': Icons.kebab_dining_outlined},
      {'category': 'Dairy', 'aov': 32.10, 'icon': Icons.egg_alt_outlined},
      {'category': 'Fruits', 'aov': 25.40, 'icon': Icons.apple_outlined},
      {'category': 'Vegetables', 'aov': 18.20, 'icon': Icons.spa_outlined},
      {'category': 'Beverages', 'aov': 12.50, 'icon': Icons.local_cafe_outlined},
    ];

    // 2. Find the maximum AOV to scale the progress bars correctly
    final double maxAov = breakdownData.fold(0.0, (max, item) => item['aov'] > max ? item['aov'] : max);

    return ListView.builder(
      padding: EdgeInsets.all(AppDimensions.spacingSmall),
      itemCount: breakdownData.length,
      itemBuilder: (context, index) {
        final item = breakdownData[index];
        // 3. Pass the data and maxAov to the new item builder
        return _buildCategoryItem(
          icon: item['icon'],
          category: item['category'],
          aov: item['aov'],
          maxAov: maxAov,
        );
      },
    );
  }

  Widget _buildInsightsTab() {
    return ListView(
      padding: EdgeInsets.all(AppDimensions.spacingMedium),
      children: [
        Text(
          'AOV Insights',
          style: AppTextStyles.heading3,
        ),
        SizedBox(height: AppDimensions.spacingMedium),
        _buildInsightCard(
          'Best Performing Day',
          'Saturday',
          'RM24.50 average',
          Icons.calendar_today,
          AppConstants.successColor,
        ),
        SizedBox(height: AppDimensions.spacingMedium),
        _buildInsightCard(
          'Peak Hours',
          '7-9 PM',
          'RM22.30 average',
          Icons.access_time,
          AppConstants.primaryColor,
        ),
      ],
    );
  }

  Widget _buildAOVChart() {
    return Container(
      height: 200,
      padding: EdgeInsets.all(AppDimensions.spacingMedium),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(AppConstants.getPlatformBorderRadius(context)),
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
                'AOV Trend',
                style: AppTextStyles.heading3.copyWith(fontSize: 18),
              ),
              // Icon(Icons.more_horiz, color: AppConstants.lightTextColor),
            ],
          ),
          SizedBox(height: AppDimensions.spacingMedium),
          Expanded(
            child: Container(
              decoration: BoxDecoration(
                color: AppConstants.backgroundColor,
                borderRadius: BorderRadius.circular(AppConstants.getPlatformBorderRadius(context)),
              ),
              child: Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      Icons.trending_up,
                      size: 48,
                      color: AppConstants.primaryColor.withOpacity(0.5),
                    ),
                    SizedBox(height: AppDimensions.spacingSmall),
                    Text(
                      'AOV Chart Placeholder',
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

  Widget _buildTrendAnalysis() {
    return Container(
      padding: EdgeInsets.all(AppDimensions.spacingMedium),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(AppConstants.getPlatformBorderRadius(context)),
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
            'AOV Analysis',
            style: AppTextStyles.heading3.copyWith(fontSize: 18),
          ),
          SizedBox(height: AppDimensions.spacingMedium),
          _buildTrendItem('Highest AOV', 'RM45.80 (Meat category)', Icons.arrow_upward, AppConstants.successColor),
          _buildTrendItem('Growth Rate', '+5.1% this month', Icons.trending_up, AppConstants.successColor),
          _buildTrendItem('Target Progress', '77% of RM25.00 goal', Icons.flag, AppConstants.warningColor),
          _buildTrendItem('Best Day', 'Saturday (+27%)', Icons.calendar_today, AppConstants.primaryColor),
        ],
      ),
    );
  }

  Widget _buildTrendItem(String title, String value, IconData icon, Color color) {
    return Container(
      margin: EdgeInsets.symmetric(vertical: AppDimensions.spacingXSmall),
      padding: EdgeInsets.all(AppDimensions.spacingSmall),
      decoration: BoxDecoration(
        color: AppConstants.backgroundColor,
        borderRadius: BorderRadius.circular(AppConstants.getPlatformBorderRadius(context)),
      ),
      child: Row(
        children: [
          Icon(icon, color: color, size: 20),
          SizedBox(width: AppDimensions.spacingSmall),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: AppTextStyles.bodyTextBold,
                ),
                Text(
                  value,
                  style: AppTextStyles.bodyText.copyWith(
                    color: AppConstants.lightTextColor,
                    fontSize: 13,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // UPDATED WIDGET
  Widget _buildCategoryItem({
    required IconData icon,
    required String category,
    required double aov,
    required double maxAov,
  }) {
    return Card(
      elevation: 2,
      margin: EdgeInsets.only(bottom: AppDimensions.spacingSmall),
      color: AppConstants.backgroundColor,
      shadowColor: Colors.black.withOpacity(0.08),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppConstants.getPlatformBorderRadius(context)),
      ),
      child: Padding(
        padding: EdgeInsets.all(AppDimensions.spacingMedium),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Icon(icon, color: AppConstants.primaryColor, size: 24),
                SizedBox(width: AppDimensions.spacingSmall),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        category,
                        style: AppTextStyles.bodyTextBold,
                      ),
                      Text(
                        'Average Order Value',
                        style: AppTextStyles.bodyText.copyWith(
                          color: AppConstants.lightTextColor,
                          fontSize: 12,
                        ),
                      ),
                    ],
                  ),
                ),
                Text(
                  'RM${aov.toStringAsFixed(2)}',
                  style: AppTextStyles.bodyTextBold.copyWith(
                    color: AppConstants.primaryColor,
                    fontSize: 16,
                  ),
                ),
              ],
            ),
            // SizedBox(height: AppDimensions.spacingSmall),
            // // Visual progress bar to compare AOVs
            // ClipRRect(
            //   borderRadius: BorderRadius.circular(10),
            //   child: LinearProgressIndicator(
            //     value: aov / maxAov, // Normalized value (0.0 to 1.0)
            //     minHeight: 6,
            //     backgroundColor: AppConstants.backgroundColor,
            //     valueColor: AlwaysStoppedAnimation<Color>(AppConstants.primaryColor),
            //   ),
            // ),
          ],
        ),
      ),
    );
  }

  Widget _buildInsightCard(String title, String value, String description, IconData icon, Color color) {
    return Container(
      padding: EdgeInsets.all(AppDimensions.spacingSmall),
      decoration: BoxDecoration(
        color: AppConstants.backgroundColor,
        borderRadius: BorderRadius.circular(AppConstants.getPlatformBorderRadius(context)),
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
          Icon(icon, color: color, size: 24),
          SizedBox(width: AppDimensions.spacingSmall),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: AppTextStyles.bodyTextBold.copyWith(color: color),
                ),
                Text(
                  value,
                  style: AppTextStyles.bodyText.copyWith(
                    color: AppConstants.textColor,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                Text(
                  description,
                  style: AppTextStyles.bodyText.copyWith(
                    color: AppConstants.lightTextColor,
                    fontSize: 13,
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
  Widget build(BuildContext context, double shrinkOffset, bool overlapsContent) {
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