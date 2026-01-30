import 'package:flutter/material.dart';
import 'package:vag2_app/core/constants.dart';
import 'package:vag2_app/core/dimensions.dart';
import 'package:vag2_app/core/text_styles.dart';
import 'package:vag2_app/widgets/platform_aware_widget.dart';
import 'package:vag2_app/widgets/admin_bottom_nav_bar.dart';

class TotalSalesScreen extends StatefulWidget {
  const TotalSalesScreen({super.key});

  @override
  State<TotalSalesScreen> createState() => _TotalSalesScreenState();
}

class _TotalSalesScreenState extends State<TotalSalesScreen> with TickerProviderStateMixin {
  int _currentIndex = 0;
  late TabController _tabController;
  String _selectedPeriod = 'Today';
  final List<String> _periods = ['Yesterday', 'Today', 'This Week', 'This Month', 'This Year'];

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
      backgroundColor: AppConstants.surfaceColor, // Changed as requested
      // The PlatformAppBar is now in the main Scaffold's appBar property.
      // This makes it always visible at the top.
      appBar: PlatformAppBar(
        title: 'Total Sales', // Title can be easily changed here
        backgroundColor: Colors.white,
        foregroundColor: AppConstants.textColor,
        // actions: [
        //   IconButton(
        //     icon: Icon(Icons.filter_list),
        //     onPressed: () => _showFilterOptions(context),
        //     tooltip: 'Filter Options',
        //   ),
        // ],
      ),
      // The NestedScrollView handles the scrolling content below the fixed AppBar.
      body: NestedScrollView(
        headerSliverBuilder: (BuildContext context, bool innerBoxIsScrolled) {
          // These are the widgets that will scroll "under" the main AppBar.
          return <Widget>[
            // This adapter places regular widgets into the sliver world.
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
            // This makes the TabBar stick to the top (just below the AppBar) when you scroll.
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
                  indicatorPadding: EdgeInsets.symmetric(vertical: 6, horizontal: 0),
                  dividerColor: Colors.transparent,
                  labelStyle: AppTextStyles.labelText.copyWith(fontWeight: FontWeight.w600),
                  unselectedLabelStyle: AppTextStyles.labelText,
                  tabs: const [
                    Tab(text: 'Overview'),
                    Tab(text: 'Products'),
                    Tab(text: 'Trends'),
                  ],
                ),
              ),
              pinned: true,
            ),
          ];
        },
        // The body contains the content for each tab.
        body: TabBarView(
          controller: _tabController,
          children: [
            _buildOverviewTab(),
            _buildProductsTab(),
            _buildTrendsTab(),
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
      padding: EdgeInsets.symmetric(vertical: AppDimensions.spacingXSmall, horizontal: AppDimensions.spacingSmall),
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
                backgroundColor: AppConstants.backgroundColor,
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
                'Total Sales ($_selectedPeriod)',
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
                      '+12.5%',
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
            'RM2,450.00',
            style: AppTextStyles.heading1.copyWith(
              fontSize: 34,
              fontWeight: FontWeight.w700,
              color: Colors.white,
            ),
          ),
          SizedBox(height: AppDimensions.spacingXSmall),
          Text(
            'vs RM2,180.00 previous period',
            style: AppTextStyles.bodyText.copyWith(
              color: Colors.white.withOpacity(0.8),
              fontSize: 11,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildOverviewTab() {
    return ListView(
      padding: EdgeInsets.all(AppDimensions.spacingSmall),
      children: [
        // _buildSalesChart(),
        // SizedBox(height: AppDimensions.spacingSmall),
        _buildRecentTransactions(),
        SizedBox(height: AppDimensions.spacingSmall),
        _buildQuickStats(),
      ],
    );
  }

  Widget _buildProductsTab() {
    return ListView(
      padding: EdgeInsets.all(AppDimensions.spacingMedium),
      children: [
        _buildTopProducts(),
        SizedBox(height: AppDimensions.spacingLarge),
        _buildCategoryBreakdown(),
      ],
    );
  }

  Widget _buildTrendsTab() {
    return ListView(
      padding: EdgeInsets.all(AppDimensions.spacingMedium),
      children: [
        _buildTrendsAnalysis(),
        SizedBox(height: AppDimensions.spacingLarge),
        _buildPredictiveInsights(),
      ],
    );
  }
  
  Widget _buildSalesChart() {
    return Container(
      height: 250,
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
                'Sales Trend',
                style: AppTextStyles.heading3.copyWith(fontSize: 18),
              ),
              // Icon(Icons.more_horiz, color: AppConstants.lightTextColor),
            ],
          ),
          SizedBox(height: AppDimensions.spacingMedium),
          Expanded(
            child: Container(
              decoration: BoxDecoration(
                color: AppConstants.backgroundColor, // Use backgroundColor for consistency
                borderRadius: BorderRadius.circular(AppConstants.getPlatformBorderRadius(context)),
              ),
              child: Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      Icons.show_chart,
                      size: 48,
                      color: AppConstants.primaryColor.withOpacity(0.5),
                    ),
                    SizedBox(height: AppDimensions.spacingSmall),
                    Text(
                      'Interactive Chart',
                      style: AppTextStyles.bodyTextBold.copyWith(
                        color: AppConstants.primaryColor,
                      ),
                    ),
                    Text(
                      'Sales trend visualization will be displayed here',
                      textAlign: TextAlign.center,
                      style: AppTextStyles.bodyText.copyWith(
                        color: AppConstants.lightTextColor,
                        fontSize: 12,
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

  Widget _buildRecentTransactions() {
    final transactions = List.generate(
      5,
      (index) => _buildTransactionItem(
        'Order #${1000 + index}',
        'RM${(15.50 + index * 5).toStringAsFixed(2)}',
        '${index + 1}h ago',
        ['Completed', 'Processing', 'Completed', 'Shipped', 'Completed'][index],
      ),
    );

    return Container(
      margin: EdgeInsets.only(bottom: AppDimensions.spacingSmall),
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
                'Recent Transactions',
                style: AppTextStyles.heading3.copyWith(fontSize: 18),
              ),
              // TextButton(
              //   onPressed: () {},
              //   child: Text(
              //     'View All',
              //     style: AppTextStyles.bodyTextLink,
              //   ),
              // ),
            ],
          ),
          SizedBox(height: AppDimensions.spacingSmall),
          ListView.separated(
            shrinkWrap: true,
            physics: NeverScrollableScrollPhysics(),
            itemCount: transactions.length,
            itemBuilder: (context, index) => transactions[index],
            separatorBuilder: (context, index) => Divider(
              height: AppDimensions.spacingSmall,
              color: Colors.grey[200],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTransactionItem(String orderId, String amount, String time, String status) {
    Color statusColor = status == 'Completed'
        ? AppConstants.successColor
        : status == 'Processing'
            ? AppConstants.warningColor
            : AppConstants.primaryColor;
    return Container(
      padding: EdgeInsets.symmetric(vertical: AppDimensions.spacingXSmall),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(orderId, style: AppTextStyles.bodyTextBold),
                SizedBox(height: 2),
                Row(
                  children: [
                    Text(time,
                        style: AppTextStyles.bodyText.copyWith(
                          color: AppConstants.lightTextColor,
                          fontSize: 12,
                        )),
                    SizedBox(width: AppDimensions.spacingSmall),
                    Container(
                      padding: EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                      decoration: BoxDecoration(
                        color: statusColor.withOpacity(0.1),
                        borderRadius: BorderRadius.circular(4),
                      ),
                      child: Text(
                        status,
                        style: AppTextStyles.labelText.copyWith(
                          color: statusColor,
                          fontSize: 10,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          Text(
            amount,
            style: AppTextStyles.bodyTextBold.copyWith(
              color: AppConstants.textColor,
              fontSize: 16,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildQuickStats() {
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
            'Quick Stats',
            style: AppTextStyles.heading3.copyWith(fontSize: 18),
          ),
          SizedBox(height: AppDimensions.spacingMedium),
          Row(
            children: [
              Expanded(child: _buildQuickStatItem('New Customers', '28', Icons.person_add_alt_1, AppConstants.primaryColor)),
              Expanded(child: _buildQuickStatItem('Conversion', '4.2%', Icons.touch_app, AppConstants.successColor)),
              Expanded(child: _buildQuickStatItem('Avg. Cart Size', '3.1', Icons.shopping_cart, AppConstants.warningColor)),
            ],
          )
        ],
      ),
    );
  }

  Widget _buildQuickStatItem(String title, String value, IconData icon, Color color) {
    return Column(
      children: [
        CircleAvatar(
          radius: 24,
          backgroundColor: color.withOpacity(0.1),
          child: Icon(icon, color: color, size: 24),
        ),
        SizedBox(height: AppDimensions.spacingSmall),
        Text(value, style: AppTextStyles.heading3.copyWith(fontSize: 18)),
        Text(
          title,
          textAlign: TextAlign.center,
          style: AppTextStyles.bodyText.copyWith(
            color: AppConstants.lightTextColor,
            fontSize: 12,
          ),
        ),
      ],
    );
  }

  Widget _buildTopProducts() {
    // Enhanced mock data with more details
    final List<Map<String, dynamic>> products = [
      {
        'name': 'Apples',
        'sales': 'RM 2,450',
        'units': 245,
        'growth': '+12.5%',
        'category': 'Fruits',
        'rank': 1,
        'icon': Icons.apple,
        'color': Colors.red,
      },
      {
        'name': 'Carrots',
        'sales': 'RM 1,890',
        'units': 189,
        'growth': '+8.3%',
        'category': 'Vegetables',
        'rank': 2,
        'icon': Icons.eco,
        'color': Colors.orange,
      },
      {
        'name': 'Avocados',
        'sales': 'RM 1,650',
        'units': 110,
        'growth': '+15.2%',
        'category': 'Fruits',
        'rank': 3,
        'icon': Icons.spa,
        'color': Colors.green,
      },
      {
        'name': 'Pineapples',
        'sales': 'RM 1,320',
        'units': 88,
        'growth': '+6.7%',
        'category': 'Fruits',
        'rank': 4,
        'icon': Icons.local_florist,
        'color': Colors.yellow[700]!,
      },
      {
        'name': 'Mixed Vegetables',
        'sales': 'RM 980',
        'units': 156,
        'growth': '+4.1%',
        'category': 'Vegetables',
        'rank': 5,
        'icon': Icons.grass,
        'color': Colors.green[600]!,
      },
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
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Top Selling Products',
                style: AppTextStyles.heading3.copyWith(fontSize: 18),
              ),
              Container(
                padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: AppConstants.successColor.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Text(
                  'Live Data',
                  style: AppTextStyles.bodyText.copyWith(
                    color: AppConstants.successColor,
                    fontSize: 10,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),
          SizedBox(height: AppDimensions.spacingMedium),
          ...products.map((product) => Column(
            children: [
              _buildEnhancedProductItem(product),
              if (product != products.last)
                Divider(height: AppDimensions.spacingMedium, color: Colors.grey[200]),
            ],
          )).toList(),
        ],
      ),
    );
  }

  Widget _buildEnhancedProductItem(Map<String, dynamic> product) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: AppDimensions.spacingXSmall),
      child: Row(
        children: [
          // Rank badge
          Container(
            width: 24,
            height: 24,
            decoration: BoxDecoration(
              color: product['rank'] <= 3 ? AppConstants.primaryColor : AppConstants.lightTextColor,
              shape: BoxShape.circle,
            ),
            child: Center(
              child: Text(
                '${product['rank']}',
                style: AppTextStyles.bodyText.copyWith(
                  color: Colors.white,
                  fontSize: 12,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
          SizedBox(width: AppDimensions.spacingSmall),
          // Product icon
          // Container(
          //   width: 30,
          //   height: 30,
          //   decoration: BoxDecoration(
          //     color: product['color'].withOpacity(0.1),
          //     borderRadius: BorderRadius.circular(AppConstants.getPlatformBorderRadius(context) - 4),
          //   ),
          //   child: Icon(
          //     product['icon'],
          //     color: product['color'],
          //     size: 24,
          //   ),
          // ),
          // SizedBox(width: AppDimensions.spacingMedium),
          // Product details
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        product['name'],
                        style: AppTextStyles.bodyTextBold,
                      ),
                    ),
                    // Container(
                    //   padding: EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                    //   decoration: BoxDecoration(
                    //     color: AppConstants.successColor.withOpacity(0.1),
                    //     borderRadius: BorderRadius.circular(8),
                    //   ),
                    //   child: Text(
                    //     product['growth'],
                    //     style: AppTextStyles.bodyText.copyWith(
                    //       color: AppConstants.successColor,
                    //       fontSize: 10,
                    //       fontWeight: FontWeight.w600,
                    //     ),
                    //   ),
                    // ),
                  ],
                ),
                SizedBox(height: 2),
                Row(
                  children: [
                    Text(
                      '${product['units']} units sold',
                      style: AppTextStyles.bodyText.copyWith(
                        color: AppConstants.lightTextColor,
                        fontSize: 12,
                      ),
                    ),
                    Text(
                      ' • ${product['category']}',
                      style: AppTextStyles.bodyText.copyWith(
                        color: AppConstants.lightTextColor,
                        fontSize: 12,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          // Sales amount
          Text(
            product['sales'],
            style: AppTextStyles.bodyTextBold.copyWith(
              color: AppConstants.primaryColor,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCategoryBreakdown() {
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
            'Sales by Category',
            style: AppTextStyles.heading3.copyWith(fontSize: 18),
          ),
          SizedBox(height: AppDimensions.spacingMedium),
          _buildCategoryBar('Main Dishes', 0.45, AppConstants.primaryColor),
          _buildCategoryBar('Beverages', 0.25, AppConstants.successColor),
          _buildCategoryBar('Snacks', 0.20, AppConstants.warningColor),
          _buildCategoryBar('Desserts', 0.10, AppConstants.errorColor),
        ],
      ),
    );
  }

  Widget _buildCategoryBar(String category, double percentage, Color color) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: AppDimensions.spacingXSmall),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(category, style: AppTextStyles.bodyText),
              Text('${(percentage * 100).toStringAsFixed(0)}%', style: AppTextStyles.bodyTextBold),
            ],
          ),
          SizedBox(height: AppDimensions.spacingXSmall),
          LinearProgressIndicator(
            value: percentage,
            backgroundColor: AppConstants.backgroundColor, // Use backgroundColor
            valueColor: AlwaysStoppedAnimation<Color>(color),
            minHeight: 8,
            borderRadius: BorderRadius.circular(4),
          ),
        ],
      ),
    );
  }

  Widget _buildTrendsAnalysis() {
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
            'Trend Analysis',
            style: AppTextStyles.heading3.copyWith(fontSize: 18),
          ),
          SizedBox(height: AppDimensions.spacingMedium),
          _buildTrendItem('Peak Hours', '12 PM - 2 PM', Icons.access_time, AppConstants.primaryColor),
          SizedBox(height: AppDimensions.spacingSmall),
          _buildTrendItem('Busiest Day', 'Friday', Icons.calendar_today, AppConstants.successColor),
          SizedBox(height: AppDimensions.spacingSmall),
          _buildTrendItem('Growing Category', 'Snacks', Icons.trending_up, AppConstants.warningColor),
        ],
      ),
    );
  }

  Widget _buildTrendItem(String title, String value, IconData icon, Color color) {
    return Row(
      children: [
        Icon(icon, color: color, size: 20),
        SizedBox(width: AppDimensions.spacingSmall),
        Text(
          '$title: ',
          style: AppTextStyles.bodyText.copyWith(color: AppConstants.lightTextColor),
        ),
        Text(value, style: AppTextStyles.bodyTextBold),
      ],
    );
  }

  Widget _buildPredictiveInsights() {
    return Container(
      padding: EdgeInsets.all(AppDimensions.spacingMedium),
      decoration: BoxDecoration(
        color: AppConstants.primaryColor.withOpacity(0.05),
        borderRadius: BorderRadius.circular(AppConstants.getPlatformBorderRadius(context)),
        border: Border.all(color: AppConstants.primaryColor.withOpacity(0.2)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(Icons.auto_awesome, color: AppConstants.primaryColor),
              SizedBox(width: AppDimensions.spacingSmall),
              Text(
                'Predictive Insights',
                style: AppTextStyles.heading3.copyWith(fontSize: 18, color: AppConstants.primaryColor),
              ),
            ],
          ),
          SizedBox(height: AppDimensions.spacingMedium),
          Text(
            'Next month\'s sales are projected to increase by 8% based on current trends.',
            style: AppTextStyles.bodyText,
          ),
          SizedBox(height: AppDimensions.spacingSmall),
          Text(
            'Consider stocking up on beverage ingredients as demand is expected to rise.',
            style: AppTextStyles.bodyText,
          ),
        ],
      ),
    );
  }

  void _showFilterOptions(BuildContext context) {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      builder: (context) => Container(
        padding: EdgeInsets.all(AppDimensions.spacingMedium),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(AppConstants.getPlatformBorderRadius(context) + 8),
            topRight: Radius.circular(AppConstants.getPlatformBorderRadius(context) + 8),
          ),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 40,
              height: 4,
              decoration: BoxDecoration(
                color: Colors.grey[300],
                borderRadius: BorderRadius.circular(2),
              ),
            ),
            SizedBox(height: AppDimensions.spacingMedium),
            Text(
              'Filter Options',
              style: AppTextStyles.heading3.copyWith(fontSize: 18),
            ),
            SizedBox(height: AppDimensions.spacingMedium),
            ListTile(
              leading: Icon(Icons.date_range, color: AppConstants.primaryColor),
              title: Text('Custom Date Range'),
              onTap: () => Navigator.pop(context),
            ),
            ListTile(
              leading: Icon(Icons.category, color: AppConstants.primaryColor),
              title: Text('Filter by Category'),
              onTap: () => Navigator.pop(context),
            ),
            ListTile(
              leading: Icon(Icons.location_on, color: AppConstants.primaryColor),
              title: Text('Filter by Location'),
              onTap: () => Navigator.pop(context),
            ),
          ],
        ),
      ),
    );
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