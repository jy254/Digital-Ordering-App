import 'package:flutter/material.dart';
import '../../core/constants.dart';
import '../../core/dimensions.dart';
import '../../core/text_styles.dart';
import '../../models/order.dart';
import '../../services/navigation_service.dart';
import '../../widgets/platform_aware_widget.dart';

class OrderDetailsScreen extends StatefulWidget {
  final String? orderId;
  
  const OrderDetailsScreen({super.key, this.orderId});

  @override
  State<OrderDetailsScreen> createState() => _OrderDetailsScreenState();
}

class _OrderDetailsScreenState extends State<OrderDetailsScreen> {
  late Order mockOrder;
  
  @override
  void initState() {
    super.initState();
    _initializeMockOrder();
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
        OrderItem(
          productId: '3',
          productName: 'Premium Bananas',
          price: 6.99,
          quantity: 3,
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
      orderTime: DateTime.now().subtract(const Duration(hours: 2)),
      subtotal: 34.48,
      deliveryFee: 3.99,
      serviceFee: 2.52,
      tax: 5.00,
      discountAmount: 0.0,
      totalAmount: 45.99,
      status: OrderStatus.confirmed,
      estimatedDeliveryMinutes: 30,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppConstants.getSurfaceColor(context),
      appBar: PlatformAppBar(
        title: 'Order Details',
        backgroundColor: AppConstants.getBackgroundColor(context),
        foregroundColor: AppConstants.getTextColor(context),
        automaticallyImplyLeading: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(AppDimensions.spacingMedium),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildOrderHeader(),
            const SizedBox(height: AppDimensions.spacingMedium),
            _buildOrderItems(),
            const SizedBox(height: AppDimensions.spacingMedium),
            _buildDeliveryDetails(),
            const SizedBox(height: AppDimensions.spacingMedium),
            _buildPaymentDetails(),
            const SizedBox(height: AppDimensions.spacingMedium),
            _buildOrderSummary(),
            const SizedBox(height: AppDimensions.spacingMedium),
            _buildActionButtons(),
          ],
        ),
      ),
    );
  }

  Widget _buildOrderHeader() {
    return Container(
      padding: const EdgeInsets.all(AppDimensions.spacingSmall),
      decoration: BoxDecoration(
        color: AppConstants.getBackgroundColor(context),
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
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Order #${mockOrder.id}',
                style: AppTextStyles.heading3.copyWith(
                  color: AppConstants.getTextColor(context),
                  fontSize: 21,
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
          // const SizedBox(height: AppDimensions.spacingXSmall),
          Text(
            'Ordered ${_formatOrderTime(mockOrder.orderTime)}',
            style: AppTextStyles.bodyTextGrey.copyWith(
              fontSize: 12,
              // color: AppConstants.lightTextColor,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildOrderItems() {
    return Container(
      padding: const EdgeInsets.all(AppDimensions.spacingSmall),
      decoration: BoxDecoration(
        color: AppConstants.getBackgroundColor(context),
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
            ' Order Items',
            style: AppTextStyles.heading2.copyWith(
              color: AppConstants.getTextColor(context),
              fontSize: 20,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: AppDimensions.spacingXSmall),
          ...mockOrder.items.map((item) => _buildOrderItem(item)),
        ],
      ),
    );
  }

  Widget _buildOrderItem(OrderItem item) {
    return Container(
      margin: const EdgeInsets.only(bottom: AppDimensions.spacingSmall),
      padding: const EdgeInsets.all(AppDimensions.spacingMedium),
      decoration: BoxDecoration(
        color: AppConstants.getSurfaceColor(context),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          Container(
            width: 35,
            height: 30,
            decoration: BoxDecoration(
              color: AppConstants.primaryColor.withOpacity(0.1),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Icon(
              Icons.shopping_basket,
              color:AppConstants.primaryColor,
              size: 20,
            ),
          ),
          const SizedBox(width: AppDimensions.spacingSmall),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  item.productName,
                  style: AppTextStyles.bodyText.copyWith(
                    color: AppConstants.getTextColor(context),
                    fontWeight: FontWeight.w600,
                    fontSize: 14,
                  ),
                ),
                Text(
                  'Qty: ${item.quantity}',
                  style: AppTextStyles.labelText.copyWith(
                    fontSize: 11,
                    color: AppConstants.getTextSecondaryColor(context),
                  ),
                ),
              ],
            ),
          ),
          Text(
            'RM${(item.price * item.quantity).toStringAsFixed(2)}',
            style: AppTextStyles.labelText.copyWith(
              color: AppConstants.primaryColor,
              fontSize: 13,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDeliveryDetails() {
    return Container(
      padding: const EdgeInsets.all(AppDimensions.spacingMedium),
      decoration: BoxDecoration(
        color: AppConstants.getBackgroundColor(context),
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
            ' Delivery Details',
            style: AppTextStyles.heading2.copyWith(
              color: AppConstants.getTextColor(context),
              fontWeight: FontWeight.w600,
              fontSize: 20,
            ),
          ),
          const SizedBox(height: AppDimensions.spacingXSmall),
          Container(
            padding: const EdgeInsets.all(AppDimensions.spacingSmall),
            decoration: BoxDecoration(
              color: AppConstants.getSurfaceColor(context),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Row(

            children: [
              Container(
            width: 35,
            height: 30,
            decoration: BoxDecoration(
              color: AppConstants.primaryColor.withOpacity(0.1),
              borderRadius: BorderRadius.circular(8),
            ),
            child: 
              Icon(
                Icons.location_on,
                color: AppConstants.primaryColor,
                size: 20,
              ),
              ),
              const SizedBox(width: AppDimensions.spacingSmall),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      mockOrder.deliveryAddress.label,
                      style: AppTextStyles.labelText.copyWith(
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    Text(
                      mockOrder.deliveryAddress.fullAddress,
                      style: AppTextStyles.bodyText.copyWith(
                        color: AppConstants.getTextSecondaryColor(context),
                      ),
                    ),
                    if (mockOrder.deliveryAddress.landmark != null)
                      Text(
                        'Landmark: ${mockOrder.deliveryAddress.landmark}',
                        style: AppTextStyles.labelText.copyWith(
                          color: AppConstants.getTextSecondaryColor(context),
                          fontStyle: FontStyle.italic,
                        ),
                      ),
                  ],
                ),
              ),
            ],
          ),
          )
        ],
      ),
    );
  }

  Widget _buildPaymentDetails() {
    return Container(
      padding: const EdgeInsets.all(AppDimensions.spacingMedium),
      decoration: BoxDecoration(
        color: AppConstants.getBackgroundColor(context),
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
            'Payment Method',
            style: AppTextStyles.heading2.copyWith(
              color: AppConstants.getTextColor(context),
              fontWeight: FontWeight.w600,
              fontSize: 20,
            ),
          ),
          const SizedBox(height: AppDimensions.spacingXSmall),
          Container(
            padding: const EdgeInsets.all(AppDimensions.spacingSmall),
            decoration: BoxDecoration(
              color: AppConstants.getSurfaceColor(context),
              borderRadius: BorderRadius.circular(12),
            ),
            child:
            Row(
            children: [
              Icon(
                Icons.payment,
                color: AppConstants.primaryColor,
                size: 20,
              ),
              const SizedBox(width: AppDimensions.spacingSmall),
              Expanded(
                child: Text(
                  mockOrder.paymentMethod.lastFourDigits != null
                      ? '${mockOrder.paymentMethod.displayName} ****${mockOrder.paymentMethod.lastFourDigits}'
                      : mockOrder.paymentMethod.displayName,
                  style: AppTextStyles.bodyText.copyWith(
                    color: AppConstants.getTextColor(context),
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),
          )
        ],
      ),
    );
  }

  Widget _buildOrderSummary() {
    return Container(
      padding: const EdgeInsets.all(AppDimensions.spacingMedium),
      decoration: BoxDecoration(
        color: AppConstants.getBackgroundColor(context),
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
            'Order Summary',
            style: AppTextStyles.heading2.copyWith(
              color: AppConstants.getTextColor(context),
              fontWeight: FontWeight.w600,
              fontSize: 20,

            ),
          ),
          const SizedBox(height: AppDimensions.spacingMedium),
          _buildSummaryRow('Subtotal', '\$${mockOrder.subtotal.toStringAsFixed(2)}'),
          _buildSummaryRow('Delivery Fee', '\$${mockOrder.deliveryFee.toStringAsFixed(2)}'),
          _buildSummaryRow('Service Fee', '\$${mockOrder.serviceFee.toStringAsFixed(2)}'),
          _buildSummaryRow('Tax', '\$${mockOrder.tax.toStringAsFixed(2)}'),
          if (mockOrder.discountAmount > 0)
            _buildSummaryRow('Discount', '-\$${mockOrder.discountAmount.toStringAsFixed(2)}', isDiscount: true),
          const Divider(),
          _buildSummaryRow(
            'Total',
            '\$${mockOrder.totalAmount.toStringAsFixed(2)}',
            isTotal: true,
          ),
        ],
      ),
    );
  }

  Widget _buildSummaryRow(String label, String value, {bool isTotal = false, bool isDiscount = false}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: AppTextStyles.bodyText.copyWith(
              fontWeight: isTotal ? FontWeight.w600 : FontWeight.normal,
              color: isTotal ? AppConstants.getTextColor(context) : AppConstants.getTextSecondaryColor(context),
            ),
          ),
          Text(
            value,
            style: AppTextStyles.bodyText.copyWith(
              fontWeight: isTotal ? FontWeight.w600 : FontWeight.normal,
              color: isTotal
                  ? AppConstants.primaryColor
                  : isDiscount
                      ? Colors.green
                      : AppConstants.getTextColor(context),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildActionButtons() {
    return Column(
      children: [
        // Track Order Button
        // SizedBox(
        //   width: double.infinity,
        //   child: ElevatedButton(
        //     onPressed: () {
        //       NavigationService().navigateToOrderTracking(orderId: mockOrder.id);
        //     },
        //     style: ElevatedButton.styleFrom(
        //       backgroundColor: AppConstants.primaryColor,
        //       foregroundColor: Colors.white,
        //       elevation: 2,
        //       shape: RoundedRectangleBorder(
        //         borderRadius: BorderRadius.circular(14),
        //       ),
        //       padding: const EdgeInsets.symmetric(
        //         vertical: 16,
        //         horizontal: 24,
        //       ),
        //     ),
        //     child: Row(
        //       mainAxisAlignment: MainAxisAlignment.center,
        //       children: [
        //         const Icon(
        //           Icons.track_changes,
        //           size: 18,
        //           color: Colors.white,
        //         ),
        //         const SizedBox(width: 10),
        //         Text(
        //           'Track Order',
        //           style: TextStyle(
        //             color: Colors.white,
        //             fontWeight: FontWeight.w600,
        //             fontSize: 16,
        //           ),
        //         ),
        //       ],
        //     ),
        //   ),
        // ),
        // const SizedBox(height: AppDimensions.spacingSmall),
        // Continue Shopping Button
        SizedBox(
          width: double.infinity,
          child: ElevatedButton(
            onPressed: () {
              NavigationService().navigateToHome();
            },
            style: OutlinedButton.styleFrom(
              foregroundColor: AppConstants.getBackgroundColor(context),
              side: BorderSide(color: AppConstants.primaryColor),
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
                  Icons.shopping_bag_outlined,
                  size: 18,
                  color: AppConstants.getBackgroundColor(context),
                ),
                const SizedBox(width: 10),
                Text(
                  'Continue Shopping',
                  style: TextStyle(
                    color: AppConstants.getBackgroundColor(context),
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

  Color _getStatusColor(OrderStatus status) {
    switch (status) {
      case OrderStatus.pending:
        return Colors.orange;
      case OrderStatus.confirmed:
        return Colors.blue;
      case OrderStatus.preparing:
        return Colors.purple;
      case OrderStatus.outForDelivery:
        return Colors.indigo;
      case OrderStatus.delivered:
        return Colors.green;
      case OrderStatus.cancelled:
        return Colors.red;
      default:
        return AppConstants.lightTextColor;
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
      default:
        return 'Unknown';
    }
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
}