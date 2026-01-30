import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:vag2_app/providers/checkout_provider.dart';
import 'package:vag2_app/providers/cart_provider.dart';
import 'package:vag2_app/widgets/platform_aware_widget.dart';
import 'package:vag2_app/core/constants.dart';
import 'package:vag2_app/core/dimensions.dart';
import 'package:vag2_app/core/text_styles.dart';
import 'package:vag2_app/services/navigation_service.dart';
import 'package:vag2_app/views/pickup/pickup_confirmation_screen.dart';

class PaymentGatewayScreen extends StatefulWidget {
  final double totalAmount;
  final String selectedPaymentMethodId;
  final String? shippingOption; // Add shipping option parameter

  const PaymentGatewayScreen({
    super.key,
    required this.totalAmount,
    required this.selectedPaymentMethodId,
    this.shippingOption,
  });

  @override
  State<PaymentGatewayScreen> createState() => _PaymentGatewayScreenState();
}

class _PaymentGatewayScreenState extends State<PaymentGatewayScreen> {
  bool _isProcessing = false;
  double _progress = 0.0;
  String _currentStep = 'Initializing payment...';

  @override
  void initState() {
    super.initState();
    _startPaymentProcess();
  }

  void _startPaymentProcess() async {
    setState(() {
      _isProcessing = true;
      _currentStep = 'Connecting to payment gateway...';
      _progress = 0.2;
    });

    await Future.delayed(const Duration(seconds: 2));
    
    setState(() {
      _currentStep = 'Verifying payment method...';
      _progress = 0.4;
    });

    await Future.delayed(const Duration(seconds: 1));
    
    setState(() {
      _currentStep = 'Processing payment...';
      _progress = 0.7;
    });

    await Future.delayed(const Duration(seconds: 2));
    
    setState(() {
      _currentStep = 'Payment successful!';
      _progress = 1.0;
    });

    await Future.delayed(const Duration(seconds: 1));
    
    _completePayment();
  }

  void _completePayment() {
    final cartProvider = Provider.of<CartProvider>(context, listen: false);
    final orderId = 'ORD${DateTime.now().millisecondsSinceEpoch.toString().substring(8)}';
    
    // Get cart items BEFORE clearing the cart
    final orderItems = cartProvider.orderItems;
    
    // Clear cart after getting the items
    cartProvider.clearCart();
    
    // Navigate based on shipping option
    if (widget.shippingOption == 'pickup') {
      // Navigate to Pickup Confirmation Screen
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (context) => PickupConfirmationScreen(
            orderId: orderId,
            orderItems: orderItems.map((item) => {
              'name': item.productName,
              'quantity': item.quantity,
              'price': item.price,
            }).toList(),
            totalAmount: widget.totalAmount,
            pickupLocation: 'VAG Store - 123 Main Street, City Center',
            pickupTime: 'Ready in 30-45 minutes',
          ),
        ),
      );
    } else {
      // Navigate to order tracking for delivery
      NavigationService().navigateToOrderTracking(orderId: orderId);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppConstants.getSurfaceColor(context),
      appBar: PlatformAppBar(
        title: 'Payment Gateway',
        backgroundColor: AppConstants.getBackgroundColor(context),
        // leading: _isProcessing ? null : IconButton(
        //   icon: Icon(Icons.arrow),
        //   onPressed: () => Navigator.pop(context),
        // ),
      ),
      body: Consumer<CheckoutProvider>(
        builder: (context, checkoutProvider, child) {
          final selectedPaymentMethod = checkoutProvider.paymentMethods
              .firstWhere((pm) => pm.id == widget.selectedPaymentMethodId);
          
          return Padding(
            padding: EdgeInsets.all(AppDimensions.spacingMedium),
            child: Column(
              children: [
                // Payment Method Info
                Container(
                  padding: EdgeInsets.all(AppDimensions.spacingMedium),
                  decoration: BoxDecoration(
                    color: AppConstants.getBackgroundColor(context),
                    borderRadius: BorderRadius.circular(
                      AppConstants.getPlatformBorderRadius(context),
                    ),
                    border: Border.all(
                      color: AppConstants.primaryColor.withOpacity(0.2),
                    ),
                  ),
                  child: Row(
                    children: [
                      Container(
                        padding: EdgeInsets.all(AppDimensions.spacingSmall),
                        decoration: BoxDecoration(
                          color: AppConstants.primaryColor.withOpacity(0.1),
                          borderRadius: BorderRadius.circular(
                            AppConstants.getPlatformBorderRadius(context),
                          ),
                        ),
                        child: Icon(
                          _getPaymentIcon(selectedPaymentMethod.type),
                          color: AppConstants.primaryColor,
                          size: 24,
                        ),
                      ),
                      SizedBox(width: AppDimensions.spacingMedium),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              selectedPaymentMethod.displayName,
                              style: AppTextStyles.subheading.copyWith(
                                fontWeight: FontWeight.w600,
                                color: AppConstants.getTextColor(context)
                              ),
                            ),
                            Text(
                              'Amount: RM${widget.totalAmount.toStringAsFixed(2)}',
                              style: AppTextStyles.bodyText.copyWith(
                                color: AppConstants.getSecondaryTextColor(context),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                
                SizedBox(height: AppDimensions.spacingXLarge),
                
                // Payment Progress
                Expanded(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      // Progress Circle
                      Container(
                        width: 120,
                        height: 120,
                        child: Stack(
                          children: [
                            Center(
                              child: SizedBox(
                                width: 120,
                                height: 120,
                                child: CircularProgressIndicator(
                                  value: _progress,
                                  strokeWidth: 8,
                                  backgroundColor: AppConstants.getBorderColor(context),
                                  valueColor: AlwaysStoppedAnimation<Color>(
                                    AppConstants.primaryColor,
                                  ),
                                ),
                              ),
                            ),
                            Center(
                              child: Icon(
                                _progress == 1.0 
                                    ? Icons.check_circle
                                    : Icons.payment,
                                size: 48,
                                color: _progress == 1.0 
                                    ? AppConstants.successColor
                                    : AppConstants.primaryColor,
                              ),
                            ),
                          ],
                        ),
                      ),
                      
                      SizedBox(height: AppDimensions.spacingLarge),
                      
                      // Current Step
                      Text(
                        _currentStep,
                        style: AppTextStyles.subheading.copyWith(
                          fontWeight: FontWeight.w600,
                          color : AppConstants.getTextColor(context)
                        ),
                        textAlign: TextAlign.center,
                      ),
                      
                      SizedBox(height: AppDimensions.spacingMedium),
                      
                      // Progress Percentage
                      Text(
                        '${(_progress * 100).toInt()}%',
                        style: AppTextStyles.heading2.copyWith(
                          color: AppConstants.primaryColor,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      
                      if (_progress == 1.0) ...[
                        SizedBox(height: AppDimensions.spacingMedium),
                        Text(
                          'Redirecting to order tracking...',
                          style: AppTextStyles.bodyText.copyWith(
                            color: AppConstants.getTextSecondaryColor(context),
                          ),
                        ),
                      ],
                    ],
                  ),
                ),
                
                // Security Notice
                Container(
                  padding: EdgeInsets.all(AppDimensions.spacingMedium),
                  decoration: BoxDecoration(
                    color: AppConstants.getSurfaceColor(context),
                    borderRadius: BorderRadius.circular(
                      AppConstants.getPlatformBorderRadius(context),
                    ),
                    border: Border.all(
                      color: AppConstants.successColor.withOpacity(0.3),
                    ),
                  ),
                  child: Row(
                    children: [
                      Icon(
                        Icons.security,
                        color: AppConstants.successColor,
                        size: 20,
                      ),
                      SizedBox(width: AppDimensions.spacingSmall),
                      Expanded(
                        child: Text(
                          'Your payment is secured with 256-bit SSL encryption',
                          style: AppTextStyles.bodyText.copyWith(
                            color: AppConstants.successColor,
                            fontSize: 12,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
  
  IconData _getPaymentIcon(String type) {
    switch (type.toLowerCase()) {
      case 'card':
        return Icons.credit_card;
      case 'wallet':
        return Icons.account_balance_wallet;
      case 'cash':
        return Icons.money;
      default:
        return Icons.payment;
    }
  }
}