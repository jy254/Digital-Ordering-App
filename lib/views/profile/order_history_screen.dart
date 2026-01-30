import 'package:flutter/material.dart';
import 'package:vag2_app/core/constants.dart';
import 'package:vag2_app/core/dimensions.dart';
import 'package:vag2_app/core/text_styles.dart';
import 'package:vag2_app/widgets/platform_aware_widget.dart';
import 'package:vag2_app/services/navigation_service.dart'; // Add this import

class OrderHistoryScreen extends StatelessWidget {
  const OrderHistoryScreen({super.key});

  final List<Map<String, dynamic>> _orders = const [
    {
      'id': '#ORD-001',
      'date': '2024-01-15',
      'status': 'Delivered',
      'total': 45.99,
      'items': 3,
    },
    {
      'id': '#ORD-002',
      'date': '2024-01-10',
      'status': 'In Transit',
      'total': 32.50,
      'items': 2,
    },
    {
      'id': '#ORD-003',
      'date': '2024-01-05',
      'status': 'Delivered',
      'total': 78.25,
      'items': 5,
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppConstants.getSurfaceColor(context),
      appBar: PlatformAppBar(
        title: 'Order History',
        backgroundColor: AppConstants.getBackgroundColor(context),
      ),
      body: ListView.builder(
        padding: EdgeInsets.all(AppDimensions.spacingMedium),
        itemCount: _orders.length,
        itemBuilder: (context, index) {
          final order = _orders[index];
          return _buildOrderCard(context, order);
        },
      ),
    );
  }

  Widget _buildOrderCard(BuildContext context, Map<String, dynamic> order) {
    Color statusColor;
    switch (order['status']) {
      case 'Delivered':
        statusColor = Colors.green;
        break;
      case 'In Transit':
        statusColor = Colors.orange;
        break;
      case 'Cancelled':
        statusColor = Colors.red;
        break;
      default:
        statusColor = AppConstants.getTextSecondaryColor(context);
    }

    return Container(
      margin: EdgeInsets.only(bottom: AppDimensions.spacingMedium),
      decoration: BoxDecoration(
        color: AppConstants.getBackgroundColor(context),
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Padding(
        padding: EdgeInsets.all(AppDimensions.spacingMedium),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  order['id'],
                  style: AppTextStyles.labelText.copyWith(
                                        color : AppConstants.getTextColor(context)
,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                  decoration: BoxDecoration(
                    color: statusColor.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Text(
                    order['status'],
                    style: AppTextStyles.bodyText.copyWith(
                      color: statusColor,
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ],
            ),
            SizedBox(height: AppDimensions.spacingSmall),
            Text(
              'Date: ${order['date']}',
              style: AppTextStyles.bodyText.copyWith(
                color: AppConstants.getTextSecondaryColor(context),
              ),
            ),
            Text(
              '${order['items']} items',
              style: AppTextStyles.bodyText.copyWith(
                color: AppConstants.getTextSecondaryColor(context),
              ),
            ),
            SizedBox(height: AppDimensions.spacingSmall),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Total: \$${order['total']}',
                  style: AppTextStyles.labelText.copyWith(
                    color: AppConstants.primaryColor,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                Row(
                  children: [
                    TextButton(
                      onPressed: () {
                        // Navigate to order details for view details
                        NavigationService().navigateToOrderDetails(
                          orderId: order['id'],
                        );
                      },
                      child: Text(
                        'View Details',
                        style: AppTextStyles.bodyText.copyWith(
                          color: AppConstants.primaryColor,
                        ),
                      ),
                    ),
                    if (order['status'] == 'In Transit')
                      TextButton(
                        onPressed: () {
                          // Navigate to order tracking for tracking
                          NavigationService().navigateToOrderTracking(
                            orderId: order['id'],
                          );
                        },
                        child: Text(
                          'Track',
                          style: AppTextStyles.bodyText.copyWith(
                            color: AppConstants.primaryColor,
                          ),
                        ),
                      ),
                  ],
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}