import 'package:flutter/material.dart';
import 'package:vag2_app/core/constants.dart';
import 'package:vag2_app/core/text_styles.dart';
import 'package:vag2_app/core/dimensions.dart';
import 'package:vag2_app/widgets/platform_aware_widget.dart';

class DriverPerformanceScreen extends StatefulWidget {
  const DriverPerformanceScreen({Key? key}) : super(key: key);

  @override
  State<DriverPerformanceScreen> createState() => _DriverPerformanceScreenState();
}

class _DriverPerformanceScreenState extends State<DriverPerformanceScreen> {
  String _searchQuery = '';
  String _selectedPeriod = 'This Month';
  String _sortBy = 'Rating';

  // Mock performance data
  final List<Map<String, dynamic>> _driverPerformance = [
    {
      'name': 'John Smith',
      'rating': 4.8,
      'totalDeliveries': 245,
      'completedDeliveries': 240,
      'onTimeDeliveries': 230,
      'averageDeliveryTime': '28 min',
      'earnings': 3250.0,
      'hoursWorked': 180,
      'customerComplaints': 2,
    },
    {
      'id': '2',
      'name': 'Sarah Johnson',
      'rating': 4.9,
      'totalDeliveries': 203,
      'completedDeliveries': 201,
      'cancelledDeliveries': 2,
      'averageDeliveryTime': '25 min',
      'onTimeDeliveries': 195,
      'lateDeliveries': 6,
      'customerComplaints': 1,
      'earnings': 3045.75,
      'hoursWorked': 172,
    },
    {
      'id': '3',
      'name': 'Mike Wilson',
      'rating': 4.7,
      'totalDeliveries': 134,
      'completedDeliveries': 128,
      'cancelledDeliveries': 6,
      'averageDeliveryTime': '32 min',
      'onTimeDeliveries': 120,
      'lateDeliveries': 8,
      'customerComplaints': 4,
      'earnings': 1980.25,
      'hoursWorked': 156,
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppConstants.surfaceColor,
      appBar: PlatformAppBar(
        title: 'Driver Performance',
        backgroundColor: Colors.white,
        foregroundColor: AppConstants.textColor,
      ),
      // REFINED: Wrapped in SingleChildScrollView to prevent overflow
      body: SingleChildScrollView(
        child: Column(
          children: [
            // _buildFiltersSection(),
            _buildPerformanceOverview(),
            // REFINED: Removed Expanded and used shrinkWrap/physics in ListView
            _buildDriversList(),
          ],
        ),
      ),
    );
  }

  Widget _buildFiltersSection() {
    return Container(
      // REFINED: Standardized margin for consistent spacing.
      margin: const EdgeInsets.fromLTRB(16, 16, 16, 8),
      padding: const EdgeInsets.all(16), // REFINED: Slightly reduced padding
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.04),
            blurRadius: 20,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Search Bar
          Container(
            decoration: BoxDecoration(
              color: AppConstants.surfaceColor,
              borderRadius: BorderRadius.circular(16),
            ),
            child: TextField(
              decoration: InputDecoration(
                hintText: 'Search drivers...',
                hintStyle: AppTextStyles.bodyText.copyWith(
                  color: Colors.grey[500],
                ),
                prefixIcon: Icon(
                  Icons.search,
                  color: Colors.grey[500],
                  size: 20,
                ),
                border: InputBorder.none,
                contentPadding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 14, // REFINED: Adjusted for better balance
                ),
              ),
              onChanged: (value) {
                setState(() {
                  _searchQuery = value;
                });
              },
            ),
          ),
          const SizedBox(height: 16),
          // Filter Dropdowns
          Row(
            children: [
              Expanded(
                child: _buildFilterDropdown(
                  label: 'Time Period',
                  value: _selectedPeriod,
                  items: ['This Week', 'This Month', 'Last 3 Months', 'This Year'],
                  onChanged: (value) {
                    setState(() {
                      _selectedPeriod = value!;
                    });
                  },
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: _buildFilterDropdown(
                  label: 'Sort By',
                  value: _sortBy,
                  items: ['Rating', 'Deliveries', 'Earnings', 'On-Time %'],
                  onChanged: (value) {
                    setState(() {
                      _sortBy = value!;
                    });
                  },
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildFilterDropdown({
    required String label,
    required String value,
    required List<String> items,
    required Function(String?) onChanged,
  }) {
    return Container(
      decoration: BoxDecoration(
        color:AppConstants.surfaceColor,
        borderRadius: BorderRadius.circular(14),
      ),
      child: DropdownButtonFormField<String>(
        value: value,
        style: AppTextStyles.bodyText.copyWith(fontSize: 14),
        decoration: InputDecoration(
          labelText: label,
          labelStyle: AppTextStyles.bodyText.copyWith(
            fontSize: 13,
            color: Colors.grey[600],
          ),
          border: InputBorder.none,
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 18,
            vertical: 8,
          ),
        ),
        items: items.map((String item) {
          return DropdownMenuItem<String>(
            value: item,
            child: Text(item),
          );
        }).toList(),
        onChanged: onChanged,
        icon: const Padding(
          padding: EdgeInsets.only(right: 3),
          child: Icon(
            Icons.keyboard_arrow_down,
            color: Color.fromARGB(255, 180, 180, 180),
            size: 18,
          ),
        ),
        iconSize: 20,
        isExpanded: true,
        dropdownColor: Colors.white,
        menuMaxHeight: 200,
      ),
    );
  }

  Widget _buildPerformanceOverview() {
    final data = [
      {'title': 'Total Drivers', 'value': '${_driverPerformance.length}', 'icon': Icons.people, 'color': AppConstants.primaryColor,},
      {'title': 'Avg Rating', 'value': '${(_driverPerformance.map((d) => d['rating'] as double).reduce((a, b) => a + b) / _driverPerformance.length).toStringAsFixed(1)}', 'icon': Icons.star, 'color': Colors.amber,},
      {'title': 'Total Deliveries', 'value': '${_driverPerformance.map((d) => d['totalDeliveries'] as int).reduce((a, b) => a + b)}', 'icon': Icons.local_shipping, 'color': Colors.green,},
      {'title': 'Total Earnings', 'value': '\$${_driverPerformance.map((d) => d['earnings'] as double).reduce((a, b) => a + b).toStringAsFixed(0)}', 'icon': Icons.attach_money, 'color': Colors.orange,},
    ];

    return Container(
      // REFINED: Standardized margins
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      child: LayoutBuilder(
        builder: (context, constraints) {
          int crossAxisCount = (constraints.maxWidth > 600) ? 4 : 2;

          return GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: data.length,
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: crossAxisCount,
              crossAxisSpacing: 12,
              mainAxisSpacing: 12,
              // REFINED: Adjusted aspect ratio for a more balanced card shape
              childAspectRatio: (crossAxisCount == 4) ? 2.2 : 1.8,
            ),
            itemBuilder: (context, index) {
              final item = data[index];
              return _buildOverviewCard(
                item['title'] as String,
                item['value'] as String,
                item['icon'] as IconData,
                item['color'] as Color,
              );
            },
          );
        },
      ),
    );
  }

  Widget _buildOverviewCard(String title, String value, IconData icon, Color color) {
    return Container(
      // REFINED: More balanced padding. Removed redundant outer margin.
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.06),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        children: [
          Container(
            width: 32,
            height: 32,
            decoration: BoxDecoration(
              color: color.withOpacity(0.15),
              shape: BoxShape.circle,
            ),
            child: Icon(icon, color: color, size: 18),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  value,
                  style: AppTextStyles.heading3.copyWith(
                    color: color,
                    fontWeight: FontWeight.bold,
                    fontSize: 18, // REFINED: Adjusted font size
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  title,
                  style: AppTextStyles.bodyText.copyWith(
                    color: Colors.grey[600],
                    fontSize: 13, // REFINED: Adjusted font size
                    height: 1.2,
                  ),
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }


  Widget _buildDriversList() {
    return ListView.builder(
      // REFINED: Added shrinkWrap and physics for use in SingleChildScrollView
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      // REFINED: Adjusted padding for better alignment
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 16),
      itemCount: _driverPerformance.length,
      itemBuilder: (context, index) {
        final driver = _driverPerformance[index];
        return _buildDriverPerformanceCard(driver);
      },
    );
  }

  Widget _buildDriverPerformanceCard(Map<String, dynamic> driver) {
    double completionRate = (driver['completedDeliveries'] / driver['totalDeliveries']) * 100;
    double onTimeRate = (driver['onTimeDeliveries'] / driver['completedDeliveries']) * 100;

    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.04), blurRadius: 20, offset: const Offset(0, 4))],
      ),
      child: Theme(
        data: Theme.of(context).copyWith(dividerColor: Colors.transparent),
        child: ExpansionTile(
          tilePadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
          childrenPadding: const EdgeInsets.fromLTRB(20, 0, 20, 20),
          leading: Container(
            width: 50,
            height: 50,
            decoration: BoxDecoration(color: AppConstants.primaryColor.withOpacity(0.15), shape: BoxShape.circle),
            child: Center(
              child: Text(driver['name'][0], style: AppTextStyles.bodyText.copyWith(color: AppConstants.primaryColor, fontWeight: FontWeight.bold, fontSize: 18)),
            ),
          ),
          title: Text(driver['name'], style: AppTextStyles.bodyText.copyWith(fontWeight: FontWeight.bold, fontSize: 16)),
          subtitle: Row(
            children: [
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(color: Colors.amber.withOpacity(0.1), borderRadius: BorderRadius.circular(12)),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(Icons.star, color: Colors.amber, size: 14),
                    const SizedBox(width: 4),
                    Text(' ${driver['rating']}', style: AppTextStyles.bodyText.copyWith(fontSize: 12, fontWeight: FontWeight.w600, color: Colors.amber[700])),
                  ],
                ),
              ),
              const SizedBox(width: 12),
              Text('${driver['totalDeliveries']} deliveries', style: AppTextStyles.bodyText.copyWith(color: Colors.grey[600], fontSize: 14)),
            ],
          ),
          children: [
            GridView(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 12,
                mainAxisSpacing: 12,
                childAspectRatio: 2.2,
              ),
              children: [
                _buildMetricItem('Completion', '${completionRate.toStringAsFixed(1)}%', Icons.check_circle_outline, Colors.green),
                _buildMetricItem('On-Time', '${onTimeRate.toStringAsFixed(1)}%', Icons.access_time_filled, Colors.blue),
                _buildMetricItem('Avg Time', driver['averageDeliveryTime'], Icons.timer_outlined, Colors.orange),
                _buildMetricItem('Earnings', '\$${driver['earnings'].toStringAsFixed(0)}', Icons.attach_money, AppConstants.primaryColor),
                _buildMetricItem('Hours', '${driver['hoursWorked']}h', Icons.schedule_outlined, Colors.purple),
                _buildMetricItem('Complaints', '${driver['customerComplaints']}', Icons.report_problem_outlined, Colors.red),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildMetricItem(String label, String value, IconData icon, Color color) {
    // REFINED: Using a Row for a more compact and horizontal layout
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: color.withOpacity(0.08),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, color: color, size: 20),
          const SizedBox(width: 8),
          Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                value,
                style: AppTextStyles.bodyText.copyWith(
                  fontWeight: FontWeight.bold,
                  color: color,
                  fontSize: 15,
                ),
              ),
              Text(
                label,
                style: AppTextStyles.bodyText.copyWith(
                  color: Colors.grey[700],
                  fontSize: 12,
                ),
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ],
      ),
    );
  }
}