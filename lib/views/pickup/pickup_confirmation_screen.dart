import 'package:flutter/material.dart';
import 'package:vag2_app/core/constants.dart';
import 'package:vag2_app/core/dimensions.dart';
import 'package:vag2_app/core/text_styles.dart';
import 'package:vag2_app/widgets/platform_aware_widget.dart';
import 'package:vag2_app/services/navigation_service.dart';

class PickupConfirmationScreen extends StatefulWidget {
  final String orderId;
  final List<Map<String, dynamic>> orderItems;
  final double totalAmount;
  final String pickupLocation;
  final String pickupTime;

  const PickupConfirmationScreen({
    super.key,
    required this.orderId,
    required this.orderItems,
    required this.totalAmount,
    required this.pickupLocation,
    required this.pickupTime,
  });

  @override
  State<PickupConfirmationScreen> createState() => _PickupConfirmationScreenState();
}

class _PickupConfirmationScreenState extends State<PickupConfirmationScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppConstants.surfaceColor,
      appBar: PlatformAppBar(
        title: 'Pickup Confirmation',
        backgroundColor: AppConstants.backgroundColor,
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(AppDimensions.spacingMedium),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Success Icon
            Center(
              child: Container(
                width: 80,
                height: 80,
                decoration: BoxDecoration(
                  color: AppConstants.successColor?.withOpacity(0.1) ?? Colors.green.withOpacity(0.1),
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  Icons.check_circle,
                  size: 50,
                  color: AppConstants.successColor ?? Colors.green,
                ),
              ),
            ),
            
            const SizedBox(height: AppDimensions.spacingLarge),
            
            // Order Details
            _buildOrderDetailsCard(),
            
            const SizedBox(height: AppDimensions.spacingMedium),
            
            // Pickup Information
            _buildPickupInfoCard(),
            
            const SizedBox(height: AppDimensions.spacingLarge),
            
            // Confirm Pickup Button
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {
                  _confirmPickup();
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
                    const Icon(
                      Icons.store,
                      size: 18,
                      color: Colors.white,
                    ),
                    const SizedBox(width: 10),
                    Text(
                      'Confirm Pickup',
                      style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.w600,
                        fontSize: 16,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
  
  Widget _buildOrderDetailsCard() {
    return Container(
      padding: EdgeInsets.all(AppDimensions.spacingMedium),
      decoration: BoxDecoration(
        color: Colors.white,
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
            'Order Details',
            style: AppTextStyles.heading2.copyWith(
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: AppDimensions.spacingMedium),
          
          // Order ID
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Order ID:',
                style: AppTextStyles.bodyText.copyWith(
                  fontWeight: FontWeight.w500,
                ),
              ),
              Text(
                widget.orderId,
                style: AppTextStyles.bodyText.copyWith(
                  color: AppConstants.primaryColor,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
          
          const SizedBox(height: AppDimensions.spacingSmall),
          
          // Total Amount
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Total Amount:',
                style: AppTextStyles.bodyText.copyWith(
                  fontWeight: FontWeight.w500,
                ),
              ),
              Text(
                'RM${widget.totalAmount.toStringAsFixed(2)}',
                style: AppTextStyles.bodyText.copyWith(
                  color: AppConstants.primaryColor,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
          
          const SizedBox(height: AppDimensions.spacingMedium),
          
          // Order Items
          Text(
            'Items (${widget.orderItems.length}):',
            style: AppTextStyles.bodyText.copyWith(
              fontWeight: FontWeight.w500,
            ),
          ),
          const SizedBox(height: AppDimensions.spacingSmall),
          
          ...widget.orderItems.map((item) => Padding(
            padding: const EdgeInsets.only(bottom: 4),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Text(
                    '${item['quantity']}x ${item['name']}',
                    style: AppTextStyles.bodyText,
                  ),
                ),
                Text(
                  'RM${(item['price'] * item['quantity']).toStringAsFixed(2)}',
                  style: AppTextStyles.bodyText,
                ),
              ],
            ),
          )),
        ],
      ),
    );
  }
  
  Widget _buildPickupInfoCard() {
    return Container(
      padding: EdgeInsets.all(AppDimensions.spacingMedium),
      decoration: BoxDecoration(
        color: Colors.white,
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
            'Pickup Information',
            style: AppTextStyles.heading2.copyWith(
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: AppDimensions.spacingMedium),
          
          // Pickup Location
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
                      'Pickup Location',
                      style: AppTextStyles.labelText.copyWith(
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    Text(
                      widget.pickupLocation,
                      style: AppTextStyles.bodyText.copyWith(
                        color: AppConstants.lightTextColor,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          
          const SizedBox(height: AppDimensions.spacingMedium),
          
          // Pickup Time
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
                      'Pickup Time',
                      style: AppTextStyles.labelText.copyWith(
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    Text(
                      widget.pickupTime,
                      style: AppTextStyles.bodyText.copyWith(
                        color: AppConstants.lightTextColor,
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
  
  void _confirmPickup() {
    // Show confirmation and navigate to home
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Pickup confirmed! We\'ll prepare your order.'),
        backgroundColor: AppConstants.successColor,
        behavior: SnackBarBehavior.floating,
      ),
    );
    
    // Navigate to home after confirmation
    Future.delayed(Duration(milliseconds: 1500), () {
      NavigationService().navigateToHome();
    });
  }
}