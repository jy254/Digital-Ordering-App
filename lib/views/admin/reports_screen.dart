import 'package:flutter/material.dart';
import 'package:vag2_app/core/constants.dart';
import 'package:vag2_app/core/text_styles.dart';
import 'package:vag2_app/core/dimensions.dart';
import 'package:vag2_app/widgets/platform_aware_widget.dart';

class ReportsScreen extends StatefulWidget {
  const ReportsScreen({Key? key}) : super(key: key);

  @override
  State<ReportsScreen> createState() => _ReportsScreenState();
}

class _ReportsScreenState extends State<ReportsScreen>
    with TickerProviderStateMixin {
  late TabController _tabController;
  String _selectedPeriod = 'This Month';

  final List<String> _periods = ['Yesterday', 'Today', 'This Week', 'This Month', 'This Year'];

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 4, vsync: this);
    _tabController.addListener(() {
      if (mounted) {
        setState(() {});
      }
    });
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor:AppConstants.surfaceColor,
      appBar: PlatformAppBar(
        title: 'Reports',
        backgroundColor: Colors.white,
        foregroundColor: AppConstants.textColor,
        actions: [
          Container(
            margin: const EdgeInsets.only(
              right: AppDimensions.spacingMedium,
              top: AppDimensions.spacingXSmall,
              bottom: AppDimensions.spacingXSmall
            ),
            padding: const EdgeInsets.symmetric(horizontal: 4,vertical: 9),
            decoration: BoxDecoration(
              color: const Color(0xFFF8F9FA),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: Colors.grey.withOpacity(0.2)),
            ),
            child: PopupMenuButton<String>(
              initialValue: _selectedPeriod,
              onSelected: (value) {
                setState(() {
                  _selectedPeriod = value;
                });
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text('Loading $_selectedPeriod data...'),
                    duration: const Duration(milliseconds: 800),
                    backgroundColor: AppConstants.primaryColor,
                  ),
                );
              },
              itemBuilder: (context) => _periods.map((period) {
                return PopupMenuItem(
                  value: period,
                  child: Row(
                    children: [
                      Icon(
                        Icons.calendar_today,
                        size: 16,
                        color: period == _selectedPeriod ? AppConstants.primaryColor : Colors.grey,
                      ),
                      const SizedBox(width: 8),
                      Text(
                        period,
                        style: AppTextStyles.bodyText.copyWith(
                          fontWeight: period == _selectedPeriod ? FontWeight.w600 : FontWeight.w500,
                          color: period == _selectedPeriod ? AppConstants.primaryColor : AppConstants.textColor,
                        ),
                      ),
                    ],
                  ),
                );
              }).toList(),
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 1),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      Icons.date_range,
                      color: AppConstants.primaryColor,
                      size: 16,
                    ),
                    const SizedBox(width: 6),
                    Text(
                      _selectedPeriod,
                      style: AppTextStyles.bodyText.copyWith(
                        fontWeight: FontWeight.w600,
                        color: AppConstants.primaryColor,
                        fontSize: 13,
                      ),
                    ),
                    const SizedBox(width: 4),
                    Icon(
                      Icons.keyboard_arrow_down,
                      color: AppConstants.primaryColor,
                      size: 16,
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
      
      body: Column(
        children: [
          const SizedBox(height: AppDimensions.spacingSmall),
          _buildSegmentedControl(),
          Expanded(
            child: TabBarView(
              controller: _tabController,
              children: [
                _buildSalesReport(),
                _buildOrdersReport(),
                _buildCustomersReport(),
                _buildDriversReport(),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSegmentedControl() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        color: const Color.fromARGB(148, 230, 229, 229),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          _buildTabItem(index: 0, text: 'Revenue'),
          _buildTabItem(index: 1, text: 'Orders'),
          _buildTabItem(index: 2, text: 'Customers'),
          _buildTabItem(index: 3, text: 'Drivers'),
        ],
      ),
    );
  }

  Widget _buildTabItem({required int index, required String text}) {
    final isSelected = _tabController.index == index;
    return Expanded(
      child: GestureDetector(
        onTap: () => _tabController.animateTo(index),
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 11),
          decoration: BoxDecoration(
            color: isSelected ? Colors.white : Colors.transparent,
            borderRadius: BorderRadius.circular(8),
            boxShadow: isSelected ? [
              BoxShadow(
                color: Colors.black.withOpacity(0.1),
                blurRadius: 4,
                offset: const Offset(0, 2),
              )
            ] : null,
          ),
          child: Text(
            text,
            textAlign: TextAlign.center,
            style: AppTextStyles.bodyText.copyWith(
              fontWeight: FontWeight.w600,
              color: isSelected ? AppConstants.primaryColor : Colors.grey[600],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildSummaryCard(String title, String value, IconData icon, Color color, String change, {String? description}) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.04),
            spreadRadius: 0,
            blurRadius: 20,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: color.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(icon, color: color, size: 22),
              ),
              const Spacer(),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 5),
                decoration: BoxDecoration(
                  color: change.startsWith('+') ? Colors.green.withOpacity(0.1) :
                         change.startsWith('-') ? Colors.red.withOpacity(0.1) : Colors.grey.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      change.startsWith('+') ? Icons.trending_up :
                      change.startsWith('-') ? Icons.trending_down : Icons.trending_flat,
                      size: 14,
                      color: change.startsWith('+') ? Colors.green :
                             change.startsWith('-') ? Colors.red : Colors.grey,
                    ),
                    const SizedBox(width: 4),
                    Text(
                      change,
                      style: AppTextStyles.bodyText.copyWith(
                        color: change.startsWith('+') ? Colors.green :
                               change.startsWith('-') ? Colors.red : Colors.grey,
                        fontWeight: FontWeight.w600,
                        fontSize: 12,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: AppDimensions.spacingXSmall),
          Text(
            value,
            style: AppTextStyles.heading1.copyWith(
              color: color,
              fontWeight: FontWeight.bold,
              fontSize: 26,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            title,
            style: AppTextStyles.bodyText.copyWith(
              color: AppConstants.textColor,
              fontSize: 14,
              fontWeight: FontWeight.w600,
            ),
          ),
          if (description != null) ...[
            const SizedBox(height: 2),
            Text(
              description,
              style: AppTextStyles.bodyText.copyWith(
                color: Colors.grey[600],
                fontSize: 11,
              ),
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildReportSection(String title, List<Widget> children, {String? subtitle, IconData? icon}) {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      padding: const EdgeInsets.all(26),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.04),
            spreadRadius: 0,
            blurRadius: 20,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              if (icon != null) ...[
                Container(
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
                const SizedBox(width: 12),
              ],
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: AppTextStyles.heading2.copyWith(
                        fontSize: 17,
                        fontWeight: FontWeight.w600,
                        color: AppConstants.textColor,
                      ),
                    ),
                    if (subtitle != null) ...[
                      const SizedBox(height: 2),
                      Text(
                        subtitle,
                        style: AppTextStyles.bodyText.copyWith(
                          color: Colors.grey[600],
                          fontSize: 13,
                        ),
                      ),
                    ],
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),
          ...children,
        ],
      ),
    );
  }

  Widget _buildSalesReport() {
    return SingleChildScrollView(
      padding: const EdgeInsets.only(bottom: AppDimensions.spacingLarge),
      child: Column(
        children: [
          const SizedBox(height: 6),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0),
            child: Column(
              children: [
                Row(
                  children: [
                    Expanded(
                      child: _buildSummaryCard(
                        'Total Revenue', 'RM12,450', Icons.attach_money,
                        Colors.green, '+12.5%',
                        description: 'vs last $_selectedPeriod',
                      ),
                    ),
                    const SizedBox(width: 14),
                    Expanded(
                      child: _buildSummaryCard(
                        'AOV', 'RM45.20', Icons.shopping_cart,

                        Colors.blue, '+8.3%',
                        description: 'per order',
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                Row(
                  children: [
                    Expanded(
                      child: _buildSummaryCard(
                        'Profit Margin', '23.4%', Icons.trending_up,
                        Colors.purple, '+2.1%',
                        description: 'gross margin',
                      ),
                    ),
                    const SizedBox(width: 14),
                    Expanded(
                      child: _buildSummaryCard(
                        'Growth Rate', '15.8%', Icons.show_chart,
                        Colors.orange, '+3.2%',
                        description: 'month over month',
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 6),
          _buildReportSection(
            'Top Performing Products',
            [
              _buildTopProductItem('Fresh Apples', '245 units sold', 'RM 1,225', '18.5%'),
              _buildTopProductItem('Organic Carrots', '189 units sold', 'RM 945', '14.3%'),
              _buildTopProductItem('Premium Bananas', '167 units sold', 'RM 835', '12.6%'),
            ],
            subtitle: 'Best selling items this $_selectedPeriod',
            icon: Icons.star,
          ),

        ],
      
      ),
      
    );
    
  }

  Widget _buildOrdersReport() {
    return SingleChildScrollView(
      padding: const EdgeInsets.only(bottom: AppDimensions.spacingLarge),
      child: Column(
        children: [
          const SizedBox(height: 6),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0),
            child: Column(
              children: [
                Row(
                  children: [
                    Expanded(
                      child: _buildSummaryCard(
                        'Total Orders', '1,247', Icons.receipt_long,
                        Colors.orange, '+15.2%',
                        description: 'orders placed',
                      ),
                    ),
                    const SizedBox(width: 14),
                    Expanded(
                      child: _buildSummaryCard(
                        'Completed Orders', '1,189', Icons.check_circle,
                        Colors.green, '+18.7%',
                        description: '95.3% success rate',
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                Row(
                  children: [
                    Expanded(
                      child: _buildSummaryCard(
                        'Pending Orders', '42', Icons.hourglass_empty,
                        Colors.amber, '-5.2%',
                        description: 'awaiting processing',
                      ),
                    ),
                    const SizedBox(width: 14),
                    Expanded(
                      child: _buildSummaryCard(
                        'Cancelled Orders', '16', Icons.cancel,
                        Colors.red, '-12.8%',
                        description: '1.3% cancellation rate',
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 6),
          _buildReportSection(
            'Order Distribution by Time',
            [
              _buildOrderBreakdownItem('Morning Rush (6AM - 12PM)', '342 orders', '27.4%', Colors.orange),
              _buildOrderBreakdownItem('Afternoon Peak (12PM - 6PM)', '456 orders', '36.6%', Colors.blue),
              _buildOrderBreakdownItem('Evening Orders (6PM - 12AM)', '449 orders', '36.0%', Colors.purple),
            ],
            subtitle: 'When customers order most',
            icon: Icons.access_time,
          ),
        ],
      ),
    );
  }

  Widget _buildCustomersReport() {
    return SingleChildScrollView(
            padding: const EdgeInsets.only(bottom: AppDimensions.spacingLarge),
      child: Column(
        children: [
          const SizedBox(height: 6),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0),
            child: Column(
              children: [
                Row(
                  children: [
                    Expanded(
                      child: _buildSummaryCard(
                        'Total Customers', '2,847', Icons.people,
                        Colors.purple, '+22.1%',
                        description: 'registered users',
                      ),
                    ),
                    const SizedBox(width: 14),

                    Expanded(
                      child: _buildSummaryCard(
                        'New Customers', '156', Icons.person_add,
                        Colors.blue, '+31.5%',
                        description: 'this $_selectedPeriod',
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                Row(
                  children: [
                    Expanded(
                      child: _buildSummaryCard(
                        'Active Customers', '1,234', Icons.favorite,
                        Colors.pink, '+8.9%',
                        description: 'made recent orders',
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: _buildSummaryCard(
                        'Cust. Retention', '78.5%', Icons.refresh,
                        Colors.teal, '+4.2%',
                        description: 'return rate',
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 6),
          _buildReportSection(
            'Top Valued Customers',
            [
              _buildTopCustomerItem('John Smith', '23 orders • VIP Customer', '\$1,245', '⭐ 4.9'),
              _buildTopCustomerItem('Sarah Johnson', '19 orders • Premium Member', '\$987', '⭐ 4.8'),
              _buildTopCustomerItem('Mike Davis', '17 orders • Regular Customer', '\$834', '⭐ 4.7'),
            ],
            subtitle: 'Customers contributing most to revenue',
            icon: Icons.diamond,
          ),
        ],
      ),
    );
  }

  Widget _buildDriversReport() {
    return SingleChildScrollView(
            padding: const EdgeInsets.only(bottom: AppDimensions.spacingLarge),

      child: Column(
        children: [
          const SizedBox(height: 6),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0),
            child: Column(
              children: [
                Row(
                  children: [
                    Expanded(
                      child: _buildSummaryCard(
                        'Active Drivers', '24', Icons.local_shipping,
                        Colors.teal, '+4.3%',
                        description: 'on duty today',
                      ),
                    ),
                    const SizedBox(width: 14),
                    Expanded(
                      child: _buildSummaryCard(
                        'Total Deliveries', '1,189', Icons.done_all,
                        Colors.green, '+12.8%',
                        description: 'completed trips',
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                Row(
                  children: [
                    Expanded(
                      child: _buildSummaryCard(
                        'Average Rating', '4.8', Icons.star,
                        Colors.amber, '+0.2',
                        description: 'customer satisfaction',
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: _buildSummaryCard(
                        'On-Time Rate', '94.2%', Icons.schedule,
                        Colors.blue, '+2.1%',
                        description: 'delivery performance',
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 6),
          _buildReportSection(
            'Top Performing Drivers',
            [
              _buildTopDriverItem('Alex Rodriguez', '89 deliveries • 4.9⭐', 'On-time: 98%', Colors.green),
              _buildTopDriverItem('Maria Garcia', '76 deliveries • 4.8⭐', 'On-time: 96%', Colors.blue),
              _buildTopDriverItem('David Wilson', '71 deliveries • 4.7⭐', 'On-time: 94%', Colors.orange),
            ],
            subtitle: 'Drivers with best performance metrics',
            icon: Icons.emoji_events,
          ),
        ],
      ),
    );
  }

  Widget _buildTopProductItem(String name, String quantity, String revenue, String percentage) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.grey[50],
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey.withOpacity(0.1)),
      ),
      child: Row(
        children: [
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: AppConstants.primaryColor.withOpacity(0.1),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(
              Icons.shopping_bag,
              color: AppConstants.primaryColor,
              size: 22,
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  name,
                  style: AppTextStyles.bodyText.copyWith(
                    fontWeight: FontWeight.w600,
                    fontSize: 15,
                  ),
                ),
                const SizedBox(height: 3),
                Text(
                  quantity,
                  style: AppTextStyles.bodyText.copyWith(
                    color: Colors.grey[600],
                    fontSize: 13,
                  ),
                ),
              ],
            ),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                revenue,
                style: AppTextStyles.bodyText.copyWith(
                  fontWeight: FontWeight.bold,
                  color: Colors.green,
                  fontSize: 16,
                ),
              ),
              const SizedBox(height: 2),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                decoration: BoxDecoration(
                  color: AppConstants.primaryColor.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text(
                  percentage,
                  style: AppTextStyles.bodyText.copyWith(
                    color: AppConstants.primaryColor,
                    fontWeight: FontWeight.w600,
                    fontSize: 11,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildOrderBreakdownItem(String timeSlot, String orders, String percentage, Color color) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: color.withOpacity(0.05),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: color.withOpacity(0.1)),
      ),
      child: Row(
        children: [
          Container(
            width: 4,
            height: 40,
            decoration: BoxDecoration(
              color: color,
              borderRadius: BorderRadius.circular(2),
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  timeSlot,
                  style: AppTextStyles.bodyText.copyWith(
                    fontWeight: FontWeight.w600,
                    fontSize: 13,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  orders,
                  style: AppTextStyles.bodyText.copyWith(
                    color: Colors.grey[600],
                    fontSize: 13,
                  ),
                ),
              ],
            ),
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
            decoration: BoxDecoration(
              color: color,
              borderRadius: BorderRadius.circular(20),
            ),
            child: Text(
              percentage,
              style: AppTextStyles.bodyText.copyWith(
                color: Colors.white,
                fontWeight: FontWeight.w600,
                fontSize: 14,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTopCustomerItem(String name, String orders, String spent, String rating) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.grey[50],
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey.withOpacity(0.1)),
      ),
      child: Row(
        children: [
          CircleAvatar(
            radius: 24,
            backgroundColor: AppConstants.primaryColor.withOpacity(0.1),
            child: Text(
              name.split(' ').map((e) => e.replaceAll(RegExp(r'[^a-zA-Z]'), '')).where((e) => e.isNotEmpty).map((e) => e[0]).join(),
              style: AppTextStyles.bodyText.copyWith(
                color: AppConstants.primaryColor,
                fontWeight: FontWeight.bold,
                fontSize: 16,
              ),
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  name,
                  style: AppTextStyles.bodyText.copyWith(
                    fontWeight: FontWeight.w600,
                    fontSize: 15,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  orders,
                  style: AppTextStyles.bodyText.copyWith(
                    color: Colors.grey[600],
                    fontSize: 13,
                  ),
                ),
              ],
            ),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                spent,
                style: AppTextStyles.bodyText.copyWith(
                  fontWeight: FontWeight.bold,
                  color: Colors.green,
                  fontSize: 16,
                ),
              ),
              const SizedBox(height: 2),
              Text(
                rating,
                style: AppTextStyles.bodyText.copyWith(
                  color: Colors.amber[700],
                  fontWeight: FontWeight.w600,
                  fontSize: 12,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildTopDriverItem(String name, String deliveries, String performance, Color color) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: color.withOpacity(0.05),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: color.withOpacity(0.1)),
      ),
      child: Row(
        children: [
          Container(
            width: 48,
            height: 48,
            decoration: BoxDecoration(
              color: color.withOpacity(0.1),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(
              Icons.local_shipping,
              color: color,
              size: 24,
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  name,
                  style: AppTextStyles.bodyText.copyWith(
                    fontWeight: FontWeight.w600,
                    fontSize: 15,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  deliveries,
                  style: AppTextStyles.bodyText.copyWith(
                    color: Colors.grey[600],
                    fontSize: 13,
                  ),
                ),
              ],
            ),
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            decoration: BoxDecoration(
              color: color,
              borderRadius: BorderRadius.circular(20),
            ),
            child: Text(
              performance,
              style: AppTextStyles.bodyText.copyWith(
                color: Colors.white,
                fontWeight: FontWeight.w600,
                fontSize: 12,
              ),
            ),
          ),
        ],
      ),
    );
  }
}