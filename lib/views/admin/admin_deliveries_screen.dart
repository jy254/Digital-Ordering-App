import 'package:flutter/material.dart';
import 'package:vag2_app/core/constants.dart';
import 'package:vag2_app/core/dimensions.dart';
import 'package:vag2_app/core/text_styles.dart';
import 'package:vag2_app/services/navigation_service.dart';
import 'package:vag2_app/widgets/platform_aware_widget.dart'; // Add this import
import 'package:vag2_app/widgets/admin_bottom_nav_bar.dart';
import 'package:vag2_app/core/responsive_helper.dart';

class AdminDeliveriesScreen extends StatefulWidget {
  const AdminDeliveriesScreen({super.key});

  @override
  State<AdminDeliveriesScreen> createState() => _AdminDeliveriesScreenState();
}

class _AdminDeliveriesScreenState extends State<AdminDeliveriesScreen> with TickerProviderStateMixin {
  int _currentIndex = 2;
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 4, vsync: this);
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
        title: 'Deliveries',
        backgroundColor: AppConstants.backgroundColor,
        foregroundColor: AppConstants.textColor,
        automaticallyImplyLeading: false,
      ),
      body: Column(
        children: [
          Container(
            decoration: const BoxDecoration(
              color: Colors.white,
              border: Border(
                bottom: BorderSide(
                  color: Color(0xFFE5E5EA),
                  width: 0.5,
                ),
              ),
            ),
            child: TabBar(
              controller: _tabController,
              dividerColor: Colors.transparent,
              labelColor: AppConstants.primaryColor,
              unselectedLabelColor: AppConstants.lightTextColor,
              indicatorColor: AppConstants.primaryColor,
              indicatorWeight: 2,
              labelStyle: const TextStyle(
                fontWeight: FontWeight.w600,
                fontSize: 15,
              ),
              unselectedLabelStyle: const TextStyle(
                fontWeight: FontWeight.w500,
                fontSize: 15,
              ),
              tabs: const [
                Tab(text: 'Routes'),
                Tab(text: 'Assign'),
                Tab(text: 'Live Ops'),
                Tab(text: 'Drivers'),
              ],
            ),
          ),
          
          // Content
          Expanded(
            child: TabBarView(
              controller: _tabController,
              children: [
                _buildRoutesTab(),
                _buildAssignmentsTab(),
                _buildLiveOpsTab(),
                _buildDriversTab(),
              ],
            ),
          ),
        ],
      ),
      bottomNavigationBar: AdminBottomNavBar(
        currentIndex: _currentIndex,
        onTap: (index) => setState(() => _currentIndex = index),
      ),
    );
  }

  Widget _buildRoutesTab() {
    return ListView(
      padding: EdgeInsets.only(top:AppDimensions.spacingSmall, left: AppDimensions.spacingXSmall, right: AppDimensions.spacingXSmall),
      children: [
        _buildRouteCard('Route A - Downtown', '8 deliveries', 'Active', AppConstants.successColor),
        _buildRouteCard('Route B - Suburbs', '12 deliveries', 'Planning', AppConstants.warningColor),
        _buildRouteCard('Route C - Industrial', '5 deliveries', 'Completed', AppConstants.lightTextColor),
      ],
    );
  }

  Widget _buildAssignmentsTab() {
    return ListView(
      padding: EdgeInsets.only(top:AppDimensions.spacingSmall, left: AppDimensions.spacingXSmall, right: AppDimensions.spacingXSmall),
      children: [
        _buildAssignmentCard('John Driver', 'Route A', '8/8 deliveries', AppConstants.successColor),
        _buildAssignmentCard('Mike Courier', 'Route B', '5/12 deliveries', AppConstants.primaryColor),
        _buildAssignmentCard('Sarah Express', 'Unassigned', '0 deliveries', AppConstants.lightTextColor),
      ],
    );
  }

  Widget _buildLiveOpsTab() {
    return ListView(
      padding: EdgeInsets.only(top:AppDimensions.spacingSmall, left: AppDimensions.spacingXSmall, right: AppDimensions.spacingXSmall),
      children: [
        _buildLiveOpCard('ORD001', 'In Transit', 'ETA: 15 min', AppConstants.primaryColor),
        _buildLiveOpCard('ORD002', 'Delivered', 'Completed', AppConstants.successColor),
        _buildLiveOpCard('ORD003', 'Failed Delivery', 'Customer not home', AppConstants.errorColor),
      ],
    );
  }

  Widget _buildDriversTab() {
    return ListView(
      padding: EdgeInsets.only(top:AppDimensions.spacingSmall, left: AppDimensions.spacingMedium, right: AppDimensions.spacingMedium),
      children: [
        _buildDriverCard('John Driver', 'Available', '4.8 ⭐', AppConstants.successColor),
        _buildDriverCard('Mike Courier', 'On Delivery', '4.6 ⭐', AppConstants.primaryColor),
        _buildDriverCard('Sarah Express', 'Off Duty', '4.9 ⭐', AppConstants.lightTextColor),
      ],
    );
  }

  Widget _buildRouteCard(String title, String subtitle, String status, Color statusColor) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.06),
            spreadRadius: 0,
            blurRadius: 16,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(16),
          onTap: () => _showRouteDetails(title, subtitle, status),
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Row(
              children: [
                Container(
                  width: 50,
                  height: 50,
                  decoration: BoxDecoration(
                    color: AppConstants.primaryColor.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: Icon(
                    Icons.route,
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
                        title,
                        style: AppTextStyles.bodyTextBold.copyWith(
                          fontSize: 16,
                          color: AppConstants.textColor,
                        ),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        subtitle,
                        style: AppTextStyles.bodyText.copyWith(
                          color: AppConstants.lightTextColor,
                          fontSize: 14,
                        ),
                      ),
                    ],
                  ),
                ),
                // Container(
                //   padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                //   decoration: BoxDecoration(
                //     color: statusColor.withOpacity(0.1),
                //     borderRadius: BorderRadius.circular(20),
                //   ),
                //   child: Text(
                //     status,
                //     style: AppTextStyles.bodyText.copyWith(
                //       color: statusColor,
                //       fontSize: 12,
                //       fontWeight: FontWeight.w600,
                //     ),
                //   ),
                // ),
                // const SizedBox(width: 12),
                
                 Icon(
                    Icons.arrow_forward_ios,
                    size: 16,
                    color: AppConstants.lightTextColor,
                  ),
                
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildAssignmentCard(String driver, String route, String progress, Color statusColor) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.06),
            spreadRadius: 0,
            blurRadius: 16,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(16),
          onTap: () => _showDriverDeliveryDetails(driver, route, progress),
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Row(
              children: [
                Container(
                  width: 50,
                  height: 50,
                  decoration: BoxDecoration(
                    color: statusColor.withOpacity(0.1),
                    shape: BoxShape.circle,
                  ),
                  child: Icon(
                    Icons.person,
                    color: statusColor,
                    size: 22,
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        driver,
                        style: AppTextStyles.bodyTextBold.copyWith(
                          fontSize: 15,
                          color: AppConstants.textColor,
                        ),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        route,
                        style: AppTextStyles.bodyText.copyWith(
                          color: AppConstants.lightTextColor,
                          fontSize: 14,
                        ),
                      ),
                    ],
                  ),
                ),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                  decoration: BoxDecoration(
                    color: statusColor.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(
                    progress,
                    style: AppTextStyles.bodyText.copyWith(
                      color: statusColor,
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                // Container(
                //   width: 32,
                //   height: 32,
                //   decoration: BoxDecoration(
                //     color: Colors.grey.withOpacity(0.08),
                //     borderRadius: BorderRadius.circular(8),
                //   ),
                 Icon(
                    Icons.arrow_forward_ios,
                    size: 16,
                    color: AppConstants.lightTextColor,
                  ),
                
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildLiveOpCard(String orderId, String status, String info, Color statusColor) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.06),
            spreadRadius: 0,
            blurRadius: 16,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(16),
          onTap: () => _showLiveOpDetails(orderId, status, info),
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Row(
              children: [
                Container(
                  width: 56,
                  height: 56,
                  decoration: BoxDecoration(
                    color: statusColor.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: Icon(
                    Icons.local_shipping,
                    color: statusColor,
                    size: 24,
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        orderId,
                        style: AppTextStyles.bodyTextBold.copyWith(
                          fontSize: 16,
                          color: AppConstants.textColor,
                        ),
                      ),
                      const SizedBox(height: 6),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                        decoration: BoxDecoration(
                          color: statusColor.withOpacity(0.1),
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Text(
                          status,
                          style: AppTextStyles.bodyText.copyWith(
                            color: statusColor,
                            fontSize: 12,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        info,
                        style: AppTextStyles.bodyText.copyWith(
                          color: AppConstants.lightTextColor,
                          fontSize: 13,
                        ),
                      ),
                    ],
                  ),
                ),
                Icon(
                  Icons.arrow_forward_ios,
                  color: AppConstants.lightTextColor,
                  size: 16,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildDriverCard(String name, String status, String rating, Color statusColor) {
    return Container(
      margin: EdgeInsets.only(bottom: ResponsiveHelper.getResponsiveSpacing(context)),
      padding: EdgeInsets.all(ResponsiveHelper.getResponsiveSpacing(context)),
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
      child: Row(
        children: [
          CircleAvatar(
            backgroundColor: statusColor.withOpacity(0.1),
            child: Icon(
              Icons.person,
              color: statusColor,
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(name, style: AppTextStyles.bodyTextBold),
                const SizedBox(height: 4),
                Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                      decoration: BoxDecoration(
                        color: statusColor.withOpacity(0.1),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Text(
                        status,
                        style: AppTextStyles.bodyText.copyWith(
                          color: statusColor,
                          fontSize: 10,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Text(
                      rating,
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
          IconButton(
            onPressed: () => _callDriver(name),
            icon: const Icon(Icons.phone),
            iconSize: 20,
            color: AppConstants.primaryColor,
          ),
        ],
      ),
    );
  }

  void _handleLiveOpAction(String action, String orderId) {
    switch (action) {
      case 'track':
        _trackOrder(orderId);
        break;
      case 'contact':
        _contactCustomer(orderId);
        break;
      case 'details':
        _showOrderDetails(orderId);
        break;
    }
  }

  void _trackOrder(String orderId) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        final primaryColor = AppConstants.primaryColor;
        final titleStyle = TextStyle(fontWeight: FontWeight.bold, fontSize: 20, color: Colors.black87);
        final contentStyle = TextStyle(fontSize: 16, color: Colors.grey.shade700, height: 1.4);

        return AlertDialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20.0),
          ),
          titlePadding: const EdgeInsets.all(0),
          contentPadding: const EdgeInsets.fromLTRB(24, 20, 24, 0),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: primaryColor.withOpacity(0.1),
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  Icons.track_changes,
                  color: primaryColor,
                  size: 22,
                ),
              ),
              const SizedBox(height: 16),
              Text('Track Order $orderId', style: titleStyle, textAlign: TextAlign.center),
              const SizedBox(height: 4),
              Text(
                'Real-time tracking information will be displayed here.',
                style: contentStyle.copyWith(fontSize: 14),
                textAlign: TextAlign.center,
              ),
            ],
          ),
          actionsPadding: const EdgeInsets.fromLTRB(24, 20, 24, 24),
          actions: [
            Row(
              children: [
                Expanded(
                  child: OutlinedButton(
                    onPressed: () => Navigator.pop(context),
                    style: OutlinedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(vertical: 12),
                      side: BorderSide(color: Colors.grey.shade300),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                    ),
                    child: const Text('Close', style: TextStyle(color: Colors.black54)),
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: ElevatedButton(
                    onPressed: () {
                      Navigator.pop(context);
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text('Tracking order $orderId...'),
                          behavior: SnackBarBehavior.floating,
                          backgroundColor: primaryColor,
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                        ),
                      );
                      // TODO: Add actual tracking logic here
                    },
                    style: ElevatedButton.styleFrom(
                      elevation: 0,
                      backgroundColor: primaryColor,
                      padding: const EdgeInsets.symmetric(vertical: 12),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                    ),
                    child: const Text('View Tracking', style: TextStyle(color: Colors.white)),
                  ),
                ),
              ],
            )
          ],
        );
      },
    );
  }

  void _contactCustomer(String orderId) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        final primaryColor = AppConstants.primaryColor;
        final titleStyle = TextStyle(fontWeight: FontWeight.bold, fontSize: 20, color: Colors.black87);
        final contentStyle = TextStyle(fontSize: 16, color: Colors.grey.shade700, height: 1.4);

        return AlertDialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20.0),
          ),
          titlePadding: const EdgeInsets.all(0),
          contentPadding: const EdgeInsets.fromLTRB(24, 20, 24, 0),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: primaryColor.withOpacity(0.1),
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  Icons.phone_in_talk_outlined,
                  color: primaryColor,
                  size: 22,
                ),
              ),
              const SizedBox(height: 16),
              Text('Contact Customer', style: titleStyle, textAlign: TextAlign.center),
              const SizedBox(height: 4),
              Text(
                'Your number will be shared with the customer. Are you sure you want to proceed?',
                style: contentStyle.copyWith(fontSize: 14),
                textAlign: TextAlign.center,
              ),
            ],
          ),
          actionsPadding: const EdgeInsets.fromLTRB(24, 20, 24, 24),
          actions: [
            Row(
              children: [
                Expanded(
                  child: OutlinedButton(
                    onPressed: () => Navigator.pop(context),
                    style: OutlinedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(vertical: 12),
                      side: BorderSide(color: Colors.grey.shade300),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                    ),
                    child: const Text('Cancel', style: TextStyle(color: Colors.black54)),
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: ElevatedButton(
                    onPressed: () {
                      Navigator.pop(context);
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text('Calling customer for order $orderId...'),
                          behavior: SnackBarBehavior.floating,
                          backgroundColor: primaryColor,
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                        ),
                      );
                      // TODO: Add actual phone call logic here
                    },
                    style: ElevatedButton.styleFrom(
                      elevation: 0,
                      backgroundColor: primaryColor,
                      padding: const EdgeInsets.symmetric(vertical: 12),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                    ),
                    child: const Text('Call', style: TextStyle(color: Colors.white)),
                  ),
                ),
              ],
            )
          ],
        );
      },
    );
  }

  void _showLiveOpDetails(String orderId, String status, String info) {
    // Mock delivery data for the live operation
    final Map<String, dynamic> orderDetails = {
      'orderId': orderId,
      'status': status,
      'customer': 'John Smith',
      'phone': '+1 234-567-8900',
      'address': '123 Main St, Downtown, City 12345',
      'orderTime': '2:30 PM',
      'estimatedDelivery': '3:45 PM',
      'driver': 'Mike Johnson',
      'driverPhone': '+1 987-654-3210',
      'items': [
        {'name': 'Fresh Apples', 'quantity': 2, 'price': 8.99},
        {'name': 'Organic Carrots', 'quantity': 1, 'price': 4.50},
        {'name': 'Bananas', 'quantity': 3, 'price': 6.75},
      ],
      'subtotal': 20.24,
      'deliveryFee': 3.99,
      'total': 24.23,
      'paymentMethod': 'Credit Card',
      'specialInstructions': 'Leave at front door if no answer',
    };

    showDialog(
      context: context,
      builder: (context) => Dialog(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
        ),
        child: Container(
          width: MediaQuery.of(context).size.width * 0.9,
          height: MediaQuery.of(context).size.height * 0.7,
          padding: const EdgeInsets.all(20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header
              Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: AppConstants.primaryColor.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Icon(
                      Icons.local_shipping,
                      color: AppConstants.primaryColor,
                      size: 24,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          orderId,
                          style: AppTextStyles.heading1.copyWith(fontSize: 18),
                        ),
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                          decoration: BoxDecoration(
                            color: _getStatusColor(status).withOpacity(0.1),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Text(
                            status,
                            style: AppTextStyles.bodyText.copyWith(
                              color: _getStatusColor(status),
                              fontSize: 12,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  IconButton(
                    onPressed: () => Navigator.pop(context),
                    icon: const Icon(Icons.close),
                  ),
                ],
              ),
              const SizedBox(height: 20),
              
              // Action Buttons
              Row(
                children: [
                  Expanded(
                    child: ElevatedButton.icon(
                      onPressed: () => _trackOrderFromDetails(orderId),
                      // icon: const Icon(Icons.track_changes, size: 16),
                      label: const Text('Track Order'),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppConstants.primaryColor,
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(vertical: 12),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: OutlinedButton.icon(
                      onPressed: () => _contactCustomerFromDetails(orderDetails['customer'], orderDetails['phone']),
                      // icon: const Icon(Icons.phone, size: 16),
                      label: const Text('Contact'),
                      style: OutlinedButton.styleFrom(
                        side: BorderSide(color: AppConstants.primaryColor,width: 1),

                        padding: const EdgeInsets.symmetric(vertical: 12),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8),
                          
                        ),
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 20),
              
              // Order Details
              Expanded(
                child: SingleChildScrollView(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Customer Information
                      _buildDetailSection('Customer Information', [
                        _buildDetailRow('Name:', orderDetails['customer']),
                        _buildDetailRow('Phone:', orderDetails['phone']),
                        _buildDetailRow('Address:', orderDetails['address']),
                      ]),
                      const SizedBox(height: 16),
                      
                      // Order Information
                      _buildDetailSection('Order Information', [
                        _buildDetailRow('Order Time:', orderDetails['orderTime']),
                        _buildDetailRow('Est. Delivery:', orderDetails['estimatedDelivery']),
                        _buildDetailRow('Driver:', orderDetails['driver']),
                        _buildDetailRow('Payment:', orderDetails['paymentMethod']),
                      ]),
                      const SizedBox(height: 16),
                      
                      // Items
                      Text(
                        'Items (${orderDetails['items'].length})',
                        style: AppTextStyles.bodyTextBold.copyWith(fontSize: 16),
                      ),
                      const SizedBox(height: 8),
                      ...orderDetails['items'].map<Widget>((item) => Container(
                        margin: const EdgeInsets.only(bottom: 8),
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: Colors.grey.withOpacity(0.05),
                          borderRadius: BorderRadius.circular(8),
                          border: Border.all(
                            color: AppConstants.lightTextColor.withOpacity(0.2),
                          ),
                        ),
                        child: Row(
                          children: [
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    item['name'],
                                    style: AppTextStyles.bodyTextBold.copyWith(fontSize: 14),
                                  ),
                                  Text(
                                    'Qty: ${item['quantity']}',
                                    style: AppTextStyles.bodyText.copyWith(
                                      color: AppConstants.lightTextColor,
                                      fontSize: 12,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            Text(
                              'RM ${item['price'].toStringAsFixed(2)}',
                              style: AppTextStyles.bodyTextBold.copyWith(fontSize: 14),
                            ),
                          ],
                        ),
                      )).toList(),
                      
                      const SizedBox(height: 16),
                      
                      // Order Summary
                      Container(
                        padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          color: AppConstants.primaryColor.withOpacity(0.05),
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(
                            color: AppConstants.primaryColor.withOpacity(0.2),
                          ),
                        ),
                        child: Column(
                          children: [
                            _buildSummaryRow('Subtotal:', 'RM ${orderDetails['subtotal'].toStringAsFixed(2)}'),
                            _buildSummaryRow('Delivery Fee:', 'RM ${orderDetails['deliveryFee'].toStringAsFixed(2)}'),
                            const Divider(),
                            _buildSummaryRow('Total:', 'RM ${orderDetails['total'].toStringAsFixed(2)}', isTotal: true),
                          ],
                        ),
                      ),
                      
                      if (orderDetails['specialInstructions'] != null) ...[
                        const SizedBox(height: 16),
                        _buildDetailSection('Special Instructions', [
                          Text(
                            orderDetails['specialInstructions'],
                            style: AppTextStyles.bodyText.copyWith(
                              fontStyle: FontStyle.italic,
                              color: AppConstants.lightTextColor,
                            ),
                          ),
                        ]),
                      ],
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _showOrderDetails(String orderId) {
    // Mock order data
    final orderData = {
      'orderId': orderId,
      'customer': 'John Smith',
      'phone': '+1 555-0123',
      'email': 'john.smith@email.com',
      'address': '123 Main St, Downtown, City 12345',
      'items': [
        {'name': 'Fresh Apples', 'quantity': 2, 'price': 15.99},
        {'name': 'Organic Carrots', 'quantity': 1, 'price': 8.50},
        {'name': 'Green Lettuce', 'quantity': 3, 'price': 12.75},
      ],
      'subtotal': 37.24,
      'deliveryFee': 5.00,
      'total': 42.24,
      'status': 'In Transit',
      'orderTime': '2024-01-15 14:30',
      'estimatedDelivery': '16:00 - 17:00',
    };

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Order Details - $orderId'),
        content: const Text('Order details would be displayed here.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Close'),
          ),
        ],
      ),
    );
  }

  void _trackOrderFromDetails(String orderId) {
    Navigator.pop(context); // Close the details dialog first
    
    showDialog(
      context: context,
      builder: (BuildContext context) {
        final primaryColor = AppConstants.primaryColor;
        
        return AlertDialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20.0),
          ),
          titlePadding: const EdgeInsets.all(0),
          contentPadding: const EdgeInsets.fromLTRB(24, 20, 24, 0),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: primaryColor.withOpacity(0.1),
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  Icons.track_changes,
                  color: primaryColor,
                  size: 22,
                ),
              ),
              const SizedBox(height: 16),
              Text(
                'Track Order $orderId',
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 20,
                  color: Colors.black87,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 8),
              const Text(
                'Order is currently in transit.\nEstimated delivery: 3:45 PM',
                style: TextStyle(
                  fontSize: 14,
                  color: Colors.grey,
                  height: 1.4,
                ),
                textAlign: TextAlign.center,
              ),
            ],
          ),
          actionsPadding: const EdgeInsets.fromLTRB(24, 20, 24, 24),
          actions: [
            Row(
              children: [
                Expanded(
                  child: OutlinedButton(
                    onPressed: () => Navigator.pop(context),
                    style: OutlinedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(vertical: 12),
                      side: BorderSide(color: Colors.grey.shade300),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    child: const Text(
                      'Close',
                      style: TextStyle(color: Colors.black54),
                    ),
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: ElevatedButton(
                    onPressed: () {
                      Navigator.pop(context);
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text('Opening live tracking for $orderId...'),
                          behavior: SnackBarBehavior.floating,
                          backgroundColor: primaryColor,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10),
                          ),
                        ),
                      );
                    },
                    style: ElevatedButton.styleFrom(
                      elevation: 0,
                      backgroundColor: primaryColor,
                      padding: const EdgeInsets.symmetric(vertical: 12),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    child: const Text(
                      'Live Track',
                      style: TextStyle(color: Colors.white),
                    ),
                  ),
                ),
              ],
            ),
          ],
        );
      },
    );
  }

  void _contactCustomerFromDetails(String customerName, String phone) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        final primaryColor = AppConstants.primaryColor;
        
        return AlertDialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20.0),
          ),
          titlePadding: const EdgeInsets.all(0),
          contentPadding: const EdgeInsets.fromLTRB(24, 20, 24, 0),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: primaryColor.withOpacity(0.1),
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  Icons.phone,
                  color: primaryColor,
                  size: 22,
                ),
              ),
              const SizedBox(height: 16),
              Text(
                'Contact $customerName',
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 20,
                  color: Colors.black87,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 8),
              Text(
                'Call $phone?\nYour number will be shared with the customer.',
                style: const TextStyle(
                  fontSize: 14,
                  color: Colors.grey,
                  height: 1.4,
                ),
                textAlign: TextAlign.center,
              ),
            ],
          ),
          actionsPadding: const EdgeInsets.fromLTRB(24, 20, 24, 24),
          actions: [
            Row(
              children: [
                Expanded(
                  child: OutlinedButton(
                    onPressed: () => Navigator.pop(context),
                    style: OutlinedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(vertical: 12),
                      side: BorderSide(color: Colors.grey.shade300),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    child: const Text(
                      'Cancel',
                      style: TextStyle(color: Colors.black54),
                    ),
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: ElevatedButton(
                    onPressed: () {
                      Navigator.pop(context);
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text('Calling $customerName...'),
                          behavior: SnackBarBehavior.floating,
                          backgroundColor: primaryColor,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10),
                          ),
                        ),
                      );
                    },
                    style: ElevatedButton.styleFrom(
                      elevation: 0,
                      backgroundColor: primaryColor,
                      padding: const EdgeInsets.symmetric(vertical: 12),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    child: const Text(
                      'Call',
                      style: TextStyle(color: Colors.white),
                    ),
                  ),
                ),
              ],
            ),
          ],
        );
      },
    );
  }

  Widget _buildDetailSection(String title, List<Widget> children) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: AppTextStyles.bodyTextBold.copyWith(fontSize: 16),
        ),
        const SizedBox(height: 8),
        Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: Colors.grey.withOpacity(0.05),
            borderRadius: BorderRadius.circular(8),
            border: Border.all(
              color: AppConstants.lightTextColor.withOpacity(0.2),
            ),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: children,
          ),
        ),
      ],
    );
  }

  Widget _buildSummaryRow(String label, String value, {bool isTotal = false}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: AppTextStyles.bodyText.copyWith(
              fontWeight: isTotal ? FontWeight.bold : FontWeight.normal,
              fontSize: isTotal ? 16 : 14,
            ),
          ),
          Text(
            value,
            style: AppTextStyles.bodyText.copyWith(
              fontWeight: FontWeight.bold,
              fontSize: isTotal ? 16 : 14,
              color: isTotal ? AppConstants.primaryColor : AppConstants.textColor,
            ),
          ),
        ],
      ),
    );
  }

  void _showRouteDetails(String title, String subtitle, String status) {
    // Mock delivery data for the route
    final List<Map<String, dynamic>> routeDeliveries = [
      {
        'orderId': 'ORD001',
        'customer': 'John Smith',
        'address': '123 Main St, Downtown',
        'status': 'In Transit',
        'eta': '15 min',
        'items': 3,
      },
      {
        'orderId': 'ORD002',
        'customer': 'Sarah Johnson',
        'address': '456 Oak Ave, Downtown',
        'status': 'Delivered',
        'eta': 'Completed',
        'items': 2,
      },
      {
        'orderId': 'ORD003',
        'customer': 'Mike Wilson',
        'address': '789 Pine Rd, Downtown',
        'status': 'Pending',
        'eta': '30 min',
        'items': 5,
      },
    ];

    showDialog(
      context: context,
      builder: (context) => Dialog(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
        ),
        child: Container(
          width: MediaQuery.of(context).size.width * 0.9,
          height: MediaQuery.of(context).size.height * 0.5,
          padding: const EdgeInsets.all(15),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header
              Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      color: AppConstants.primaryColor.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Icon(
                      Icons.route,
                      color: AppConstants.primaryColor,
                    ),
                  ),
                  const SizedBox(width: AppDimensions.spacingSmall),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          title,
                          style: AppTextStyles.heading1.copyWith(fontSize: 14),
                        ),
                        Text(
                          subtitle,
                          style: AppTextStyles.bodyText.copyWith(
                            color: AppConstants.lightTextColor,
                          ),
                        ),
                      ],
                    ),
                  ),
                  IconButton(
                    onPressed: () => Navigator.pop(context),
                    icon: const Icon(Icons.close),
                    iconSize: 20,
                  ),
                ],
              ),
              const SizedBox(height: AppDimensions.spacingXSmall),
              
              // Route Status
              Container(
                padding: const EdgeInsets.all(1),
                decoration: BoxDecoration(
                  color: AppConstants.surfaceColor,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Row(
                  children: [
                    Text(
                      'Status : ',
                      style: AppTextStyles.bodyText.copyWith(fontSize: 12),
                      
                    ),
                    // Container(
                    //   padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                    //   decoration: BoxDecoration(
                    //     color: _getStatusColor(status).withOpacity(0.1),
                    //     borderRadius: BorderRadius.circular(12),
                    //   ),
                    Text(
                        status,
                        style: AppTextStyles.bodyText.copyWith(
                          color: _getStatusColor(status),
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    
                  ],
                ),
              ),
              
              const SizedBox(height: AppDimensions.spacingXSmall),
              
              // Deliveries List
              Text(
                'Deliveries (${routeDeliveries.length})',
                style: AppTextStyles.bodyTextBold.copyWith(fontSize: 14),
              ),
              const SizedBox(height: AppDimensions.spacingXSmall),
              
              Flexible(
                child: ListView.builder(
                  shrinkWrap: true,
                  itemCount: routeDeliveries.length,
                  itemBuilder: (context, index) {
                    final delivery = routeDeliveries[index];
                    return Container(
                      margin: const EdgeInsets.only(bottom: 8),
                      padding: const EdgeInsets.all(8),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        border: Border.all(
                          color: AppConstants.lightTextColor.withOpacity(0.2),
                        ),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Text(
                                delivery['orderId'],
                                style: AppTextStyles.bodyTextBold.copyWith(fontSize: 12),
                              ),
                              const Spacer(),
                              Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 6,
                                  vertical: 2,
                                ),
                                decoration: BoxDecoration(
                                  color: _getDeliveryStatusColor(delivery['status'])
                                      .withOpacity(0.1),
                                  borderRadius: BorderRadius.circular(8),
                                ),
                                child: Text(
                                  delivery['status'],
                                  style: AppTextStyles.bodyText.copyWith(
                                    color: _getDeliveryStatusColor(delivery['status']),
                                    fontSize: 10,
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 4),
                          Text(
                            delivery['customer'],
                            style: AppTextStyles.bodyText.copyWith(fontSize: 14),
                          ),
                          Text(
                            delivery['address'],
                            style: AppTextStyles.bodyText.copyWith(
                              color: AppConstants.lightTextColor,
                              fontSize: 10,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Row(
                            children: [
                              Icon(
                                Icons.schedule,
                                size: 12,
                                color: AppConstants.lightTextColor,
                              ),
                              const SizedBox(width: 4),
                              Text(
                                'ETA: ${delivery['eta']}',
                                style: AppTextStyles.bodyText.copyWith(
                                  fontSize: 10,
                                  color: AppConstants.lightTextColor,
                                ),
                              ),
                              const SizedBox(width: 16),
                              Icon(
                                Icons.inventory_2,
                                size: 12,
                                color: AppConstants.lightTextColor,
                              ),
                              const SizedBox(width: 4),
                              Text(
                                '${delivery['items']} items',
                                style: AppTextStyles.bodyText.copyWith(
                                  fontSize: 10,
                                  color: AppConstants.lightTextColor,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
            
    
  }

  void _showDriverDeliveryDetails(String driver, String route, String progress) {
    // Mock delivery data for the driver
    final List<Map<String, dynamic>> driverDeliveries = [
      {
        'orderId': 'ORD004',
        'customer': 'Emily Davis',
        'address': '321 Elm St, Suburbs',
        'status': 'Delivered',
        'completedAt': '2:30 PM',
        'items': 4,
        'rating': 5,
      },
      {
        'orderId': 'ORD005',
        'customer': 'Robert Brown',
        'address': '654 Maple Dr, Suburbs',
        'status': 'In Transit',
        'eta': '10 min',
        'items': 2,
        'rating': null,
      },
      {
        'orderId': 'ORD006',
        'customer': 'Lisa Wilson',
        'address': '987 Cedar Ave, Suburbs',
        'status': 'Pending',
        'eta': '25 min',
        'items': 6,
        'rating': null,
      },
    ];

    showDialog(
      context: context,
      builder: (context) => Dialog(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
        ),
        child: Container(
          width: MediaQuery.of(context).size.width * 0.9,
          height: MediaQuery.of(context).size.height * 0.5,
          padding: const EdgeInsets.all(20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header
              Row(
                children: [
                  CircleAvatar(
                    backgroundColor: AppConstants.primaryColor.withOpacity(0.1),
                    child: Icon(
                      Icons.person,
                      color: AppConstants.primaryColor,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          driver,
                          style: AppTextStyles.heading1.copyWith(fontSize: 18),
                        ),
                        Text(
                          route,
                          style: AppTextStyles.bodyText.copyWith(
                            color: AppConstants.lightTextColor,
                          ),
                        ),
                      ],
                    ),
                  ),
                  IconButton(
                    onPressed: () => Navigator.pop(context),
                    icon: const Icon(Icons.close),
                  ),
                ],
              ),
              const SizedBox(height: 20),
              
              // Driver Progress
              Container(
                padding: const EdgeInsets.all(2),
                decoration: BoxDecoration(
                        color: Colors.white,
                        border: Border.all(
                          color: AppConstants.lightTextColor.withOpacity(0.2),
                        ),
                        borderRadius: BorderRadius.circular(8),
                      ),
                child: Row(
                  children: [
                    Text(
                      '  Progress : ',
                      style: AppTextStyles.bodyTextBold,
                    ),
                    Text(
                      progress,
                      style: AppTextStyles.bodyText.copyWith(
                        color: AppConstants.primaryColor,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    const Spacer(),
                    IconButton(
                      onPressed: () => _callDriver(driver),
                      icon: const Icon(Icons.phone),
                      iconSize: 18,
                    ),
                  ],
                ),
              ),
              const SizedBox(height: AppDimensions.spacingXSmall),

              
              // Deliveries List
              Text(
                'Assigned Deliveries (${driverDeliveries.length})',
                style: AppTextStyles.bodyTextBold.copyWith(fontSize: 16),
              ),
              const SizedBox(height: 12),
              
              Flexible(
                child: ListView.builder(
                  shrinkWrap: true,
                  itemCount: driverDeliveries.length,
                  itemBuilder: (context, index) {
                    final delivery = driverDeliveries[index];
                    return Container(
                      margin: const EdgeInsets.only(bottom: 8),
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        border: Border.all(
                          color: AppConstants.lightTextColor.withOpacity(0.2),
                        ),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Text(
                                delivery['orderId'],
                                style: AppTextStyles.bodyTextBold,
                              ),
                              const Spacer(),
                              Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 6,
                                  vertical: 2,
                                ),
                                decoration: BoxDecoration(
                                  color: _getDeliveryStatusColor(delivery['status'])
                                      .withOpacity(0.1),
                                  borderRadius: BorderRadius.circular(8),
                                ),
                                child: Text(
                                  delivery['status'],
                                  style: AppTextStyles.bodyText.copyWith(
                                    color: _getDeliveryStatusColor(delivery['status']),
                                    fontSize: 10,
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 4),
                          Text(
                            delivery['customer'],
                            style: AppTextStyles.bodyText,
                          ),
                          Text(
                            delivery['address'],
                            style: AppTextStyles.bodyText.copyWith(
                              color: AppConstants.lightTextColor,
                              fontSize: 12,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Row(
                            children: [
                              if (delivery['status'] == 'Delivered') ...[
                                Icon(
                                  Icons.check_circle,
                                  size: 14,
                                  color: AppConstants.successColor,
                                ),
                                const SizedBox(width: 4),
                                Text(
                                  'Completed at ${delivery['completedAt']}',
                                  style: AppTextStyles.bodyText.copyWith(
                                    fontSize: 12,
                                    color: AppConstants.successColor,
                                  ),
                                ),
                              ] else ...[
                                Icon(
                                  Icons.schedule,
                                  size: 14,
                                  color: AppConstants.lightTextColor,
                                ),
                                const SizedBox(width: 4),
                                Text(
                                  'ETA: ${delivery['eta']}',
                                  style: AppTextStyles.bodyText.copyWith(
                                    fontSize: 12,
                                    color: AppConstants.lightTextColor,
                                  ),
                                ),
                              ],
                              const SizedBox(width: 16),
                              Icon(
                                Icons.inventory_2,
                                size: 14,
                                color: AppConstants.lightTextColor,
                              ),
                              const SizedBox(width: 4),
                              Text(
                                '${delivery['items']} items',
                                style: AppTextStyles.bodyText.copyWith(
                                  fontSize: 12,
                                  color: AppConstants.lightTextColor,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // Helper methods for status colors
  Color _getStatusColor(String status) {
    switch (status.toLowerCase()) {
      case 'active':
        return AppConstants.successColor;
      case 'planning':
        return AppConstants.warningColor;
      case 'completed':
        return AppConstants.lightTextColor;
      default:
        return AppConstants.primaryColor;
    }
  }

  Color _getDeliveryStatusColor(String status) {
    switch (status.toLowerCase()) {
      case 'delivered':
        return AppConstants.successColor;
      case 'in transit':
        return AppConstants.primaryColor;
      case 'pending':
        return AppConstants.warningColor;
      case 'failed delivery':
        return AppConstants.errorColor;
      default:
        return AppConstants.lightTextColor;
    }
  }

  void _callDriver(String driverName) {
  showDialog(
    context: context,
    builder: (BuildContext context) {
      // Define styles for consistency
      final primaryColor = Theme.of(context).primaryColor; // Or your AppConstants.primaryColor
      final titleStyle = TextStyle(fontWeight: FontWeight.bold, fontSize: 20, color: Colors.black87);
      final contentStyle = TextStyle(fontSize: 16, color: Colors.grey.shade700, height: 1.4);

      return AlertDialog(
        // Softer, rounded corners for a modern look
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20.0),
        ),
        // No default title padding, we'll create our own
        titlePadding: const EdgeInsets.all(0),
        // Custom padding for the content
        contentPadding: const EdgeInsets.fromLTRB(24, 20, 24, 0),
        // Let's create a custom title and icon section within the content
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // A visually appealing icon
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: primaryColor.withOpacity(0.1),
                shape: BoxShape.circle,
              ),
              child: Icon(
                Icons.phone_in_talk_outlined,
                color: primaryColor,
                size: 22,
              ),
            ),
            const SizedBox(height: 16),
            // Title text
            Text('Call $driverName', style: titleStyle, textAlign: TextAlign.center),
            const SizedBox(height: 4),

            // Content text
            Text(
              'Your number will be shared. Are you sure you want to proceed?',
              style: contentStyle.copyWith(fontSize: 14),
              
              textAlign: TextAlign.center,
            ),
          ],
        ),
        actionsPadding: const EdgeInsets.fromLTRB(24, 20, 24, 24),
        actions: [
          // Clear visual hierarchy for the buttons
          Row(
            children: [
              // Secondary action: "Cancel"
              Expanded(
                child: OutlinedButton(
                  onPressed: () => Navigator.pop(context),
                  style: OutlinedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(vertical: 12),
                    side: BorderSide(color: Colors.grey.shade300),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                  ),
                  child: const Text('Cancel', style: TextStyle(color: Colors.black54)),
                ),
              ),
              const SizedBox(width: 16),
              // Primary action: "Call"
              Expanded(
                child: ElevatedButton(
                  onPressed: () {
                    Navigator.pop(context);
                    // Navigator.pop(context); // Close the dialog first
                    // NavigationService().navigateToBuildDriversTab();
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text('Calling $driverName...'),
                        // A styled SnackBar for consistency
                        behavior: SnackBarBehavior.floating,
                        backgroundColor: primaryColor,
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                      ),
                    );
                    // TODO: Add your actual phone call logic here (e.g., using url_launcher)
                  },
                  style: ElevatedButton.styleFrom(
                    elevation: 0,
                    backgroundColor: primaryColor,
                    padding: const EdgeInsets.symmetric(vertical: 12),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                  ),
                  child: const Text('Call', style: TextStyle(color: Colors.white)),
                ),
              ),
            ],
          )
        ],
      );
    },
  );
}

  // Helper method for building detail rows
  Widget _buildDetailRow(String label, String value) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(
          width: 80,
          child: Text(
            label,
            style: AppTextStyles.bodyText.copyWith(
              color: AppConstants.lightTextColor,
              fontSize: 12,
              fontWeight: FontWeight.w500,
            ),
          ),
        ),
        Expanded(
          child: Text(
            value,
            style: AppTextStyles.bodyText.copyWith(
              color: AppConstants.textColor,
              fontSize: 12,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
      ],
    );
  }
}