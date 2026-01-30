import 'package:flutter/material.dart';
import 'dart:async';
import '../../core/constants.dart';
import '../../core/dimensions.dart';
import '../../core/text_styles.dart';
import '../../models/order.dart';
import '../../services/navigation_service.dart';
import '../../widgets/platform_aware_widget.dart';

class OrderTrackingScreen extends StatefulWidget {
  final String? orderId;
  
  const OrderTrackingScreen({super.key, this.orderId});

  @override
  State<OrderTrackingScreen> createState() => _OrderTrackingScreenState();
}

class _OrderTrackingScreenState extends State<OrderTrackingScreen> {
  // Properly organized variables
  late Order mockOrder;
  Timer? _refreshTimer;
  bool _autoMode = true;
  
  @override
  void initState() {
    super.initState();
    _initializeMockOrder();
    _startAutoRefresh();
  }
  
  @override
  void dispose() {
    _refreshTimer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: PlatformAppBar(
        title: 'Order Tracking',
        backgroundColor: AppConstants.getBackgroundColor(context),
        foregroundColor:AppConstants.getIconColor(context),
        automaticallyImplyLeading: true,
        // Removed the live indicator actions
      ),
      body: RefreshIndicator(
        onRefresh: _refreshOrderStatus,
        child: SingleChildScrollView(
          physics: const AlwaysScrollableScrollPhysics(),
          padding: const EdgeInsets.all(AppDimensions.spacingMedium),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildOrderInfoCard(),
              const SizedBox(height: AppDimensions.spacingMedium),
              _buildOrderTimeline(),
              const SizedBox(height: AppDimensions.spacingMedium),
              _buildDeliveryInfo(),
              const SizedBox(height: AppDimensions.spacingMedium),
              _buildActionButtons(),
            ],
          ),
        ),
      ),
    );
  }

  // Add missing refresh method for pull-to-refresh
  Future<void> _refreshOrderStatus() async {
    await Future.delayed(const Duration(milliseconds: 800));
    if (mounted) {
      setState(() {
        _simulateOrderProgress();
      });
    }
  }

  void _initializeMockOrder() {
    mockOrder = Order(
      id: widget.orderId ?? 'ORD${DateTime.now().millisecondsSinceEpoch.toString().substring(8)}',
      items: [
        OrderItem(
          productId: '1',
          productName: 'Fresh Vegetables Mix',
          price: 12.99,
          quantity: 2,
        ),
        OrderItem(
          productId: '2',
          productName: 'Organic Apples',
          price: 8.50,
          quantity: 1,
        ),
      ],
      deliveryAddress: DeliveryAddress(
        id: 'addr1',
        label: 'Home',
        fullAddress: '123 Main Street, Apt 4B, New York, NY 10001',
        landmark: 'Near Central Park',
      ),
      paymentMethod: PaymentMethod(
        id: 'pm1',
        type: 'card',
        displayName: 'Credit Card',
        lastFourDigits: '1234',
      ),
      orderTime: DateTime.now().subtract(const Duration(minutes: 1)),
      subtotal: 34.48,
      deliveryFee: 3.99,
      serviceFee: 2.52,
      tax: 5.00,
      discountAmount: 0.0,
      totalAmount: 45.99,
      status: OrderStatus.pending,
      estimatedDeliveryMinutes: 30,
    );
  }
  
  void _startAutoRefresh() {
    if (_autoMode) {
      _refreshTimer = Timer.periodic(const Duration(seconds: 2), (timer) {
        if (mounted) {
          setState(() {
            _simulateOrderProgress();
          });
        }
      });
    }
  }
  
  // void _updateOrderStatus() {
  //   setState(() {
  //     _initializeMockOrder();
  //     // Simulate order progression
  //     _simulateOrderProgress();
  //   });
  // }
  
  void _simulateOrderProgress() {
    // Define the normal progression order
    const normalProgression = [
      OrderStatus.pending,
      OrderStatus.confirmed,
      OrderStatus.preparing,
      OrderStatus.outForDelivery,
      OrderStatus.delivered,
    ];
    
    final currentIndex = normalProgression.indexOf(mockOrder.status);
    if (currentIndex >= 0 && currentIndex < normalProgression.length - 1) {
      mockOrder = mockOrder.copyWith(
        status: normalProgression[currentIndex + 1]
      );
    }
  }
  
  Widget _buildOrderInfoCard() {
    return Container(
      padding: const EdgeInsets.all(AppDimensions.spacingMedium),
      decoration: BoxDecoration(
        color: AppConstants.getCardColor(context),
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: AppConstants.getDividerColor(context),
            offset: const Offset(0, 2),
            blurRadius: 10,
            spreadRadius: 0,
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
                'Order #${mockOrder.id}',
                style: AppTextStyles.subheading.copyWith(
                  color : AppConstants.getTextColor(context),
                  fontWeight: FontWeight.w600,
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 6,
                ),
                decoration: BoxDecoration(
                  color: _getStatusColor(mockOrder.status).withOpacity(0.1),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  _getStatusText(mockOrder.status),
                  style: AppTextStyles.labelText.copyWith(
                    color: _getStatusColor(mockOrder.status),
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),
          
          const SizedBox(height: AppDimensions.spacingSmall),
          
          Row(
            children: [
              Icon(
                Icons.access_time,
                size: 16,
                color: AppConstants.getTextColor(context),
              ),
              const SizedBox(width: 4),
              Text(
                'Ordered ${_formatOrderTime(mockOrder.orderTime)}',
                style: AppTextStyles.bodyText.copyWith(
                  color: AppConstants.getTextColor(context),
                ),
              ),
            ],
          ),
          
          const SizedBox(height: AppDimensions.spacingSmall),
          
          Row(
            children: [
              Icon(
                Icons.receipt_long,
                size: 16,
                color: AppConstants.getTextColor(context),
              ),
              const SizedBox(width: 4),
              Text(
                'Total: \$${mockOrder.totalAmount.toStringAsFixed(2)}',
                style: AppTextStyles.bodyText.copyWith(
                  color: AppConstants.getTextColor(context),
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
       ) ],
        
      ),
    );
  }
  
  Widget _buildOrderTimeline() {
    final statuses = [
      {'status': OrderStatus.pending, 'title': 'Order Placed', 'subtitle': 'We have received your order'},
      {'status': OrderStatus.confirmed, 'title': 'Order Confirmed', 'subtitle': 'Your order has been confirmed'},
      {'status': OrderStatus.preparing, 'title': 'Order in Transit', 'subtitle': 'Your order is being prepared'},
      {'status': OrderStatus.outForDelivery, 'title': 'Out for Delivery', 'subtitle': 'Your order is on the way'},
      {'status': OrderStatus.delivered, 'title': 'Delivered', 'subtitle': 'Order has been delivered'},
    ];
    
    return Container(
      padding: const EdgeInsets.all(AppDimensions.spacingMedium),
      decoration: BoxDecoration(
        color:AppConstants.getCardColor(context),
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            offset: const Offset(0, 2),
            blurRadius: 10,
            spreadRadius: 0,
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Order Status',
            style: AppTextStyles.heading2.copyWith(
              fontWeight: FontWeight.w600,
              color : AppConstants.getTextColor(context),
            ),
          ),
          
          const SizedBox(height: AppDimensions.spacingMedium),
          
         ...statuses.asMap().entries.map((entry) {
            final index = entry.key;
            final statusData = entry.value;
            final status = statusData['status'] as OrderStatus;
            final isCompleted = _isStatusCompleted(status, mockOrder.status); // Add mockOrder.status as second parameter
            final isCurrent = status == mockOrder.status;
            final isLast = index == statuses.length - 1;
            
            return _buildTimelineItem(
              title: statusData['title'] as String,
              subtitle: statusData['subtitle'] as String,
              isCompleted: _isStatusCompleted(status, mockOrder.status),
              isCurrent: isCurrent,
              isLast: isLast,
            );
          }),
        ],
      ),
    );
  }
  
  Widget _buildTimelineItem({
    required String title,
    required String subtitle,
    required bool isCompleted,
    required bool isCurrent,
    required bool isLast,
  }) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Column(
          children: [
            Container(
              width: 24,
              height: 24,
              decoration: BoxDecoration(
                color: isCompleted || isCurrent 
                    ? AppConstants.primaryColor 
                    : AppConstants.lightTextColor.withOpacity(0.3),
                shape: BoxShape.circle,
              ),
              child: isCompleted
                  ?  Icon(
                      Icons.check,
                      color: AppConstants.getCardColor(context),
                      size: 16,
                    )
                  : isCurrent
                      ? Container(
                          margin: const EdgeInsets.all(6),
                          decoration:  BoxDecoration(
                            color: AppConstants.getCardColor(context),
                            shape: BoxShape.circle,
                          ),
                        )
                      : null,
            ),
            if (!isLast)
              Container(
                width: 2,
                height: 40,
                color: isCompleted
                    ? AppConstants.primaryColor
                    : AppConstants.lightTextColor.withOpacity(0.3),
              ),
          ],
        ),
        
        const SizedBox(width: AppDimensions.spacingMedium),
        
        Expanded(
          child: Padding(
            padding: const EdgeInsets.only(bottom: AppDimensions.spacingMedium),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: AppTextStyles.bodyText.copyWith(
                    fontWeight: FontWeight.w600,
                    color: isCompleted || isCurrent
                        ? AppConstants.getTextColor(context)
                        : AppConstants.getSecondaryTextColor(context),
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  subtitle,
                  style: AppTextStyles.labelText.copyWith(
                    color: AppConstants.getSecondaryTextColor(context),
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
  
  Widget _buildDeliveryInfo() {
    return Container(
      padding: const EdgeInsets.all(AppDimensions.spacingMedium),
      decoration: BoxDecoration(
        color:AppConstants.getCardColor(context),
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            offset: const Offset(0, 2),
            blurRadius: 10,
            spreadRadius: 0,
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Delivery Information',
            style: AppTextStyles.heading2.copyWith(
              fontWeight: FontWeight.w600,
              color: AppConstants.getTextColor(context),
            ),
          ),
          
          const SizedBox(height: AppDimensions.spacingMedium),
          
          Row(
            children: [
              Icon(
                Icons.location_on,
                color: AppConstants.primaryColor,
                size: 20,
              ),
              const SizedBox(width: AppDimensions.spacingSmall),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Delivery Address',
                      style: AppTextStyles.labelText.copyWith(
                        fontWeight: FontWeight.w600,
                        color: AppConstants.getTextColor(context),
                      ),
                    ),
                    Text(
                      mockOrder.deliveryAddress.fullAddress,
                      style: AppTextStyles.bodyText.copyWith(
                        color: AppConstants.getSecondaryTextColor(context),
                      ),
                    ),
                    if (mockOrder.deliveryAddress.landmark != null)
                      Text(
                        'Landmark: ${mockOrder.deliveryAddress.landmark}',
                        style: AppTextStyles.labelText.copyWith(
                          color: AppConstants.lightTextColor,
                          fontStyle: FontStyle.italic,
                        ),
                      ),
                  ],
                ),
              ),
            ],
          ),
          
          const SizedBox(height: AppDimensions.spacingMedium),
          
          // Payment Method Info
          Row(
            children: [
              Icon(
                Icons.payment,
                color: AppConstants.primaryColor,
                size: 20,
              ),
              const SizedBox(width: AppDimensions.spacingSmall),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Payment Method',
                      style: AppTextStyles.labelText.copyWith(
                        fontWeight: FontWeight.w600,
                        color : AppConstants.getTextColor(context),
                      ),
                    ),
                    Text(
                      mockOrder.paymentMethod.lastFourDigits != null
                          ? '${mockOrder.paymentMethod.displayName} ****${mockOrder.paymentMethod.lastFourDigits}'
                          : mockOrder.paymentMethod.displayName,
                      style: AppTextStyles.bodyText.copyWith(
                        color: AppConstants.getSecondaryTextColor(context),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          
          const SizedBox(height: AppDimensions.spacingMedium),
          
          if (mockOrder.estimatedDeliveryMinutes != null)
            Row(
              children: [
                Icon(
                  Icons.schedule,
                  color: AppConstants.primaryColor,
                  size: 20,
                ),
                const SizedBox(width: AppDimensions.spacingSmall),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Estimated Delivery',
                        style: AppTextStyles.labelText.copyWith(
                          fontWeight: FontWeight.w600,
                          color: AppConstants.getTextColor(context),
                        ),
                      ),
                      Text(
                        '${mockOrder.estimatedDeliveryMinutes} minutes',
                        style: AppTextStyles.bodyText.copyWith(
                          color: AppConstants.getSecondaryTextColor(context),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
        ],
      ),
    );
  }

  Widget _buildActionButtons() {
    return Column(
      children: [
        // Mode Toggle
        _buildModeToggle(),
        const SizedBox(height: AppDimensions.spacingMedium),
        
        // Manual Controls (only show when auto mode is off)
        if (!_autoMode) ...[
          _buildManualControls(),
          const SizedBox(height: AppDimensions.spacingMedium),
        ],
        
        // Delivery Actions (rating for delivered orders)
        _buildDeliveryActions(),
        const SizedBox(height: AppDimensions.spacingMedium),
        
        // Order Confirmation Button (replaced Continue Shopping)
        SizedBox(
          width: double.infinity,
          child: ElevatedButton(
            onPressed: () {
              _showOrderConfirmationDialog();
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: AppConstants.primaryColor,
              foregroundColor: Colors.white,
              elevation: 2,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(14),
              ),
              padding: const EdgeInsets.symmetric(
                vertical: 16,
                horizontal: 24,
              ),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                 Icon(
                  Icons.check_circle_outline,
                  size: 18,
                  color: AppConstants.getCardColor(context),
                ),
                const SizedBox(width: 10),
                Text(
                  'Order Confirmation',
                  style: TextStyle(
                    color: AppConstants.getCardColor(context),
                    fontWeight: FontWeight.w600,
                    fontSize: 16,
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
  
  // Add this method after the _buildActionButtons method
  Widget _buildModeToggle() {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: AppDimensions.spacingMedium,
        vertical: AppDimensions.spacingSmall,
      ),
      decoration: BoxDecoration(
        color:AppConstants.getCardColor(context),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey[300]!),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            'Auto Progress Mode',
            style: AppTextStyles.bodyText.copyWith(
              fontWeight: FontWeight.w600,
              color : AppConstants.getTextColor(context)
            ),
          ),
          Switch(
            value: _autoMode,
            onChanged: (value) {
              setState(() {
                _autoMode = value;
                if (_autoMode) {
                  _startAutoRefresh();
                } else {
                  _refreshTimer?.cancel();
                }
              });
            },
            activeColor: AppConstants.primaryColor,
          ),
        ],
      ),
    );
  }
  
  // Add the new Order Confirmation Dialog
  void _showOrderConfirmationDialog() {
  String selectedRating = '';
  String complaintText = '';
  bool showComplaintField = false;

  showDialog(
    context: context,
    builder: (BuildContext context) {
      return StatefulBuilder(
        builder: (context, setState) {
          return AlertDialog(
            // MODIFICATION START: The title is now a Row to include the close button.
            title: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Order Confirmation',
                  style: AppTextStyles.subheading.copyWith(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color : AppConstants.getTextColor(context)

                  ),
                ),
                IconButton(
                  icon: const Icon(Icons.close),
                  onPressed: () => Navigator.of(context).pop(),
                  splashRadius: 20, // Optional: for a cleaner tap effect
                ),
              ],
            ),
            // MODIFICATION END
            content: SingleChildScrollView(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Please rate your order experience:',
                    style: AppTextStyles.bodyText.copyWith(color: AppConstants.getTextColor(context)),
                  ),
                  const SizedBox(height: 16),

                  // Rating Options: Low → Medium → High
                  Column(
                    children: [
                      _buildRatingOption(
                        'Low',
                        Icons.sentiment_dissatisfied,
                        Colors.red,
                        selectedRating == 'Low',
                        () => setState(() => selectedRating = 'Low'),
                      ),
                      const SizedBox(height: 8),
                      _buildRatingOption(
                        'Medium',
                        Icons.sentiment_neutral,
                        Colors.orange,
                        selectedRating == 'Medium',
                        () => setState(() => selectedRating = 'Medium'),
                      ),
                      const SizedBox(height: 8),
                      _buildRatingOption(
                        'High',
                        Icons.sentiment_very_satisfied,
                        Colors.green,
                        selectedRating == 'High',
                        () => setState(() => selectedRating = 'High'),
                      ),
                    ],
                  ),

                  const SizedBox(height: 20),

                  // Complaint Button
                  SizedBox(
                    width: double.infinity,
                    child: OutlinedButton.icon(
                      onPressed: () {
                        setState(() {
                          showComplaintField = !showComplaintField;
                        });
                      },
                      icon: Icon(
                        showComplaintField ? Icons.close : Icons.report_problem,
                        color: Colors.red,
                      ),
                      label: Text(
                        showComplaintField ? 'Cancel Complaint' : 'File a Complaint',
                        style: TextStyle(color: Colors.red),
                      ),
                      style: OutlinedButton.styleFrom(
                        side: BorderSide(color: Colors.red),
                      ),
                    ),
                  ),

                  // Complaint Text Field
                  if (showComplaintField) ...[
                    const SizedBox(height: 12),
                    TextField(
                      maxLines: 3,
                      decoration: InputDecoration(
                        hintText: 'Describe your complaint...',
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(8),
                        ),
                        contentPadding: EdgeInsets.all(12),
                      ),
                      onChanged: (value) {
                        complaintText = value;
                      },
                    ),
                  ],
                ],
              ),
            ),
            actions: [
              // REMOVED: The original 'Cancel' TextButton has been removed from here.
              // TextButton(
              //   onPressed: () => Navigator.of(context).pop(),
              //   child: Text('Cancel'),
              // ),
              TextButton(
                onPressed: () {
                  Navigator.of(context).pop();
                  _skipRating();
                },
                child: Text(
                  'Skip Rating',
                  style: TextStyle(color: AppConstants.lightTextColor),
                ),
              ),
              ElevatedButton(
                onPressed: selectedRating.isNotEmpty ? () {
                  Navigator.of(context).pop();
                  _submitRatingAndComplaint(selectedRating, complaintText, showComplaintField);
                } : null,
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppConstants.primaryColor,
                ),
                child: Text(
                  'Submit',
                  style: TextStyle(color: Colors.white),
                ),
              ),
            ],
          );
        },
      );
    },
  );
}
  
  // Helper method to build rating options
  Widget _buildRatingOption(
    String label,
    IconData icon,
    Color color,
    bool isSelected,
    VoidCallback onTap,
  ) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.symmetric(vertical: 12, horizontal: 16),
        decoration: BoxDecoration(
          color: isSelected ? color.withOpacity(0.1) : Colors.grey[50],
          border: Border.all(
            color: isSelected ? color : Colors.grey.withOpacity(0.3),
            width: isSelected ? 2 : 1,
          ),
          borderRadius: BorderRadius.circular(8),
        ),
        child: Row(
          children: [
            Icon(
              icon,
              color: isSelected ? color : Colors.grey,
              size: 24,
            ),
            const SizedBox(width: 12),
            Text(
              label,
              style: TextStyle(
                color: isSelected ? color : Colors.grey[700],
                fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                fontSize: 16,
              ),
            ),
            Spacer(),
            if (isSelected)
              Icon(
                Icons.check_circle,
                color: color,
                size: 20,
              ),
          ],
        ),
      ),
    );
  }
  
  // Submit rating and complaint, then redirect to home
  void _submitRatingAndComplaint(String rating, String complaint, bool hasComplaint) {
    // Show success message
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          hasComplaint && complaint.isNotEmpty
              ? 'Thank you for your $rating rating and feedback!'
              : 'Thank you for your $rating rating!',
        ),
        backgroundColor: AppConstants.successColor,
        behavior: SnackBarBehavior.floating,
      ),
    );
    
    // Redirect to Home Page after a short delay
    Future.delayed(Duration(milliseconds: 1500), () {
      NavigationService().navigateToHome();
    });
  }
  
  // Skip rating and redirect to home
  void _skipRating() {
    // Show confirmation message
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Order confirmed without rating.'),
        backgroundColor: AppConstants.primaryColor,
        behavior: SnackBarBehavior.floating,
      ),
    );
    
    // Redirect to Home Page after a short delay
    Future.delayed(Duration(milliseconds: 1500), () {
      NavigationService().navigateToHome();
    });
  }

  Widget _buildManualControls() {
    return Container(
      padding: const EdgeInsets.all(AppDimensions.spacingXSmall),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          ElevatedButton(
            onPressed: _previousStatus,
            child: Text('Previous'),
          ),
          ElevatedButton(
            onPressed: _nextStatus,
            child: Text('Next Status'),
          ),
          ElevatedButton(
            onPressed: _resetStatus,
            child: Text('Reset'),
          ),
        ],
      ),
    );
  }

  Widget _buildDeliveryActions() {
    if (mockOrder.status == OrderStatus.delivered) {
      return Container(
        padding: const EdgeInsets.all(AppDimensions.spacingMedium),
        child: Column(
          children: [
            Text('Order delivered successfully!'),
            const SizedBox(height: AppDimensions.spacingMedium),
            // ElevatedButton(
            //   onPressed: () => _showRatingDialog(),
            //   child: Text('Rate Your Experience'),
            // ),
          ],
        ),
      );
    }
    return const SizedBox.shrink();
  }

  void _previousStatus() {
    final currentIndex = OrderStatus.values.indexOf(mockOrder.status);
    // Define the normal progression order (excluding cancelled)
    const normalProgression = [
      OrderStatus.pending,
      OrderStatus.confirmed,
      OrderStatus.preparing,
      OrderStatus.outForDelivery,
      OrderStatus.delivered,
    ];
    
    final currentProgressionIndex = normalProgression.indexOf(mockOrder.status);
    if (currentProgressionIndex > 0) {
      setState(() {
        mockOrder = mockOrder.copyWith(
          status: normalProgression[currentProgressionIndex - 1]
        );
      });
    }
  }
  
  void _nextStatus() {
    final currentIndex = OrderStatus.values.indexOf(mockOrder.status);
    // Define the normal progression order (excluding cancelled)
    const normalProgression = [
      OrderStatus.pending,
      OrderStatus.confirmed,
      OrderStatus.preparing,
      OrderStatus.outForDelivery,
      OrderStatus.delivered,
    ];
    
    final currentProgressionIndex = normalProgression.indexOf(mockOrder.status);
    if (currentProgressionIndex >= 0 && currentProgressionIndex < normalProgression.length - 1) {
      setState(() {
        mockOrder = mockOrder.copyWith(
          status: normalProgression[currentProgressionIndex + 1]
        );
      });
    }
  }
  
  void _resetStatus() {
    setState(() {
      mockOrder = mockOrder.copyWith(status: OrderStatus.pending);
      // Reset order time to simulate a fresh order
      mockOrder = mockOrder.copyWith(
        orderTime: DateTime.now().subtract(const Duration(minutes: 1))
      );
    });
  }
  
  void _showRatingDialog() {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        int rating = 5;
        return StatefulBuilder(
          builder: (context, setState) {
            return AlertDialog(
              title: Text('Rate Your Experience'),
              content: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text('How was your order experience?'),
                  const SizedBox(height: 16),
                  Row( // <-- USE A Row TO GUARANTEE A SINGLE LINE
                  mainAxisAlignment: MainAxisAlignment.center,
                    children: List.generate(5, (index) {
                      return IconButton(
                       padding: EdgeInsets.zero,
                      constraints: const BoxConstraints(),
                        onPressed: () {
                          setState(() {
                            rating = index + 1;
                          });
                        },
                        icon: Icon(
                          index < rating ? Icons.star : Icons.star_border,
                          color: Colors.amber,
                          size: 30,
                        ),
                      );
                    }),
                  ),
                ],
              ),
              actions: [
                TextButton(
                  onPressed: () => Navigator.of(context).pop(),
                  child: Text('Cancel'),
                ),
                ElevatedButton(
                  onPressed: () {
                    Navigator.of(context).pop();
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text('Thank you for your $rating-star rating!'),
                        backgroundColor: AppConstants.successColor,
                      ),
                    );
                  },
                  child: Text('Submit'),
                ),
              ],
            );
          },
        );
      },
    );
  }
}

// Move the extension outside the class but inside the file
extension OrderCopyWith on Order {
  Order copyWith({
    String? id,
    List<OrderItem>? items,
    DeliveryAddress? deliveryAddress,
    PaymentMethod? paymentMethod,
    DateTime? orderTime,
    DateTime? scheduledDeliveryTime,
    String? specialInstructions,
    double? subtotal,
    double? deliveryFee,
    double? serviceFee,
    double? tax,
    double? discountAmount,
    double? totalAmount,
    OrderStatus? status,
    String? trackingId,
    Voucher? appliedVoucher,
    int? estimatedDeliveryMinutes,
  }) {
    return Order(
      id: id ?? this.id,
      items: items ?? this.items,
      deliveryAddress: deliveryAddress ?? this.deliveryAddress,
      paymentMethod: paymentMethod ?? this.paymentMethod,
      orderTime: orderTime ?? this.orderTime,
      scheduledDeliveryTime: scheduledDeliveryTime ?? this.scheduledDeliveryTime,
      specialInstructions: specialInstructions ?? this.specialInstructions,
      subtotal: subtotal ?? this.subtotal,
      deliveryFee: deliveryFee ?? this.deliveryFee,
      serviceFee: serviceFee ?? this.serviceFee,
      tax: tax ?? this.tax,
      discountAmount: discountAmount ?? this.discountAmount,
      totalAmount: totalAmount ?? this.totalAmount,
      status: status ?? this.status,
      trackingId: trackingId ?? this.trackingId,
      appliedVoucher: appliedVoucher ?? this.appliedVoucher,
      estimatedDeliveryMinutes: estimatedDeliveryMinutes ?? this.estimatedDeliveryMinutes,
    );
  }
}

Color _getStatusColor(OrderStatus status) {
  switch (status) {
    case OrderStatus.pending:
      return AppConstants.warningColor ?? Colors.orange;
    case OrderStatus.confirmed:
      return AppConstants.infoColor ?? Colors.blue;
    case OrderStatus.preparing:
      return AppConstants.primaryColor;
    case OrderStatus.outForDelivery:
      return AppConstants.secondaryColor ?? Colors.purple;
    case OrderStatus.delivered:
      return AppConstants.successColor ?? Colors.green;
    case OrderStatus.cancelled:
      return AppConstants.errorColor ?? Colors.red;
  }
}

String _getStatusText(OrderStatus status) {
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
  }
}

bool _isStatusCompleted(OrderStatus status, OrderStatus currentStatus) {
  final statusIndex = OrderStatus.values.indexOf(status);
  final currentIndex = OrderStatus.values.indexOf(currentStatus);
  return statusIndex < currentIndex;
}

String _formatOrderTime(DateTime orderTime) {
  final now = DateTime.now();
  final difference = now.difference(orderTime);
  
  if (difference.inMinutes < 60) {
    return '${difference.inMinutes} minutes ago';
  } else if (difference.inHours < 24) {
    return '${difference.inHours} hours ago';
  } else {
    return '${difference.inDays} days ago';
  }
}