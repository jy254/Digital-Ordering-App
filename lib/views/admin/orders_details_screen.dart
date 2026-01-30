import 'package:flutter/material.dart';
import 'package:vag2_app/core/constants.dart';
import 'package:vag2_app/core/dimensions.dart';
import 'package:vag2_app/core/text_styles.dart';
import 'package:vag2_app/widgets/platform_aware_widget.dart';
import 'package:vag2_app/widgets/admin_bottom_nav_bar.dart';

class OrdersDetailsScreen extends StatefulWidget {
  const OrdersDetailsScreen({Key? key}) : super(key: key);

  @override
  State<OrdersDetailsScreen> createState() => _OrdersDetailsScreenState();
}

class _OrdersDetailsScreenState extends State<OrdersDetailsScreen>
    with TickerProviderStateMixin {
  late TabController _tabController;
  String _selectedPeriod = 'Today';
  final List<String> _periods = ['Yesterday', 'Today', 'This Week', 'This Month', 'This Year'];
  int _currentIndex = 1;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppConstants.backgroundColor,
      appBar: PlatformAppBar(
        title: 'Orders Details',
        backgroundColor: AppConstants.surfaceColor,
        foregroundColor: AppConstants.textColor,
      ),
      body: NestedScrollView(
        headerSliverBuilder: (BuildContext context, bool innerBoxIsScrolled) {
          return <Widget>[
            SliverToBoxAdapter(
              child: Column(
                children: [
                  _buildPeriodSelector(),
                  Padding(
                    padding: EdgeInsets.all(AppDimensions.spacingSmall),
                    child: Column(
                      children: [
                        _buildMainSummaryCard(),
                        SizedBox(height: AppDimensions.spacingSmall),
                        _buildQuickStatsGrid(),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            SliverPersistentHeader(
              delegate: _SliverTabBarDelegate(
                TabBar(
                  controller: _tabController,
                  labelColor: AppConstants.primaryColor,
                  unselectedLabelColor: AppConstants.lightTextColor,
                  indicator: BoxDecoration(
                    color: AppConstants.primaryColor.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(AppConstants.getPlatformBorderRadius(context)),
                  ),
                  indicatorPadding: const EdgeInsets.symmetric(vertical: 6, horizontal: 0),
                  dividerColor: Colors.transparent,
                  labelStyle: AppTextStyles.labelText.copyWith(fontWeight: FontWeight.w600),
                  unselectedLabelStyle: AppTextStyles.labelText,
                  tabs: const [
                    Tab(text: 'Overview'),
                    Tab(text: 'Status'),
                  ],
                ),
              ),
              pinned: true,
            ),
          ];
        },
        body: TabBarView(
          controller: _tabController,
          children: [
            _buildOverviewTab(),
            _buildStatusTab(),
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
                backgroundColor:AppConstants.backgroundColor,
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

  Widget _buildMainSummaryCard() {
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
                'Total Orders ($_selectedPeriod)',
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
                    const Icon(Icons.trending_up, color: Colors.white, size: 16),
                    const SizedBox(width: 4),
                    Text(
                      '+8.2%',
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
            '127',
            style: AppTextStyles.heading1.copyWith(
              fontSize: 34,
              fontWeight: FontWeight.w700,
              color: Colors.white,
            ),
          ),
          SizedBox(height: AppDimensions.spacingXSmall),
          Text(
            'vs 117 orders previous period',
            style: AppTextStyles.bodyText.copyWith(
              color: Colors.white.withOpacity(0.8),
              fontSize: 11,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildQuickStatsGrid() {
    return Row(
      children: [
        Expanded(
          child: _buildStatCard(
            'Pending',
            '23',
            '+2.1%',
            Icons.pending_actions_outlined,
            AppConstants.warningColor,
          ),
        ),
        SizedBox(width: AppDimensions.spacingSmall),
        Expanded(
          child: _buildStatCard(
            'Completed',
            '104',
            '+6.1%',
            Icons.check_circle_outline,
            AppConstants.successColor,
          ),
        ),
      ],
    );
  }

  Widget _buildStatCard(
    String title,
    String value,
    String change,
    IconData icon,
    Color color,
  ) {
    return Container(
      padding: EdgeInsets.all(AppDimensions.spacingSmall),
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
            children: [
              Container(
                padding: EdgeInsets.all(AppDimensions.spacingXSmall),
                decoration: BoxDecoration(
                  color: color.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(AppConstants.getPlatformBorderRadius(context)),
                ),
                child: Icon(
                  icon,
                  color: color,
                  size: 20,
                ),
              ),
              const Spacer(),
              Container(
                padding: EdgeInsets.symmetric(
                  horizontal: AppDimensions.spacingXSmall,
                  vertical: 2,
                ),
                decoration: BoxDecoration(
                  color: change.startsWith('+')
                      ? AppConstants.successColor.withOpacity(0.1)
                      : AppConstants.errorColor.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Text(
                  change,
                  style: AppTextStyles.labelText.copyWith(
                    color: change.startsWith('+')
                        ? AppConstants.successColor
                        : AppConstants.errorColor,
                    fontWeight: FontWeight.w600,
                    fontSize: 11,
                  ),
                ),
              ),
            ],
          ),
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
      ),
    );
  }

  Widget _buildOverviewTab() {
    final orderItems = List.generate(8, (index) => _buildOrderItem(index));
    return ListView.separated(
      padding: EdgeInsets.all(AppDimensions.spacingMedium),
      itemCount: orderItems.length,
      itemBuilder: (context, index) => orderItems[index],
      separatorBuilder: (context, index) => SizedBox(height: AppDimensions.spacingSmall),
    );
  }

  Widget _buildStatusTab() {
    return ListView(
      padding: EdgeInsets.all(AppDimensions.spacingMedium),
      children: [
        Text(
          'Orders by Status',
          style: AppTextStyles.heading3,
        ),
        SizedBox(height: AppDimensions.spacingMedium),
        _buildStatusBreakdown(),
        // --- CHANGE: REMOVED the Status Timeline section ---
      ],
    );
  }

  Widget _buildOrderItem(int index) {
    final statuses = ['Completed', 'Pending', 'Processing', 'Cancelled'];
    final status = statuses[index % statuses.length];
    final colors = [
      AppConstants.successColor,
      AppConstants.warningColor,
      AppConstants.primaryColor,
      AppConstants.errorColor
    ];
    final color = colors[index % colors.length];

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
      child: Row(
        children: [
          CircleAvatar(
            backgroundColor: color.withOpacity(0.1),
            child: Icon(
              Icons.receipt_long_outlined,
              color: color,
              size: 20,
            ),
          ),
          SizedBox(width: AppDimensions.spacingMedium),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Order #${1023 + index}',
                  style: AppTextStyles.bodyText.copyWith(
                    fontWeight: FontWeight.w600,
                    color: AppConstants.textColor,
                  ),
                ),
                Text(
                  'RM${(25.50 + index * 5.25).toStringAsFixed(2)} - 3 items',
                  style: AppTextStyles.labelText.copyWith(
                    color: AppConstants.lightTextColor,
                  ),
                ),
              ],
            ),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                decoration: BoxDecoration(
                  color: color.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Text(
                  status,
                  style: AppTextStyles.labelText.copyWith(
                    color: color,
                    fontWeight: FontWeight.w600,
                    fontSize: 11,
                  ),
                ),
              ),
              const SizedBox(height: 4),
              Text(
                _getTimeAgo(index),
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

  Widget _buildStatusBreakdown() {
    final statuses = [
      {'status': 'Pending', 'count': 23, 'color': AppConstants.warningColor},
      {'status': 'Processing', 'count': 45, 'color': AppConstants.primaryColor},
      {'status': 'Completed', 'count': 104, 'color': AppConstants.successColor},
      {'status': 'Cancelled', 'count': 8, 'color': AppConstants.errorColor},
    ];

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
        children: statuses.map((status) {
          return Padding(
            padding: EdgeInsets.symmetric(vertical: AppDimensions.spacingXSmall),
            child: Row(
              children: [
                Container(
                  width: 10,
                  height: 10,
                  decoration: BoxDecoration(
                    color: status['color'] as Color,
                    shape: BoxShape.circle,
                  ),
                ),
                SizedBox(width: AppDimensions.spacingSmall),
                Text(
                  status['status'] as String,
                  style: AppTextStyles.bodyText.copyWith(
                    color: AppConstants.textColor,
                  ),
                ),
                const Spacer(),
                Text(
                  '${status['count']} orders',
                  style: AppTextStyles.bodyText.copyWith(
                    fontWeight: FontWeight.w600,
                    color: AppConstants.textColor,
                  ),
                ),
              ],
            ),
          );
        }).toList(),
      ),
    );
  }

  // --- CHANGE: REMOVED _buildStatusTimeline() method ---

  String _getTimeAgo(int index) {
    final times = ['2 min ago', '15 min ago', '1 hour ago', '3 hours ago', '1 day ago'];
    return times[index % times.length];
  }
}

class _SliverTabBarDelegate extends SliverPersistentHeaderDelegate {
  _SliverTabBarDelegate(this._tabBar);

  final TabBar _tabBar;

  @override
  double get minExtent => _tabBar.preferredSize.height;
  @override
  double get maxExtent => _tabBar.preferredSize.height;

  @override
  Widget build(BuildContext context, double shrinkOffset, bool overlapsContent) {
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