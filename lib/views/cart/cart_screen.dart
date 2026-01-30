import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:vag2_app/providers/cart_provider.dart';
import 'package:vag2_app/providers/checkout_provider.dart';
import 'package:vag2_app/widgets/custom_bottom_nav_bar.dart';
import 'package:vag2_app/widgets/platform_aware_widget.dart';
import 'package:vag2_app/core/constants.dart';
import 'package:vag2_app/core/dimensions.dart';
import 'package:vag2_app/core/text_styles.dart';
import 'package:vag2_app/services/navigation_service.dart';
import 'package:vag2_app/views/payment/payment_gateway_screen.dart';

class CartScreen extends StatefulWidget {
  const CartScreen({super.key});

  @override
  State<CartScreen> createState() => _CartScreenState();
}

class _CartScreenState extends State<CartScreen> {
  int _currentIndex = 2; // Cart tab index
  String _selectedShippingOption = 'delivery'; // 'delivery' or 'pickup'
  final TextEditingController _voucherController = TextEditingController();

  void _updateQuantity(String productId, int quantity) {
    final cartProvider = Provider.of<CartProvider>(context, listen: false);
    cartProvider.updateQuantity(productId, quantity);
    
    if (quantity > 0) {
      final product = cartProvider.getProduct(productId);
      if (product != null) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('${product.name} quantity updated'),
            backgroundColor: AppConstants.successColor,
            duration: const Duration(seconds: 2),
            behavior: SnackBarBehavior.floating,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(AppConstants.getPlatformBorderRadius(context)),
            ),
          ),
        );
      }
    }
  }

  void _removeItem(String productId) {
    final cartProvider = Provider.of<CartProvider>(context, listen: false);
    final product = cartProvider.getProduct(productId);
    
    cartProvider.removeFromCart(productId);
    
    if (product != null) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('${product.name} removed from cart'),
          backgroundColor: AppConstants.errorColor,
          duration: const Duration(seconds: 2),
          behavior: SnackBarBehavior.floating,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppConstants.getPlatformBorderRadius(context)),
          ),
          action: SnackBarAction(
            label: 'Undo',
            textColor: AppConstants.getCardColor(context),
            onPressed: () {
              cartProvider.addToCart(product);
            },
          ),
        ),
      );
    }
  }

  void _placeOrderAndTrack(CartProvider cartProvider, CheckoutProvider checkoutProvider) {
    // Validate shipping option
    if (_selectedShippingOption.isEmpty) {
      _showErrorSnackBar('Please select a shipping option');
      return;
    }
    
    // Validate payment method selection
    if (checkoutProvider.selectedPaymentMethod == null) {
      _showErrorSnackBar('Please select a payment method');
      return;
    }
    
    // Navigate to payment gateway with shipping option
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => PaymentGatewayScreen(
          totalAmount: checkoutProvider.calculateTotal(cartProvider.totalPrice),
          selectedPaymentMethodId: checkoutProvider.selectedPaymentMethod!.id,
          shippingOption: _selectedShippingOption,
        ),
      ),
    );
  }

  void _showErrorSnackBar(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: AppConstants.errorColor,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppConstants.getPlatformBorderRadius(context)),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppConstants.getSurfaceColor(context),
      appBar: PlatformAppBar(
        title: 'Shopping Cart',
        backgroundColor: AppConstants.getBackgroundColor(context),
      ),
      body: Consumer2<CartProvider, CheckoutProvider>(
        builder: (context, cartProvider, checkoutProvider, child) {
          if (cartProvider.items.isEmpty) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.shopping_cart_outlined,
                    size: 80,
                    color: AppConstants.getIconColor(context),
                  ),
                  SizedBox(height: AppDimensions.spacingMedium),
                  Text(
                    'Your cart is empty',
                    style: AppTextStyles.heading2.copyWith(
                      color: AppConstants.getTextSecondaryColor(context),
                    ),
                  ),
                  SizedBox(height: AppDimensions.spacingSmall),
                  Text(
                    'Add some delicious items to get started',
                    style: AppTextStyles.bodyText.copyWith(
                      color: AppConstants.getTextSecondaryColor(context),
                    ),
                  ),
                  Container(
                    margin: EdgeInsets.symmetric(
                      horizontal: AppDimensions.spacingMedium,
                      vertical: AppDimensions.spacingMedium,
                    ),
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: [
                          AppConstants.primaryColor,
                          AppConstants.primaryColor.withOpacity(0.8),
                        ],
                        begin: Alignment.centerLeft,
                        end: Alignment.centerRight,
                      ),
                      borderRadius: BorderRadius.circular(25),
                      boxShadow: [
                        BoxShadow(
                          color: AppConstants.primaryColor.withOpacity(0.3),
                          blurRadius: 8,
                          offset: Offset(0, 4),
                        ),
                      ],
                    ),
                    child: Material(
                      color: Colors.transparent,
                      child: InkWell(
                        borderRadius: BorderRadius.circular(25),
                        onTap: () {
                          final navigationService = NavigationService();
                          navigationService.navigateToHome();
                        },
                        child: Padding(
                          padding: EdgeInsets.symmetric(
                            horizontal: AppDimensions.spacingLarge,
                            vertical: AppDimensions.spacingMedium,
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text(
                                'Start Shopping',
                                style: AppTextStyles.bodyText.copyWith(
                                  color: AppConstants.getCardColor(context),
                                  fontWeight: FontWeight.w600,
                                  fontSize: 20,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            );
          }
          return Column(
            children: [
              // Cart Items List
              Expanded(
                child: SingleChildScrollView(
                  padding: EdgeInsets.all(AppDimensions.spacingMedium),
                  child: Column(
                    children: [
                      // Cart Items with Fruit Display and Quantity Controls
                      ListView.builder(
                        shrinkWrap: true,
                        physics: NeverScrollableScrollPhysics(),
                        itemCount: cartProvider.cartItems.length,
                        itemBuilder: (context, index) {
                          final productId = cartProvider.cartItems.keys.elementAt(index);
                          final quantity = cartProvider.cartItems[productId]!;
                          final product = cartProvider.getProduct(productId);
                          
                          if (product == null) return SizedBox.shrink();
                       
                          return Container(
                            margin: EdgeInsets.only(bottom: AppDimensions.spacingMedium),
                            decoration: BoxDecoration(
                              color: AppConstants.getCardColor(context),
                              borderRadius: BorderRadius.circular(AppConstants.getPlatformBorderRadius(context)),
                              border: Border.all(color: AppConstants.getBorderColor(context)),
                              boxShadow: [
                                BoxShadow(
                                  color: AppConstants.getDividerColor(context),
                                  spreadRadius: 1,
                                  blurRadius: 4,
                                  offset: Offset(0, 2),
                                ),
                              ],
                            ),
                            child: Padding(
                              padding: EdgeInsets.all(AppDimensions.spacingMedium),
                              child: Row(
                                children: [
                                  // Product Image
                                  ClipRRect(
                                    borderRadius: BorderRadius.circular(AppConstants.getPlatformBorderRadius(context)),
                                    child: Image.asset(
                                      product.image,
                                      width: 80,
                                      height: 80,
                                      fit: BoxFit.cover,
                                    ),
                                  ),
                                  SizedBox(width: AppDimensions.spacingMedium),
                                  // Product Details
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          product.name,
                                          style: AppTextStyles.subheading.copyWith(
                                            fontWeight: FontWeight.bold,
                    color : AppConstants.getTextColor(context)
,
                                          ),
                                          maxLines: 2,
                                          overflow: TextOverflow.ellipsis,
                                        ),
                                        SizedBox(height: AppDimensions.spacingXSmall),
                                        Text(
                                          'RM${product.price.toStringAsFixed(2)}/${product.unit}',
                                          style: AppTextStyles.bodyText.copyWith(
                                            color: AppConstants.primaryColor,
                                            fontWeight: FontWeight.w500,
                                          ),
                                        ),
                                        SizedBox(height: AppDimensions.spacingSmall),
                                        // Quantity Controls
                                        Row(
                                          children: [
                                            Container(
                                              decoration: BoxDecoration(
                                                color: AppConstants.surfaceColor,
                                                borderRadius: BorderRadius.circular(AppConstants.getPlatformBorderRadius(context)),
                                                border: Border.all(
                                                  color: AppConstants.getBorderColor(context),
                                                ),
                                              ),
                                              child: Row(
                                                mainAxisSize: MainAxisSize.min,
                                                children: [
                                                  // Decrease Button
                                                  Material(
                                                    color: Colors.transparent,
                                                    child: InkWell(
                                                      borderRadius: BorderRadius.circular(AppConstants.getPlatformBorderRadius(context)),
                                                      onTap: quantity > 1 ? () => _updateQuantity(productId, quantity - 1) : null,
                                                      child: Container(
                                                        padding: EdgeInsets.all(8),
                                                        child: Icon(
                                                          Icons.remove,
                                                          size: 16,
                                                          color: quantity > 1 ? AppConstants.primaryColor : AppConstants.getIconColor(context),
                                                        ),
                                                      ),
                                                    ),
                                                  ),
                                                  // Quantity Display
                                                  Container(
                                                    padding: EdgeInsets.symmetric(
                                                      horizontal: AppDimensions.spacingSmall,
                                                      vertical: 8,
                                                    ),
                                                    child: Text(
                                                      quantity.toString(),
                                                      style: AppTextStyles.bodyText.copyWith(
                                                        fontWeight: FontWeight.w600,
                                                      ),
                                                    ),
                                                  ),
                                                  // Increase Button
                                                  Material(
                                                    color: Colors.transparent,
                                                    child: InkWell(
                                                      borderRadius: BorderRadius.circular(AppConstants.getPlatformBorderRadius(context)),
                                                      onTap: () => _updateQuantity(productId, quantity + 1),
                                                      child: Container(
                                                        padding: EdgeInsets.all(8),
                                                        child: Icon(
                                                          Icons.add,
                                                          size: 16,
                                                          color: AppConstants.primaryColor,
                                                        ),
                                                      ),
                                                    ),
                                                  ),
                                                ],
                                              ),
                                            ),
                                            Spacer(),
                                            // Delete Button
                                            Material(
                                              color: Colors.transparent,
                                              child: InkWell(
                                                borderRadius: BorderRadius.circular(AppConstants.getPlatformBorderRadius(context)),
                                                onTap: () => _removeItem(productId),
                                                child: Container(
                                                  padding: EdgeInsets.all(8),
                                                  decoration: BoxDecoration(
                                                    color: Colors.red[50],
                                                    borderRadius: BorderRadius.circular(AppConstants.getPlatformBorderRadius(context)),
                                                  ),
                                                  child: Icon(
                                                    Icons.delete_outline,
                                                    size: 20,
                                                    color: Colors.red[600],
                                                  ),
                                                ),
                                              ),
                                            ),
                                          ],
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          );
                        },
                      ),
                      
                      // SizedBox(height: AppDimensions.spacingSmall),
                      
                      // 1. Shipping Options Section
                      _buildShippingOptionsSection(),
                      
                      SizedBox(height: AppDimensions.spacingMedium),
                      
                      // 2. Voucher Section
                      _buildVoucherSection(checkoutProvider),
                      
                      SizedBox(height: AppDimensions.spacingMedium),
                      
                      // 3. Payment Methods Section
                      _buildPaymentMethodsSection(checkoutProvider),
                      
                      SizedBox(height: AppDimensions.spacingMedium),
                      
                      // 4. Payment Details Section (Always Open)
                      _buildPaymentDetailsSection(cartProvider, checkoutProvider),
                      
                      SizedBox(height: AppDimensions.spacingLarge),
                    ],
                  ),
                ),
              ),
              
              // Sticky Bottom: Place Order Button
              _buildPlaceOrderButton(cartProvider, checkoutProvider),
            ],
          );
        },
      ),
      bottomNavigationBar: CustomBottomNavBar(
        currentIndex: _currentIndex,
        onTap: (index) => setState(() => _currentIndex = index),
      ),
    );
  }

  // 1. Shipping Options Section
  Widget _buildShippingOptionsSection() {
    return Container(
      decoration: BoxDecoration(
        color: AppConstants.getCardColor(context),
        borderRadius: BorderRadius.circular(AppConstants.getPlatformBorderRadius(context)),
        border: Border.all(color: AppConstants.getDividerColor(context)),
        boxShadow: [
          BoxShadow(
            color: AppConstants.getDividerColor(context),
            spreadRadius: 1,
            blurRadius: 4,
            offset: Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        children: [
          // Header
          Container(
            padding: EdgeInsets.all(AppDimensions.spacingSmall),
            decoration: BoxDecoration(
              border: Border(
                bottom: BorderSide(
                  color: AppConstants.getDividerColor(context),
                  width: 1,
                ),
              ),
            ),
            child: Row(
              children: [
                Icon(
                  Icons.local_shipping_outlined,
                  color: AppConstants.primaryColor,
                  size: 20,
                ),
                SizedBox(width: AppDimensions.spacingXSmall),
                Text(
                  'Shipping Options',
                  style: AppTextStyles.subheading.copyWith(
                    fontWeight: FontWeight.w600,
                    color : AppConstants.getTextColor(context)
,
                  ),
                ),
              ],
            ),
          ),
          
          // Shipping Options
          Padding(
            padding: EdgeInsets.all(AppDimensions.spacingSmall),
            child: Column(
              children: [
                // Delivery Option
                _buildShippingOption(
                  'delivery',
                  'Delivery',
                  'Get it delivered to your doorstep',
                  Icons.delivery_dining,
                  'RM 5',
                ),
                SizedBox(height: AppDimensions.spacingSmall),
                // Pickup Option
                _buildShippingOption(
                  'pickup',
                  'Pickup',
                  'Collect from our store',
                  Icons.store,
                  'Free',
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildShippingOption(String value, String title, String subtitle, IconData icon, String price) {
    final isSelected = _selectedShippingOption == value;
    
    return Container(
      decoration: BoxDecoration(
        color: isSelected ? AppConstants.primaryColor.withOpacity(0.1) : AppConstants.getSurfaceColor(context),
        borderRadius: BorderRadius.circular(AppConstants.getPlatformBorderRadius(context)),
        border: Border.all(
          color: isSelected ? AppConstants.primaryColor : AppConstants.getBorderColor(context),
          width: isSelected ? 2 : 1,
        ),
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(AppConstants.getPlatformBorderRadius(context)),
          onTap: () {
            setState(() {
              _selectedShippingOption = value;
            });
          },
          child: Padding(
            padding: EdgeInsets.all(AppDimensions.spacingXSmall),
            child: Row(
              children: [
                Icon(
                  icon,
                  color: isSelected ? AppConstants.primaryColor : AppConstants.getTextSecondaryColor(context),
                  size: 24,
                ),
                SizedBox(width: AppDimensions.spacingSmall),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        title,
                        style: AppTextStyles.subheading.copyWith(
                          fontSize: 15,
                          fontWeight: FontWeight.w600,
                          color: isSelected ? AppConstants.primaryColor : AppConstants.getTextPrimaryColor(context),
                        ),
                      ),
                      // SizedBox(height: 2),
                      Text(
                        subtitle,
                        style: AppTextStyles.bodyText.copyWith(
                          color: AppConstants.getTextSecondaryColor(context),
                          fontSize: 10,
                        ),
                      ),
                    ],
                  ),
                ),
                Text(
                  price,
                  style: AppTextStyles.bodyText.copyWith(
                    color: isSelected ? AppConstants.primaryColor : AppConstants.getTextSecondaryColor(context),
                    fontWeight: FontWeight.w600,
                  ),
                ),
                SizedBox(width: AppDimensions.spacingSmall),
                Container(
                  width: 20,
                  height: 20,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    border: Border.all(
                      color: isSelected ? AppConstants.primaryColor : AppConstants.getIconColor(context),
                      width: 2,
                    ),
                    color: isSelected ? AppConstants.primaryColor : Colors.transparent,
                  ),
                  child: isSelected
                      ? Icon(
                          Icons.check,
                          size: 12,
                          color: AppConstants.getCardColor(context),
                        )
                      : null,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  // 2. Voucher Section
  Widget _buildVoucherSection(CheckoutProvider checkoutProvider) {
    return Container(
      decoration: BoxDecoration(
        color: AppConstants.getCardColor(context),
        borderRadius: BorderRadius.circular(AppConstants.getPlatformBorderRadius(context)),
        border: Border.all(color: AppConstants.getDividerColor(context)),
        boxShadow: [
          BoxShadow(
            color: AppConstants.getDividerColor(context),
            spreadRadius: 1,
            blurRadius: 4,
            offset: Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        children: [
          // Header
          Container(
            padding: EdgeInsets.all(AppDimensions.spacingSmall),
            decoration: BoxDecoration(
              border: Border(
                bottom: BorderSide(
                  color: AppConstants.getDividerColor(context),
                  width: 1,
                ),
              ),
            ),
            child: Row(
              children: [
                Icon(
                  Icons.local_offer_outlined,
                  color: AppConstants.primaryColor,
                  size: 20,
                ),
                SizedBox(width: AppDimensions.spacingXSmall),
                Text(
                  'Vouchers & Offers',
                  style: AppTextStyles.subheading.copyWith(
                    fontWeight: FontWeight.w600,
                    color : AppConstants.getTextColor(context)
,
                  ),
                ),
              ],
            ),
          ),
          
          // Applied Voucher or Input
          Padding(
            padding: EdgeInsets.all(AppDimensions.spacingSmall),
            child: checkoutProvider.appliedVoucher != null
                ? _buildAppliedVoucher(checkoutProvider)
                : _buildVoucherInput(checkoutProvider),
          ),
          
          // Available Vouchers
          if (checkoutProvider.appliedVoucher == null)
            _buildAvailableVouchers(checkoutProvider),
        ],
      ),
    );
  }

  Widget _buildAppliedVoucher(CheckoutProvider checkoutProvider) {
    final voucher = checkoutProvider.appliedVoucher!;
    return Container(
      padding: EdgeInsets.all(AppDimensions.spacingSmall),
      decoration: BoxDecoration(
        color: Colors.green[50],
        borderRadius: BorderRadius.circular(AppConstants.getPlatformBorderRadius(context)),
        border: Border.all(color: Colors.green[200]!),
      ),
      child: Row(
        children: [
          Icon(
            Icons.check_circle,
            color: Colors.green[600],
            size: 20,
          ),
          SizedBox(width: AppDimensions.spacingSmall),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  voucher.title,
                  style: AppTextStyles.bodyText.copyWith(
                    fontWeight: FontWeight.w600,
                    color: Colors.green[700],
                  ),
                ),
                Text(
                  voucher.description,
                  style: AppTextStyles.bodyText.copyWith(
                    fontSize: 12,
                    color: Colors.green[600],
                  ),
                ),
              ],
            ),
          ),
          TextButton(
            onPressed: () {
              checkoutProvider.removeVoucher();
              _voucherController.clear();
            },
            child: Text(
              'Remove',
              style: AppTextStyles.bodyText.copyWith(
                color: Colors.red[600],
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildVoucherInput(CheckoutProvider checkoutProvider) {
    return Row(
      children: [
        Expanded(
          child: TextField(
            controller: _voucherController,
            decoration: InputDecoration(
              hintText: 'Enter voucher code',
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(AppConstants.getPlatformBorderRadius(context)),
                borderSide: BorderSide(color: AppConstants.getBorderColor(context)),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(AppConstants.getPlatformBorderRadius(context)),
                borderSide: BorderSide(color: AppConstants.primaryColor),
              ),
              contentPadding: EdgeInsets.symmetric(
                horizontal: AppDimensions.spacingMedium,
                vertical: AppDimensions.spacingXSmall,
              ),
            ),
          ),
        ),
        SizedBox(width: AppDimensions.spacingSmall),
        ElevatedButton(
          onPressed: () {
            if (_voucherController.text.isNotEmpty) {
              try {
                checkoutProvider.applyVoucher(_voucherController.text);
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text('Voucher applied successfully!'),
                    backgroundColor: Colors.green,
                    behavior: SnackBarBehavior.floating,
                  ),
                );
              } catch (e) {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text(e.toString().replaceAll('Exception: ', '')),
                    backgroundColor: AppConstants.errorColor,
                    behavior: SnackBarBehavior.floating,
                  ),
                );
              }
            }
          },
          style: ElevatedButton.styleFrom(
            backgroundColor: AppConstants.primaryColor,
            foregroundColor: AppConstants.getCardColor(context),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(AppConstants.getPlatformBorderRadius(context)),
            ),
          ),
          child: Text('Apply'),
        ),
      ],
    );
  }

  Widget _buildAvailableVouchers(CheckoutProvider checkoutProvider) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: EdgeInsets.symmetric(
            horizontal: AppDimensions.spacingLarge,
            vertical: AppDimensions.spacingXSmall,
          ),
          child: Text(
            'Available Vouchers',
            style: AppTextStyles.bodyText.copyWith(
              fontWeight: FontWeight.w600,
              color: AppConstants.getTextSecondaryColor(context),
            ),
          ),
        ),
        ...checkoutProvider.availableVouchers.map((voucher) => 
          Container(
            margin: EdgeInsets.symmetric(
              horizontal: AppDimensions.spacingSmall,
              vertical: AppDimensions.spacingXSmall,
            ),
            padding: EdgeInsets.all(AppDimensions.spacingXSmall),
            decoration: BoxDecoration(
              color: Colors.orange[50],
              borderRadius: BorderRadius.circular(AppConstants.getPlatformBorderRadius(context)),
              border: Border.all(color: Colors.orange[200]!),
            ),
            child: Row(
              children: [
                Icon(
                  Icons.local_offer,
                  color: Colors.orange[600],
                  size: 16,
                ),
                SizedBox(width: AppDimensions.spacingXSmall),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        voucher.title,
                        style: AppTextStyles.bodyText.copyWith(
                          fontWeight: FontWeight.w600,
                          fontSize: 12,
                        ),
                      ),
                      Text(
                        voucher.description,
                        style: AppTextStyles.bodyText.copyWith(
                          fontSize: 10,
                          color: AppConstants.getTextSecondaryColor(context),
                        ),
                      ),
                    ],
                  ),
                ),
                TextButton(
                  onPressed: () {
                    _voucherController.text = voucher.code;
                    try {
                      checkoutProvider.applyVoucher(voucher.code);
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text('Voucher applied successfully!'),
                          backgroundColor: Colors.green,
                          behavior: SnackBarBehavior.floating,
                        ),
                      );
                    } catch (e) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text(e.toString().replaceAll('Exception: ', '')),
                          backgroundColor: AppConstants.errorColor,
                          behavior: SnackBarBehavior.floating,
                        ),
                      );
                    }
                  },
                  child: Text(
                    'Use',
                    style: AppTextStyles.bodyText.copyWith(
                      color: AppConstants.primaryColor,
                      fontWeight: FontWeight.w500,
                      fontSize: 12,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ).toList(),
        SizedBox(height: AppDimensions.spacingSmall),
      ],
    );
  }

  // 3. Payment Methods Section
  Widget _buildPaymentMethodsSection(CheckoutProvider checkoutProvider) {
    return Container(
      decoration: BoxDecoration(
        color: AppConstants.getCardColor(context),
        borderRadius: BorderRadius.circular(AppConstants.getPlatformBorderRadius(context)),
        border: Border.all(color: AppConstants.getDividerColor(context)),
        boxShadow: [
          BoxShadow(
            color: AppConstants.getDividerColor(context),
            spreadRadius: 1,
            blurRadius: 4,
            offset: Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        children: [
          // Header
          Container(
            padding: EdgeInsets.all(AppDimensions.spacingSmall),
            decoration: BoxDecoration(
              border: Border(
                bottom: BorderSide(
                  color: AppConstants.getDividerColor(context),
                  width: 1,
                ),
              ),
            ),
            child: Row(
              children: [
                Icon(
                  Icons.payment_outlined,
                  color: AppConstants.primaryColor,
                  size: 20,
                ),
                SizedBox(width: AppDimensions.spacingXSmall),
                Text(
                  'Payment Methods',
                  style: AppTextStyles.subheading.copyWith(
                    fontWeight: FontWeight.w600,
                    color : AppConstants.getTextColor(context),

                  ),
                ),
              ],
            ),
          ),
          
          // Payment Methods List
          Padding(
            padding: EdgeInsets.all(AppDimensions.spacingSmall),
            child: Column(
              children: checkoutProvider.paymentMethods.map((method) => 
                Container(
                  margin: EdgeInsets.only(bottom: AppDimensions.spacingSmall),
                  decoration: BoxDecoration(
                    color: checkoutProvider.selectedPaymentMethod?.id == method.id 
                        ? AppConstants.primaryColor.withOpacity(0.1) 
                        : AppConstants.getSurfaceColor(context),
                    borderRadius: BorderRadius.circular(AppConstants.getPlatformBorderRadius(context)),
                    border: Border.all(
                      color: checkoutProvider.selectedPaymentMethod?.id == method.id 
                          ? AppConstants.primaryColor 
                          : AppConstants.getBorderColor(context),
                      width: checkoutProvider.selectedPaymentMethod?.id == method.id ? 2 : 1,
                    ),
                  ),
                  child: Material(
                    color: Colors.transparent,
                    child: InkWell(
                      borderRadius: BorderRadius.circular(AppConstants.getPlatformBorderRadius(context)),
                      onTap: () {
                        checkoutProvider.selectPaymentMethod(method);
                      },
                      child: Padding(
                        padding: EdgeInsets.all(AppDimensions.spacingSmall),
                        child: Row(
                          children: [
                            Icon(
                              _getPaymentIcon(method.type),
                              color: checkoutProvider.selectedPaymentMethod?.id == method.id 
                                  ? AppConstants.primaryColor 
                                  : AppConstants.getTextSecondaryColor(context),
                              size: 24,
                            ),
                            SizedBox(width: AppDimensions.spacingMedium),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    method.displayName,
                                    style: AppTextStyles.bodyText.copyWith(
                                      fontWeight: FontWeight.w600,
                                      color: checkoutProvider.selectedPaymentMethod?.id == method.id 
                                          ? AppConstants.primaryColor 
                                          : AppConstants.getTextPrimaryColor(context),
                                    ),
                                  ),
                                  if (method.lastFourDigits != null)
                                    Text(
                                      'Ending in ${method.lastFourDigits}',
                                      style: AppTextStyles.bodyText.copyWith(
                                        color: AppConstants.getTextSecondaryColor(context),
                                        fontSize: 12,
                                      ),
                                    ),
                                ],
                              ),
                            ),
                            if (method.isDefault)
                              Container(
                                padding: EdgeInsets.symmetric(
                                  horizontal: 8,
                                  vertical: 4,
                                ),
                                decoration: BoxDecoration(
                                  color: AppConstants.primaryColor,
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                child: Text(
                                  'Default',
                                  style: AppTextStyles.bodyText.copyWith(
                                    color: AppConstants.getCardColor(context),
                                    fontSize: 10,
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                              ),
                            SizedBox(width: AppDimensions.spacingSmall),
                            Container(
                              width: 20,
                              height: 20,
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                border: Border.all(
                                  color: checkoutProvider.selectedPaymentMethod?.id == method.id 
                                      ? AppConstants.primaryColor 
                                      : AppConstants.getIconColor(context),
                                  width: 2,
                                ),
                                color: checkoutProvider.selectedPaymentMethod?.id == method.id 
                                    ? AppConstants.primaryColor 
                                    : Colors.transparent,
                              ),
                              child: checkoutProvider.selectedPaymentMethod?.id == method.id
                                  ? Icon(
                                      Icons.check,
                                      size: 12,
                                      color: AppConstants.getCardColor(context),
                                    )
                                  : null,
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              ).toList(),
            ),
          ),
        ],
      ),
    );
  }

  // 4. Payment Details Section (Always Open - No Collapse)
  Widget _buildPaymentDetailsSection(CartProvider cartProvider, CheckoutProvider checkoutProvider) {
    return Container(
      decoration: BoxDecoration(
        color: AppConstants.getCardColor(context),
        borderRadius: BorderRadius.circular(AppConstants.getPlatformBorderRadius(context)),
        border: Border.all(color: AppConstants.getDividerColor(context)),
        boxShadow: [
          BoxShadow(
            color: AppConstants.getDividerColor(context),
            spreadRadius: 1,
            blurRadius: 4,
            offset: Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        children: [
          // Header (Always visible)
          Container(
            padding: EdgeInsets.all(AppDimensions.spacingMedium),
            decoration: BoxDecoration(
              border: Border(
                bottom: BorderSide(
                  color: Colors.grey.withOpacity(0.1),
                  width: 1,
                ),
              ),
            ),
            child: Row(
              children: [
                Icon(
                  Icons.receipt_long,
                  color: AppConstants.primaryColor,
                  size: 20,
                ),
                SizedBox(width: AppDimensions.spacingXSmall),
                Text(
                  'Payment Details',
                  style: AppTextStyles.subheading.copyWith(
                    fontWeight: FontWeight.w600,
                    color : AppConstants.getTextColor(context),
                  ),
                ),
                // Spacer(),
                // Text(
                //   'RM${checkoutProvider.calculateTotal(cartProvider.totalPrice).toStringAsFixed(2)}',
                //   style: AppTextStyles.subheading.copyWith(
                //     fontWeight: FontWeight.bold,
                //     color: AppConstants.primaryColor,
                //   ),
                // ),
              ],
            ),
          ),
          
          // Payment Details Content (Always Visible)
          Padding(
            padding: EdgeInsets.all(AppDimensions.spacingMedium),
            child: Column(
              children: [
                // Subtotal
                _buildPriceRow(
                  'Subtotal (${cartProvider.itemCount} items)',
                  'RM${cartProvider.totalPrice.toStringAsFixed(2)}',
                ),
                
                // Delivery Fee
                _buildPriceRow(
                  _selectedShippingOption == 'delivery' ? 'Delivery Fee' : 'Pickup Fee',
                  checkoutProvider.deliveryFee > 0 
                      ? 'RM${checkoutProvider.deliveryFee.toStringAsFixed(2)}'
                      : 'Free',
                  isGreen: checkoutProvider.deliveryFee == 0,
                ),
                
                // Service Fee
                _buildPriceRow(
                  'Service Fee',
                  'RM${checkoutProvider.calculateServiceFee(cartProvider.totalPrice).toStringAsFixed(2)}',
                ),
                
                // Tax
                _buildPriceRow(
                  'Tax & Fees',
                  'RM${checkoutProvider.calculateTax(cartProvider.totalPrice).toStringAsFixed(2)}',
                ),
                
                // Discount (if applied)
                if (checkoutProvider.appliedVoucher != null)
                  _buildPriceRow(
                    'Discount (${checkoutProvider.appliedVoucher!.code})',
                    '-RM${checkoutProvider.calculateDiscount(cartProvider.totalPrice).toStringAsFixed(2)}',
                    isGreen: true,
                  ),
                
                SizedBox(height: AppDimensions.spacingMedium),
                
                // Divider
                Container(
                  height: 1,
                  color: Colors.grey.withOpacity(0.2),
                ),
                
                SizedBox(height: AppDimensions.spacingMedium),
                
                // Total
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Total',
                      style: AppTextStyles.subheading.copyWith(
                        fontWeight: FontWeight.bold,
                    color : AppConstants.getTextColor(context)
,
                      ),
                    ),
                    Text(
                      'RM${checkoutProvider.calculateTotal(cartProvider.totalPrice).toStringAsFixed(2)}',
                      style: AppTextStyles.heading2.copyWith(
                        color: AppConstants.primaryColor,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPriceRow(String label, String value, {bool isGreen = false}) {
    return Padding(
      padding: EdgeInsets.only(bottom: AppDimensions.spacingSmall),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: AppTextStyles.bodyText.copyWith(
                                  color : AppConstants.getTextSecondaryColor(context),

            ),
          ),
          Text(
            value,
            style: AppTextStyles.bodyText.copyWith(
              color: isGreen ? Colors.green[600] :AppConstants.getTextColor(context),
              fontWeight: isGreen ? FontWeight.w500 : FontWeight.normal,
            ),
          ),
        ],
      ),
    );
  }

  // Sticky Bottom: Place Order Button
  Widget _buildPlaceOrderButton(CartProvider cartProvider, CheckoutProvider checkoutProvider) {
    return Container(
      padding: EdgeInsets.all(AppDimensions.spacingXSmall),
      decoration: BoxDecoration(
        color:AppConstants.getCardColor(context),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.2),
            spreadRadius: 1,
            blurRadius: 8,
            offset: Offset(0, -2),
          ),
        ],
      ),
      child: Row(
        children: [
          // Total price section - Left side (bigger)
          Expanded(
            flex: 3, // Takes 2/3 of the space
            child: Container(
              height: 60, // Increased height
              padding: EdgeInsets.symmetric(
                horizontal: 1, // Increased padding
                vertical: 8, // Reduced from 10 to 8
              ),
              decoration: BoxDecoration(
                color: Colors.transparent,
                borderRadius: BorderRadius.circular(12),
                
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.center, // Align to left
                children: [
                  Text(
                    '    Total Price',
                    style: AppTextStyles.bodyText.copyWith(
                      fontSize: 11, // Increased font size
                                          color : AppConstants.getTextSecondaryColor(context)

                    ),
                  ),
                  SizedBox(width:4),
                  Text(
                    'RM${checkoutProvider.calculateTotal(cartProvider.totalPrice).toStringAsFixed(2)}',
                    style: AppTextStyles.bodyText.copyWith( 
                      fontSize: 18,// Changed to heading2 for bigger text
                      fontWeight: FontWeight.bold,
                      color: AppConstants.primaryColor,
                    ),
                  ),
                ],
              ),
            ),
          ),
          SizedBox(width: AppDimensions.spacingXLarge),
          
          // Place Order button - Right side (bigger)
          Expanded(
            flex: 2, // Takes 1/3 of the space
            child: Container(
              height: 46, // Increased height to match total container
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                    AppConstants.primaryColor,
                    AppConstants.primaryColor.withOpacity(0.8),
                  ],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(10),
                boxShadow: [
                  BoxShadow(
                    color: AppConstants.primaryColor.withOpacity(0.3),
                    spreadRadius: 0,
                    blurRadius: 8,
                    offset: Offset(0, 4),
                  ),
                ],
              ),
              child: Material(
                color: Colors.transparent,
                child: InkWell(
                  onTap: () {
                    _placeOrderAndTrack(cartProvider, checkoutProvider);
                  },
                  borderRadius: BorderRadius.circular(0),
                  child: Center(
                    child: Text(
                      'Place Order',
                      style: AppTextStyles.bodyText.copyWith(
                        color: Colors.white,
                        fontWeight: FontWeight.w500,
                        fontSize: 16,
                      ),
                    ),
                  ),
                ),
              ),
              
            ),
          ),
                    SizedBox(width: AppDimensions.spacingXSmall),

        ],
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

  @override
  void dispose() {
    _voucherController.dispose();
    super.dispose();
  }
}