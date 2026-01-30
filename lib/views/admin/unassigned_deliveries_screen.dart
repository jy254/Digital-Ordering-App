import 'package:flutter/material.dart';
import 'package:vag2_app/core/constants.dart';
import 'package:vag2_app/core/dimensions.dart';
import 'package:vag2_app/core/text_styles.dart';
import 'package:vag2_app/widgets/platform_aware_widget.dart';
import 'package:vag2_app/models/order.dart';

class UnassignedDeliveriesScreen extends StatefulWidget {
  const UnassignedDeliveriesScreen({super.key});

  @override
  State<UnassignedDeliveriesScreen> createState() => _UnassignedDeliveriesScreenState();
}

class _UnassignedDeliveriesScreenState extends State<UnassignedDeliveriesScreen> {
  final List<Map<String, dynamic>> _unassignedDeliveries = [
    {
      'orderId': '#ORD-1001',
      'customerName': 'John Smith',
      'address': '123 Main Street, Downtown',
      'orderTime': DateTime.now().subtract(const Duration(hours: 2)),
      'priority': 'High',
      'totalAmount': 45.99,
      'items': 3,
      'phone': '+1234567890',
    },
    {
      'orderId': '#ORD-1002',
      'customerName': 'Sarah Johnson',
      'address': '456 Oak Avenue, Suburbs',
      'orderTime': DateTime.now().subtract(const Duration(hours: 1, minutes: 30)),
      'priority': 'Medium',
      'totalAmount': 32.50,
      'items': 2,
      'phone': '+1234567891',
    },
    {
      'orderId': '#ORD-1003',
      'customerName': 'Mike Wilson',
      'address': '789 Pine Road, Industrial Area',
      'orderTime': DateTime.now().subtract(const Duration(minutes: 45)),
      'priority': 'High',
      'totalAmount': 78.25,
      'items': 5,
      'phone': '+1234567892',
    },
    {
      'orderId': '#ORD-1004',
      'customerName': 'Emily Davis',
      'address': '321 Elm Street, City Center',
      'orderTime': DateTime.now().subtract(const Duration(minutes: 20)),
      'priority': 'Low',
      'totalAmount': 25.75,
      'items': 1,
      'phone': '+1234567893',
    },
    {
      'orderId': '#ORD-1005',
      'customerName': 'Robert Brown',
      'address': '654 Maple Drive, Residential',
      'orderTime': DateTime.now().subtract(const Duration(hours: 3)),
      'priority': 'High',
      'totalAmount': 56.40,
      'items': 4,
      'phone': '+1234567894',
    },
  ];

  final List<String> _availableDrivers = [
    'John Driver',
    'Mike Courier',
    'Sarah Express',
    'Tom Delivery',
    'Lisa Transport',
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppConstants.backgroundColor,
      appBar: PlatformAppBar(
        title: 'Unassigned Deliveries',
        backgroundColor: AppConstants.backgroundColor,
        foregroundColor: AppConstants.textColor,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: Column(
        children: [
          // Header with count and actions
          Container(
            padding: const EdgeInsets.all(AppDimensions.spacingMedium),
            color: Colors.white,
            child: Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        '${_unassignedDeliveries.length} Unassigned Orders',
                        style: AppTextStyles.heading3,
                      ),
                      const SizedBox(height: 4),
                      Text(
                        'Requires immediate attention',
                        style: AppTextStyles.bodyText.copyWith(
                          color: AppConstants.errorColor,
                        ),
                      ),
                    ],
                  ),
                ),
                ElevatedButton(
                  onPressed: _autoAssignAll,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppConstants.primaryColor,
                    foregroundColor: Colors.white,
                  ),
                  child: const Text('Auto Assign All'),
                ),
              ],
            ),
          ),
          
          // Deliveries list
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.all(AppDimensions.spacingMedium),
              itemCount: _unassignedDeliveries.length,
              itemBuilder: (context, index) {
                final delivery = _unassignedDeliveries[index];
                return _buildDeliveryCard(delivery, index);
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDeliveryCard(Map<String, dynamic> delivery, int index) {
    final priorityColor = _getPriorityColor(delivery['priority']);
    final timeAgo = _getTimeAgo(delivery['orderTime']);
    
    return Container(
      margin: const EdgeInsets.only(bottom: AppDimensions.spacingMedium),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(AppConstants.getPlatformBorderRadius(context)),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.1),
            spreadRadius: 1,
            blurRadius: 5,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(AppDimensions.spacingMedium),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Header row
                Row(
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            delivery['orderId'],
                            style: AppTextStyles.bodyTextBold,
                          ),
                          const SizedBox(height: 2),
                          Text(
                            delivery['customerName'],
                            style: AppTextStyles.bodyText.copyWith(
                              color: AppConstants.lightTextColor,
                            ),
                          ),
                        ],
                      ),
                    ),
                    
                  ],
                ),
                
                const SizedBox(height: AppDimensions.spacingSmall),
                
                // Address
                Row(
                  children: [
                    Icon(
                      Icons.location_on_outlined,
                      size: 16,
                      color: AppConstants.lightTextColor,
                    ),
                    const SizedBox(width: 4),
                    Expanded(
                      child: Text(
                        delivery['address'],
                        style: AppTextStyles.bodyText.copyWith(
                          color: AppConstants.lightTextColor,
                        ),
                      ),
                    ),
                  ],
                ),
                
                const SizedBox(height: AppDimensions.spacingSmall),
                
                // Order details
                Row(
                  children: [
                    Icon(
                      Icons.access_time,
                      size: 16,
                      color: AppConstants.lightTextColor,
                    ),
                    const SizedBox(width: 4),
                    Text(
                      timeAgo,
                      style: AppTextStyles.bodyText.copyWith(
                        color: AppConstants.lightTextColor,
                      ),
                    ),
                    const SizedBox(width: 16),
                    Icon(
                      Icons.shopping_bag_outlined,
                      size: 16,
                      color: AppConstants.lightTextColor,
                    ),
                    const SizedBox(width: 4),
                    Text(
                      '${delivery['items']} items',
                      style: AppTextStyles.bodyText.copyWith(
                        color: AppConstants.lightTextColor,
                      ),
                    ),
                    const Spacer(),
                    Text(
                      'RM${delivery['totalAmount'].toStringAsFixed(2)}',
                      style: AppTextStyles.bodyTextBold.copyWith(
                        color: AppConstants.primaryColor,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          
          // Action buttons
          Container(
            padding: const EdgeInsets.all(AppDimensions.spacingMedium),
            decoration: BoxDecoration(
              color: AppConstants.surfaceColor,
              borderRadius: const BorderRadius.only(
                bottomLeft: Radius.circular(12),
                bottomRight: Radius.circular(12),
              ),
            ),
            child: Row(
              children: [
                Expanded(
                  child: OutlinedButton.icon(
                    onPressed: () => _showAssignDriverDialog(delivery),
                    // icon: const Icon(Icons.person_add, size: 16),
                    label: const Text('Assign'),
                    style: OutlinedButton.styleFrom(
                      foregroundColor: AppConstants.primaryColor,
                      side: BorderSide(color: AppConstants.primaryColor),
                    ),
                  ),
                ),
                const SizedBox(width: AppDimensions.spacingSmall),
                Expanded(
                  child: ElevatedButton.icon(
                    onPressed: () => _viewOrderDetails(delivery),
                    // icon: const Icon(Icons.visibility, size: 16),
                    label: const Text('View Details'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppConstants.primaryColor,
                      foregroundColor: Colors.white,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Color _getPriorityColor(String priority) {
    switch (priority.toLowerCase()) {
      case 'high':
        return AppConstants.errorColor;
      case 'medium':
        return AppConstants.warningColor;
      case 'low':
        return AppConstants.successColor;
      default:
        return AppConstants.lightTextColor;
    }
  }

  String _getTimeAgo(DateTime orderTime) {
    final now = DateTime.now();
    final difference = now.difference(orderTime);
    
    if (difference.inHours > 0) {
      return '${difference.inHours}h ${difference.inMinutes % 60}m ago';
    } else {
      return '${difference.inMinutes}m ago';
    }
  }

  void _showAssignDriverDialog(Map<String, dynamic> delivery) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Assign Driver to ${delivery['orderId']}'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              'Select a driver for this delivery:',
              style: AppTextStyles.bodyText,
            ),
            const SizedBox(height: AppDimensions.spacingMedium),
            ..._availableDrivers.map((driver) => ListTile(
              leading: CircleAvatar(
                backgroundColor: AppConstants.primaryColor.withOpacity(0.1),
                child: Icon(
                  Icons.person,
                  color: AppConstants.primaryColor,
                ),
              ),
              title: Text(driver),
              subtitle: const Text('Available'),
              onTap: () {
                Navigator.pop(context);
                _assignDriver(delivery, driver);
              },
            )),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
        ],
      ),
    );
  }

  void _assignDriver(Map<String, dynamic> delivery, String driver) {
    setState(() {
      _unassignedDeliveries.removeWhere((d) => d['orderId'] == delivery['orderId']);
    });
    
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('${delivery['orderId']} assigned to $driver'),
        backgroundColor: AppConstants.successColor,
      ),
    );
  }

  void _autoAssignAll() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Auto Assign All Deliveries'),
        content: Text(
          'This will automatically assign all ${_unassignedDeliveries.length} deliveries to available drivers based on location and capacity.',
          style: AppTextStyles.bodyText,
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
              _performAutoAssignment();
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: AppConstants.primaryColor,
            ),
            child: const Text('Confirm'),
          ),
        ],
      ),
    );
  }

  void _performAutoAssignment() {
    final count = _unassignedDeliveries.length;
    setState(() {
      _unassignedDeliveries.clear();
    });
    
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('$count deliveries auto-assigned successfully'),
        backgroundColor: AppConstants.successColor,
      ),
    );
  }

  void _viewOrderDetails(Map<String, dynamic> delivery) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(delivery['orderId']),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildDetailRow('Customer', delivery['customerName']),
            _buildDetailRow('Phone', delivery['phone']),
            _buildDetailRow('Address', delivery['address']),
            _buildDetailRow('Items', '${delivery['items']} items'),
            _buildDetailRow('Total', 'RM${delivery['totalAmount'].toStringAsFixed(2)}'),
            _buildDetailRow('Priority', delivery['priority']),
            _buildDetailRow('Order Time', _formatDateTime(delivery['orderTime'])),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Close'),
          ),
        ],
      ),
    );
  }

  Widget _buildDetailRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 80,
            child: Text(
              '$label:',
              style: AppTextStyles.bodyText.copyWith(
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
          Expanded(
            child: Text(
              value,
              style: AppTextStyles.bodyText,
            ),
          ),
        ],
      ),
    );
  }

  String _formatDateTime(DateTime dateTime) {
    return '${dateTime.day}/${dateTime.month}/${dateTime.year} ${dateTime.hour.toString().padLeft(2, '0')}:${dateTime.minute.toString().padLeft(2, '0')}';
  }
}