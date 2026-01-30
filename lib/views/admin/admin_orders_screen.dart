import 'package:flutter/material.dart';
import 'package:vag2_app/core/constants.dart';
import 'package:vag2_app/core/text_styles.dart';
import 'package:vag2_app/core/responsive_helper.dart';
import 'package:vag2_app/widgets/platform_aware_widget.dart';
import 'package:vag2_app/widgets/admin_bottom_nav_bar.dart';
import 'package:vag2_app/models/order.dart';
// import 'package:vag2_app/models/order_item.dart';
// import 'package:vag2_app/models/delivery_address.dart';
import 'package:vag2_app/models/product.dart';
import 'assign_driver_screen.dart';
import 'package:vag2_app/core/dimensions.dart';

class AdminOrdersScreen extends StatefulWidget {
  const AdminOrdersScreen({super.key});

  @override
  State<AdminOrdersScreen> createState() => _AdminOrdersScreenState();
}

class _AdminOrdersScreenState extends State<AdminOrdersScreen>
    with TickerProviderStateMixin {
  late TabController _tabController;
  int _currentIndex = 1;
  String _selectedFilter = 'All';
  String _searchQuery = '';
  final TextEditingController _searchController = TextEditingController();
  bool _isSearching = false;

  final List<String> _filters = [
    'All',
    'Today',
    'This Week',
    'This Month',
    // 'High Priority',
    // 'Low Priority'
  ];

  // Mock orders data with correct Order model structure
  final List<Order> _orders = [
    Order(
      id: 'ORD001',
      items: [
        OrderItem(
          productId: '1',
          productName: 'Fresh Carrots',
          price: 2.99,
          quantity: 2,
        ),
        OrderItem(
          productId: '2',
          productName: 'Organic Spinach',
          price: 3.50,
          quantity: 1,
        ),
      ],
      deliveryAddress: DeliveryAddress(
        id: '1',
        label: 'Home',
        fullAddress: '123 Main St, City',
      ),
      paymentMethod: PaymentMethod(
        id: '1',
        type: 'card',
        displayName: 'Credit Card',
      ),
      orderTime: DateTime.now().subtract(Duration(hours: 2)),
      subtotal: 40.99,
      deliveryFee: 3.00,
      serviceFee: 1.00,
      tax: 1.00,
      discountAmount: 0.00,
      totalAmount: 45.99,
      status: OrderStatus.pending,
    ),
    Order(
      id: 'ORD002',
      items: [
        OrderItem(
          productId: '3',
          productName: 'Bell Peppers',
          price: 4.25,
          quantity: 1,
        ),
      ],
      deliveryAddress: DeliveryAddress(
        id: '2',
        label: 'Office',
        fullAddress: '456 Oak Ave, City',
      ),
      paymentMethod: PaymentMethod(
        id: '2',
        type: 'wallet',
        displayName: 'Digital Wallet',
      ),
      orderTime: DateTime.now().subtract(Duration(hours: 4)),
      subtotal: 29.50,
      deliveryFee: 2.00,
      serviceFee: 1.00,
      tax: 0.00,
      discountAmount: 0.00,
      totalAmount: 32.50,
      status: OrderStatus.confirmed,
    ),
    Order(
      id: 'ORD003',
      items: [
        OrderItem(
          productId: '4',
          productName: 'Tomatoes',
          price: 3.75,
          quantity: 3,
        ),
        OrderItem(
          productId: '5',
          productName: 'Cucumbers',
          price: 2.50,
          quantity: 2,
        ),
      ],
      deliveryAddress: DeliveryAddress(
        id: '3',
        label: 'Home',
        fullAddress: '789 Pine Rd, City',
      ),
      paymentMethod: PaymentMethod(
        id: '3',
        type: 'cash',
        displayName: 'Cash on Delivery',
      ),
      orderTime: DateTime.now().subtract(Duration(hours: 6)),
      subtotal: 75.25,
      deliveryFee: 3.00,
      serviceFee: 0.00,
      tax: 0.00,
      discountAmount: 0.00,
      totalAmount: 78.25,
      status: OrderStatus.outForDelivery,
    ),
    Order(
      id: 'ORD004',
      items: [
        OrderItem(
          productId: '6',
          productName: 'Broccoli',
          price: 4.99,
          quantity: 1,
        ),
      ],
      deliveryAddress: DeliveryAddress(
        id: '4',
        label: 'Work',
        fullAddress: '321 Elm St, City',
      ),
      paymentMethod: PaymentMethod(
        id: '4',
        type: 'card',
        displayName: 'Debit Card',
      ),
      orderTime: DateTime.now().subtract(Duration(days: 1)),
      subtotal: 53.75,
      deliveryFee: 3.00,
      serviceFee: 0.00,
      tax: 0.00,
      discountAmount: 0.00,
      totalAmount: 56.75,
      status: OrderStatus.delivered,
    ),
    Order(
      id: 'ORD005',
      items: [
        OrderItem(
          productId: '7',
          productName: 'Onions',
          price: 1.99,
          quantity: 2,
        ),
      ],
      deliveryAddress: DeliveryAddress(
        id: '5',
        label: 'Home',
        fullAddress: '654 Maple Dr, City',
      ),
      paymentMethod: PaymentMethod(
        id: '5',
        type: 'card',
        displayName: 'Credit Card',
      ),
      orderTime: DateTime.now().subtract(Duration(days: 2)),
      subtotal: 20.99,
      deliveryFee: 3.00,
      serviceFee: 0.00,
      tax: 0.00,
      discountAmount: 0.00,
      totalAmount: 23.99,
      status: OrderStatus.cancelled,
    ),
  ];

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 6, vsync: this);
    _searchController.addListener(_onSearchChanged);
  }

  @override
  void dispose() {
    _tabController.dispose();
    _searchController.removeListener(_onSearchChanged);
    _searchController.dispose();
    super.dispose();
  }

  // Search functionality
  void _onSearchChanged() {
    setState(() {
      _searchQuery = _searchController.text.toLowerCase();
    });
  }

  void _toggleSearch() {
    setState(() {
      _isSearching = !_isSearching;
      if (!_isSearching) {
        _searchController.clear();
        _searchQuery = '';
      }
    });
  }

  // Filter functionality
  List<Order> _applyFilters(List<Order> orders) {
    List<Order> filteredOrders = orders;

    // Apply search filter
    if (_searchQuery.isNotEmpty) {
      filteredOrders = filteredOrders.where((order) {
        return order.id.toLowerCase().contains(_searchQuery) ||
               order.deliveryAddress.fullAddress.toLowerCase().contains(_searchQuery) ||
               order.items.any((item) => 
                 item.productName.toLowerCase().contains(_searchQuery));
      }).toList();
    }

    // Apply date/priority filters
    switch (_selectedFilter) {
      case 'Today':
        final today = DateTime.now();
        filteredOrders = filteredOrders.where((order) {
          return order.orderTime.year == today.year &&
                 order.orderTime.month == today.month &&
                 order.orderTime.day == today.day;
        }).toList();
        break;
      case 'This Week':
        final now = DateTime.now();
        final weekStart = now.subtract(Duration(days: now.weekday - 1));
        filteredOrders = filteredOrders.where((order) {
          return order.orderTime.isAfter(weekStart);
        }).toList();
        break;
      case 'This Month':
        final now = DateTime.now();
        filteredOrders = filteredOrders.where((order) {
          return order.orderTime.year == now.year &&
                 order.orderTime.month == now.month;
        }).toList();
        break;
      // case 'High Priority':
      //   // Assuming orders with higher total amount or recent orders are high priority
      //   filteredOrders = filteredOrders.where((order) {
      //     return order.totalAmount > 50.0 || 
      //            DateTime.now().difference(order.orderTime).inHours < 2;
      //   }).toList();
      //   break;
      // case 'Low Priority':
      //   filteredOrders = filteredOrders.where((order) {
      //     return order.totalAmount <= 50.0 && 
      //            DateTime.now().difference(order.orderTime).inHours >= 2;
      //   }).toList();
      //   break;
    }

    return filteredOrders;
  }

  // View order details functionality
  void _viewOrderDetails(Order order) {
    showDialog(
      context: context,
      builder: (context) => _OrderDetailsDialog(order: order),
    );
  }

  // Assign driver functionality
  void _assignDriver(Order order) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => AssignDriverScreen(),
      ),
    ).then((result) {
      if (result == true) {
        // Refresh orders if driver was assigned
        setState(() {
          // In a real app, you would fetch updated data
        });
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Driver assigned to order ${order.id}'),
            backgroundColor: AppConstants.successColor,
          ),
        );
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppConstants.backgroundColor,
      appBar: PlatformAppBar(
        title: 'Orders Management',
        backgroundColor: AppConstants.backgroundColor,
        foregroundColor: AppConstants.textColor,
        automaticallyImplyLeading: false,
        // titleWidget: _isSearching ? _buildSearchBar() : null,
        actions: [
          if (!_isSearching) ...[
            Container(
              margin: const EdgeInsets.only(right: 8),
              // decoration: BoxDecoration(
              //   color: Colors.grey.withOpacity(0.1),
              //   borderRadius: BorderRadius.circular(8),
              // ),
              child: PopupMenuButton<String>(
                icon: Icon(Icons.filter_list, color: AppConstants.primaryColor, size: 20),
                onSelected: (value) {
                  setState(() {
                    _selectedFilter = value;
                  });
                },
                itemBuilder: (context) => _filters.map((filter) {
                  return PopupMenuItem(
                    value: filter,
                    child: Row(
                      children: [
                        if (_selectedFilter == filter)
                          Icon(Icons.check, color: AppConstants.primaryColor, size: 16),
                        if (_selectedFilter == filter) const SizedBox(width: 8),
                        Text(filter),
                      ],
                    ),
                  );
                }).toList(),
              ),
            ),
          ],
        ],
      ),
      body: Column(
        children: [
          if (_selectedFilter != 'All')
            Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              decoration: BoxDecoration(
                color: AppConstants.primaryColor.withOpacity(0.08),
                border: Border(
                  bottom: BorderSide(
                    color: AppConstants.primaryColor.withOpacity(0.1),
                    width: 1,
                  ),
                ),
              ),
              child: Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(6),
                    decoration: BoxDecoration(
                      color: AppConstants.primaryColor.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(6),
                    ),
                    child: Icon(Icons.filter_alt, color: AppConstants.primaryColor, size: 16),
                  ),
                  const SizedBox(width: 12),
                  Text(
                    'Filtered by: $_selectedFilter',
                    style: AppTextStyles.bodyText.copyWith(
                      color: AppConstants.primaryColor,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const Spacer(),
                  GestureDetector(
                    onTap: () => setState(() => _selectedFilter = 'All'),
                    child: Container(
                      padding: const EdgeInsets.all(4),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(4),
                      ),
                      child: Icon(Icons.close, color: AppConstants.primaryColor, size: 16),
                    ),
                  ),
                ],
              ),
            ),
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
              isScrollable: true,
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
                Tab(text: 'All'),
                Tab(text: 'Pending'),
                Tab(text: 'Confirmed'),
                Tab(text: 'Out for Delivery'),
                Tab(text: 'Delivered'),
                Tab(text: 'Cancelled'),
              ],
            ),
          ),
          Expanded(
            child: TabBarView(
              controller: _tabController,
              children: [
                _buildAllOrdersList(),
                _buildOrdersList(OrderStatus.pending),
                _buildOrdersList(OrderStatus.confirmed),
                _buildOrdersList(OrderStatus.outForDelivery),
                _buildOrdersList(OrderStatus.delivered),
                _buildOrdersList(OrderStatus.cancelled),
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

  Widget _buildSearchBar() {
    return Container(
      height: 40,
      margin: EdgeInsets.symmetric(vertical: 4),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: AppConstants.lightTextColor.withOpacity(0.3)),
      ),
      child: TextField(
        controller: _searchController,
        autofocus: true,
        decoration: InputDecoration(
          hintText: 'Search orders...',
          hintStyle: AppTextStyles.bodyText.copyWith(
            color: AppConstants.lightTextColor,
          ),
          prefixIcon: Icon(
            Icons.search,
            color: AppConstants.lightTextColor,
            size: 20,
          ),
          border: InputBorder.none,
          contentPadding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        ),
        style: AppTextStyles.bodyText,
      ),
    );
  }

  Widget _buildAllOrdersList() {
    final filteredOrders = _applyFilters(_orders);
    
    if (filteredOrders.isEmpty) {
      return _buildEmptyState('No orders found');
    }

    return ListView.builder(
      padding: EdgeInsets.all(ResponsiveHelper.getResponsiveSpacing(context)),
      itemCount: filteredOrders.length,
      itemBuilder: (context, index) {
        final order = filteredOrders[index];
        return _buildOrderCard(order);
      },
    );
  }

  Widget _buildOrdersList(OrderStatus status) {
    final statusOrders = _orders.where((order) => order.status == status).toList();
    final filteredOrders = _applyFilters(statusOrders);
    
    if (filteredOrders.isEmpty) {
      return _buildEmptyState('No ${_getStatusDisplayName(status)} orders');
    }

    return ListView.builder(
      padding: EdgeInsets.all(ResponsiveHelper.getResponsiveSpacing(context)),
      itemCount: filteredOrders.length,
      itemBuilder: (context, index) {
        final order = filteredOrders[index];
        return _buildOrderCard(order);
      },
    );
  }

  Widget _buildEmptyState(String message) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.receipt_long_outlined,
            size: 64,
            color: AppConstants.lightTextColor,
          ),
          SizedBox(height: 16),
          Text(
            message,
            style: AppTextStyles.heading3.copyWith(
              color: AppConstants.lightTextColor,
            ),
          ),
          if (_searchQuery.isNotEmpty || _selectedFilter != 'All') ...[
            SizedBox(height: 8),
            TextButton(
              onPressed: () {
                setState(() {
                  _searchController.clear();
                  _searchQuery = '';
                  _selectedFilter = 'All';
                });
              },
              child: Text('Clear filters'),
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildOrderCard(Order order) {
    Color statusColor = _getStatusColor(order.status);
    
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 6, vertical: 8),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16), // iOS-style rounded corners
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
          onTap: () => _viewOrderDetails(order),
          child: Padding(
            padding: const EdgeInsets.all(20), // More generous padding
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                      decoration: BoxDecoration(
                        color: AppConstants.primaryColor.withOpacity(0.1),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Text(
                        order.id,
                        style: AppTextStyles.bodyTextBold.copyWith(
                          color: AppConstants.primaryColor,
                          fontSize: 14,
                        ),
                      ),
                    ),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                      decoration: BoxDecoration(
                        color: statusColor.withOpacity(0.1),
                        borderRadius: BorderRadius.circular(20), // Pill-shaped
                      ),
                      child: Text(
                        _getStatusDisplayName(order.status),
                        style: AppTextStyles.bodyText.copyWith(
                          color: statusColor,
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(8),
                      decoration: BoxDecoration(
                        color: Colors.grey.withOpacity(0.08),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Icon(
                        Icons.location_on_outlined,
                        color: AppConstants.lightTextColor,
                        size: 16,
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Delivery Address',
                            style: AppTextStyles.bodyText.copyWith(
                              color: AppConstants.lightTextColor,
                              fontSize: 12,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                          const SizedBox(height: 2),
                          Text(
                            order.deliveryAddress.fullAddress,
                            style: AppTextStyles.bodyText.copyWith(
                              color: AppConstants.textColor,
                              fontSize: 14,
                            ),
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Total Amount',
                          style: AppTextStyles.bodyText.copyWith(
                            color: AppConstants.lightTextColor,
                            fontSize: 12,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          'RM ${order.totalAmount.toStringAsFixed(2)}',
                          style: AppTextStyles.bodyTextBold.copyWith(
                            color: AppConstants.successColor,
                            fontSize: 16,
                          ),
                        ),
                      ],
                    ),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Text(
                          'Order Time',
                          style: AppTextStyles.bodyText.copyWith(
                            color: AppConstants.lightTextColor,
                            fontSize: 12,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          _formatDate(order.orderTime),
                          style: AppTextStyles.bodyText.copyWith(
                            color: AppConstants.textColor,
                            fontSize: 14,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
                const SizedBox(height: 20),
                Row(
                  children: [
                    Expanded(
                      child: Container(
                        height: 44,
                        decoration: BoxDecoration(
                          border: Border.all(
                            color: AppConstants.primaryColor.withOpacity(0.3),
                            width: 1.5,
                          ),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Material(
                          color: Colors.transparent,
                          child: InkWell(
                            borderRadius: BorderRadius.circular(12),
                            onTap: () => _viewOrderDetails(order),
                            child: Center(
                              child: Text(
                                'View Details',
                                style: TextStyle(
                                  color: AppConstants.primaryColor,
                                  fontWeight: FontWeight.w600,
                                  fontSize: 15,
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),
                    if (order.status == OrderStatus.pending)
                      Expanded(
                        child: Container(
                          height: 44,
                          decoration: BoxDecoration(
                            color: AppConstants.primaryColor,
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Material(
                            color: Colors.transparent,
                            child: InkWell(
                              borderRadius: BorderRadius.circular(12),
                              onTap: () {
                                _updateOrderStatus(order, OrderStatus.confirmed);
                              },
                              child: const Center(
                                child: Text(
                                  'Confirm',
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontWeight: FontWeight.w600,
                                    fontSize: 15,
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                    if (order.status == OrderStatus.confirmed)
                      Expanded(
                        child: Container(
                          height: 44,
                          decoration: BoxDecoration(
                            color: AppConstants.secondaryColor,
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Material(
                            color: Colors.transparent,
                            child: InkWell(
                              borderRadius: BorderRadius.circular(12),
                              onTap: () => _assignDriver(order),
                              child: const Center(
                                child: Text(
                                  'Assign Driver',
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontWeight: FontWeight.w600,
                                    fontSize: 15,
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Color _getStatusColor(OrderStatus status) {
    switch (status) {
      case OrderStatus.pending:
        return AppConstants.warningColor;
      case OrderStatus.confirmed:
      case OrderStatus.preparing:
        return AppConstants.secondaryColor;
      case OrderStatus.outForDelivery:
        return AppConstants.primaryColor;
      case OrderStatus.delivered:
        return AppConstants.successColor;
      case OrderStatus.cancelled:
        return AppConstants.errorColor;
      default:
        return AppConstants.lightTextColor;
    }
  }

  String _getStatusDisplayName(OrderStatus status) {
    switch (status) {
      case OrderStatus.pending:
        return 'Pending';
      case OrderStatus.confirmed:
        return 'Confirmed';
      case OrderStatus.preparing:
        return 'Preparing';
      case OrderStatus.outForDelivery:
        return 'Out for Delivery';
      case OrderStatus.delivered:
        return 'Delivered';
      case OrderStatus.cancelled:
        return 'Cancelled';
      default:
        return 'Unknown';
    }
  }

  String _formatDate(DateTime date) {
    final now = DateTime.now();
    final difference = now.difference(date);
    
    if (difference.inDays == 0) {
      if (difference.inHours == 0) {
        return '${difference.inMinutes}m ago';
      }
      return '${difference.inHours}h ago';
    } else if (difference.inDays == 1) {
      return 'Yesterday';
    } else {
      return '${difference.inDays}d ago';
    }
  }

  void _updateOrderStatus(Order order, OrderStatus newStatus) {
    setState(() {
      // Note: In a real app, you would update this through a proper state management solution
      // For now, we'll create a new order with updated status
      final index = _orders.indexOf(order);
      if (index != -1) {
        _orders[index] = Order(
          id: order.id,
          items: order.items,
          deliveryAddress: order.deliveryAddress,
          paymentMethod: order.paymentMethod,
          orderTime: order.orderTime,
          scheduledDeliveryTime: order.scheduledDeliveryTime,
          specialInstructions: order.specialInstructions,
          subtotal: order.subtotal,
          deliveryFee: order.deliveryFee,
          serviceFee: order.serviceFee,
          tax: order.tax,
          discountAmount: order.discountAmount,
          totalAmount: order.totalAmount,
          status: newStatus,
          trackingId: order.trackingId,
          appliedVoucher: order.appliedVoucher,
          estimatedDeliveryMinutes: order.estimatedDeliveryMinutes,
        );
      }
    });
    
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Order ${order.id} updated to ${_getStatusDisplayName(newStatus)}'),
        backgroundColor: AppConstants.successColor,
      ),
    );
  }
}

// Order Details Dialog
class _OrderDetailsDialog extends StatelessWidget {
  final Order order;

  const _OrderDetailsDialog({required this.order});

  @override
  Widget build(BuildContext context) {
    return Dialog(
      insetPadding: EdgeInsets.symmetric(horizontal: 40, vertical: 40),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // Header Bar
          Container(
            padding: EdgeInsets.symmetric(horizontal: 16, vertical: 6),
            decoration: BoxDecoration(
              color: AppConstants.primaryColor,
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(16),
                topRight: Radius.circular(16),
              ),
            ),
            child: Row(
              children: [
                // Icon(Icons.receipt_long, color: Colors.white, size: 20),
                // SizedBox(width: 8),
                // Expanded(
              Text(
                    ' Order Details',
                    style: AppTextStyles.heading2.copyWith(
                      color: Colors.white,
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                // ),
                Spacer(),

                IconButton(
                  onPressed: () => Navigator.pop(context),
                  icon: Icon(Icons.close, color: Colors.white),
                ),
              ],
            ),
          ),

          // Content
          Flexible(
            child: SingleChildScrollView(
              padding: EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Order Info Section
                  _buildSection(
                    icon: Icons.info_outline,
                    title: "Order Information",
                    children: [
                      _buildDetailRow("Order ID", order.id),
                      _buildDetailRow("Status", _formatStatus(order.status)),
                      _buildDetailRow("Order Time", _formatDateTime(order.orderTime)),
                      _buildDetailRow("Address", order.deliveryAddress.fullAddress),
                      if (order.specialInstructions?.isNotEmpty == true)
                        _buildDetailRow("Special Instructions", order.specialInstructions!)
                    ],
                  ),
                  SizedBox(height: 16),

                  // Address Section
                  // _buildSection(
                  //   icon: Icons.location_on_outlined,
                  //   title: "Delivery Address",
                  //   children: [
                  //     _buildDetailRow("Address", order.deliveryAddress.fullAddress),
                  //     if (order.specialInstructions?.isNotEmpty == true)
                  //       _buildDetailRow("Special Instructions", order.specialInstructions!),
                  //   ],
                  // ),
                  // SizedBox(height: 16),

                  // Items Section
                  _buildSection(
                    icon: Icons.shopping_cart_outlined,
                    title: "Items (${order.items.length})",
                    children: [
                      if (order.items.isEmpty)
                        Text(
                          "No items in this order",
                          style: AppTextStyles.bodyText.copyWith(
                            color: Colors.grey.shade600,
                            fontStyle: FontStyle.italic,
                          ),
                        )
                      else
                        ...order.items.asMap().entries.map((entry) {
                          return _buildEnhancedItemRow(entry.value, entry.key + 1);
                        }),
                      if (order.items.isNotEmpty) ...[
                              Divider(color: Colors.grey.shade300, thickness: 1),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text("Items Subtotal:", style: AppTextStyles.bodyTextBold),
                            Text(
                              'RM ${order.items.fold(0.0, (sum, item) => sum + (item.price * item.quantity)).toStringAsFixed(2)}',
                              style: AppTextStyles.bodyTextBold.copyWith(
                                color: AppConstants.textPrimaryColor,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  // Helper for sections with a card look
  Widget _buildSection({required IconData icon, required String title, required List<Widget> children}) {
    return Container(
      padding: EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 4,
            offset: Offset(0, 2),
          ),
        ],
        border: Border.all(color: Colors.grey.shade200),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(icon, color: AppConstants.primaryColor, size: 18),
              SizedBox(width: 6),
              Text(
                title,
                style: AppTextStyles.heading3.copyWith(
                  color: AppConstants.primaryColor,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
          SizedBox(height: 8),
          ...children,
        ],
      ),
    );
  }

  String _formatStatus(OrderStatus status) {
    return status.toString().split('.').last;
  }

  String _formatDateTime(DateTime dt) {
    return "${dt.day}/${dt.month}/${dt.year} ${dt.hour}:${dt.minute.toString().padLeft(2, '0')}";
  }


    Widget _buildDetailRow(String label, String value) {
      return Padding(
        padding: EdgeInsets.symmetric(vertical: 1,horizontal: 3),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.end,

          children: [
            SizedBox(
              width: 100,
              child: Text(
                '$label:',
                style: AppTextStyles.bodyTextBold.copyWith(fontSize: 12),

              ),
            ),
            Expanded(
              child: Text(
                value,
                style: AppTextStyles.bodyText.copyWith(fontSize: 12),

              ),
            ),
          ],
        ),
      );
    }

    Widget _buildEnhancedItemRow(OrderItem item, int itemNumber) {
      return Container(
        margin: EdgeInsets.only(bottom: 8),
        padding: EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(10),
          border: Border.all(color: Colors.grey.shade200),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.05),
              offset: Offset(0, 2),
              blurRadius: 4,
              spreadRadius: 0,
            ),
          ],
        ),
        child: Row(
          children: [
            // Item Number
            Container(
              width: 20,
              height: 20,
              decoration: BoxDecoration(
                color: AppConstants.primaryColor,
                borderRadius: BorderRadius.circular(15),
              ),
              child: Center(
                child: Text(
                  '$itemNumber',
                  style: AppTextStyles.bodyText.copyWith(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                    fontSize: 12,
                  ),
                ),
              ),
            ),
            SizedBox(width: AppDimensions.spacingSmall),
            
            // Item Details
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    item.productName,
                    style: AppTextStyles.bodyTextBold.copyWith(
                      fontSize: 12,
                    ),
                  ),
                  // SizedBox(height: 2),
                  Row(
                    children: [
                      Text(
                        'Qty: ${item.quantity}',
                        style: AppTextStyles.bodyText.copyWith(
                          color: Colors.grey.shade600,
                          fontSize: 10,
                        ),
                      ),
                      // SizedBox(width: 10),
                      // Text(
                      //   'RM${item.price.toStringAsFixed(2)}per unit',
                      //   style: AppTextStyles.bodyText.copyWith(
                      //     color: Colors.grey.shade600,
                      //     fontSize: 14,
                      //   ),
                      // ),
                    ],
                  ),
                ],
              ),
            ),
            
            // Item Total
            Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text(
                  'Total',
                  style: AppTextStyles.bodyText.copyWith(
                    color: Colors.grey.shade600,
                    fontSize: 10,
                  ),
                ),
                Text(
                  'RM ${(item.price * item.quantity).toStringAsFixed(2)}',

                  style: AppTextStyles.heading3.copyWith(
                    color: AppConstants.textPrimaryColor,
                    fontWeight: FontWeight.bold,
                    fontSize: 12,

                  ),
                ),
                
              ],
            ),
          ],
        ),
      );
    }
  }