import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:vag2_app/models/product.dart';
import 'package:vag2_app/providers/cart_provider.dart';
import 'package:vag2_app/providers/saved_items_provider.dart';
import 'package:vag2_app/core/constants.dart';
import 'package:vag2_app/core/dimensions.dart';
import 'package:vag2_app/core/text_styles.dart';
import 'package:vag2_app/core/responsive_helper.dart';
import 'package:vag2_app/widgets/platform_aware_widget.dart';
import 'package:vag2_app/services/navigation_service.dart';

class ProductDetailScreen extends StatefulWidget {
  final Product product;

  const ProductDetailScreen({
    super.key,
    required this.product,
  });

  @override
  State<ProductDetailScreen> createState() => _ProductDetailScreenState();
}

class _ProductDetailScreenState extends State<ProductDetailScreen> {
  int _quantity = 1;

  @override
  void initState() {
    super.initState();
    // Initialize quantity with cart quantity if product is already in cart
    final cartProvider = Provider.of<CartProvider>(context, listen: false);
    _quantity = cartProvider.getQuantity(widget.product.id);
    if (_quantity == 0) _quantity = 1;
  }

  void _updateQuantity(int delta) {
    setState(() {
      _quantity = (_quantity + delta).clamp(1, 99);
    });
  }

  void _addToCart() {
    final cartProvider = Provider.of<CartProvider>(context, listen: false);
    cartProvider.addToCart(widget.product, quantity: _quantity);
    
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('${widget.product.name} added to cart'),
        backgroundColor: AppConstants.successColor,
        duration: const Duration(seconds: 2),
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppConstants.getPlatformBorderRadius(context)),
        ),
      ),
    );
  }

  void _toggleSaveItem() {
    final savedItemsProvider = Provider.of<SavedItemsProvider>(context, listen: false);
    savedItemsProvider.toggleSavedItem(widget.product);
    
    final isSaved = savedItemsProvider.isSaved(widget.product.id);
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          isSaved 
            ? '${widget.product.name} saved to favorites'
            : '${widget.product.name} removed from favorites'
        ),
        backgroundColor: isSaved ? AppConstants.successColor : AppConstants.errorColor,
        duration: const Duration(seconds: 2),
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppConstants.getPlatformBorderRadius(context)),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final screenWidth = ResponsiveHelper.getScreenWidth(context);
    final screenHeight = ResponsiveHelper.getScreenHeight(context);
    final isTablet = ResponsiveHelper.isTablet(context);
    final isDesktop = ResponsiveHelper.isDesktop(context);
    
    // Improved responsive image height with better constraints for large screens
    final imageHeight = ResponsiveHelper.getResponsiveImageHeight(
      context,
      mobile: screenHeight * 0.35, // 35% of screen height on mobile
      tablet: screenHeight * 0.32,  // 32% of screen height on tablet
      desktop: screenHeight * 0.28, // Reduced to 28% of screen height on desktop
    ).clamp(250.0, 400.0); // Reduced max height from 500 to 400
    
    // Responsive padding
    final horizontalPadding = ResponsiveHelper.getResponsivePadding(
      context,
      mobile: AppDimensions.spacingMedium,
      tablet: AppDimensions.spacingLarge,
      desktop: AppDimensions.spacingXLarge,
    );
    
    // Better content width constraints for large screens
    final maxContentWidth = isDesktop ? 600.0 : // Reduced from 800 to 600
                           isTablet ? screenWidth * 0.85 : 
                           double.infinity;
    
    return Consumer2<CartProvider, SavedItemsProvider>(
      builder: (context, cartProvider, savedItemsProvider, child) {
        final isSaved = savedItemsProvider.isSaved(widget.product.id);
        
        return Scaffold(
          appBar: PlatformAppBar(
            title: 'Product Details',
            backgroundColor: AppConstants.getBackgroundColor(context),
            foregroundColor: AppConstants.getTextPrimaryColor(context),
            leading: IconButton(
              icon: Icon(Icons.arrow_back, color: AppConstants.getTextPrimaryColor(context)),
              onPressed: () => Navigator.pop(context),
            ),
            actions: [
              Stack(
                children: [
                  Container(
                    width: 56, // Expanded pressable area
                    height: 56, // Expanded pressable area
                    child: Material(
                      color: Colors.transparent,
                      child: InkWell(
                        borderRadius: BorderRadius.circular(28),
                        onTap: () {
                          NavigationService().navigateToCart();
                        },
                        child: Center(
                          child: Icon(
                            Icons.shopping_cart_outlined,
                            color: AppConstants.getTextPrimaryColor(context),
                            size: ResponsiveHelper.getResponsiveIconSize(context),
                          ),
                        ),
                      ),
                    ),
                  ),
                  if (cartProvider.itemCount > 0)
                    Positioned(
                      right: 6,
                      top: 6,
                      child: Container(
                        padding: EdgeInsets.all(2),
                        decoration: BoxDecoration(
                          color: AppConstants.primaryColor,
                          borderRadius: BorderRadius.circular(10),
                          border: Border.all(color: AppConstants.getCardColor(context), width: 1),
                        ),
                        constraints: BoxConstraints(
                          minWidth: 18,
                          minHeight: 18,
                        ),
                        child: Text(
                          '${cartProvider.itemCount}',
                          style: TextStyle(
                            color: AppConstants.getCardColor(context),
                            fontSize: ResponsiveHelper.getResponsiveFontSize(
                              context,
                              mobile: 12,
                              tablet: 13,
                              desktop: 14,
                            ),
                            fontWeight: FontWeight.bold,
                          ),
                          textAlign: TextAlign.center,
                        ),
                      ),
                    ),
                ],
              ),
              SizedBox(width: ResponsiveHelper.getResponsiveSpacing(context, mobile: 8, tablet: 12, desktop: 16)),
            ],
          ),
          body: LayoutBuilder(
            builder: (context, constraints) {
              return Center(
                child: ConstrainedBox(
                  constraints: BoxConstraints(
                    maxWidth: maxContentWidth,
                  ),
                  child: SingleChildScrollView(
                    child: ConstrainedBox(
                      constraints: BoxConstraints(
                        minHeight: constraints.maxHeight,
                      ),
                      child: IntrinsicHeight(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            // Product Image with floating save button
                            Container(
                              width: double.infinity,
                              height: imageHeight,
                              decoration: BoxDecoration(
                                color: AppConstants.getSurfaceColor(context),
                              ),
                              child: Stack(
                                children: [
                                  ClipRRect(
                                    borderRadius: BorderRadius.vertical(
                                      bottom: Radius.circular(AppConstants.getPlatformBorderRadius(context)),
                                    ),
                                    child: Image.asset(
                                      widget.product.image,
                                      width: double.infinity,
                                      height: double.infinity,
                                      fit: BoxFit.cover,
                                      errorBuilder: (context, error, stackTrace) {
                                        return Container(
                          color: AppConstants.getBorderColor(context),
                          child: Icon(
                            Icons.image_not_supported,
                            size: ResponsiveHelper.getResponsiveIconSize(context, mobile: 48, tablet: 56, desktop: 64),
                            color: AppConstants.getIconColor(context),
                          ),
                        );
                                      },
                                    ),
                                  ),
                                  // Floating heart button on image
                                  Positioned(
                                    top: ResponsiveHelper.getResponsiveSpacing(context),
                                    right: ResponsiveHelper.getResponsiveSpacing(context),
                                    child: Material(
                                      color: Colors.transparent,
                                      child: InkWell(
                                        onTap: _toggleSaveItem,
                                        borderRadius: BorderRadius.circular(25),
                                        child: Container(
                                          padding: EdgeInsets.all(
                                            ResponsiveHelper.getResponsiveSpacing(
                                              context,
                                              mobile: 8,
                                              tablet: 10,
                                              desktop: 12,
                                            ),
                                          ),
                                          decoration: BoxDecoration(
                            color: AppConstants.getCardColor(context).withOpacity(0.9),
                            shape: BoxShape.circle,
                            boxShadow: [
                              BoxShadow(
                                color: AppConstants.getDividerColor(context),
                                blurRadius: 8,
                                offset: const Offset(0, 2),
                              ),
                            ],
                          ),
                                          child: Icon(
                                            isSaved ? Icons.favorite : Icons.favorite_border,
                                            size: ResponsiveHelper.getResponsiveIconSize(
                                              context,
                                              mobile: 22,
                                              tablet: 26,
                                              desktop: 30,
                                            ),
                                            color: isSaved ? Colors.red : AppConstants.getIconColor(context),
                                          ),
                                        ),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            
                            // Content with improved responsive constraints
                            Flexible(
                              child: Container(
                                width: double.infinity,
                                padding: EdgeInsets.symmetric(
                                  horizontal: horizontalPadding,
                                  vertical: ResponsiveHelper.getResponsiveSpacing(
                                    context,
                                    mobile: AppDimensions.spacingMedium,
                                    tablet: AppDimensions.spacingLarge,
                                    desktop: AppDimensions.spacingLarge, // Reduced spacing on desktop
                                  ),
                                ),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    // Category Tag
                                    Container(
                                      padding: EdgeInsets.symmetric(
                                        horizontal: ResponsiveHelper.getResponsiveSpacing(
                                          context,
                                          mobile: AppDimensions.spacingXSmall,
                                          tablet: AppDimensions.spacingSmall,
                                          desktop: AppDimensions.spacingMedium,
                                        ),
                                        vertical: ResponsiveHelper.getResponsiveSpacing(
                                          context,
                                          mobile: 4,
                                          tablet: 6,
                                          desktop: 8,
                                        ),
                                      ),
                                      decoration: BoxDecoration(
                                        color: AppConstants.primaryColor.withOpacity(0.1),
                                        borderRadius: BorderRadius.circular(4),
                                      ),
                                      child: Text(
                                        widget.product.category,
                                        style: AppTextStyles.labelText.copyWith(
                                          color: AppConstants.primaryColor,
                                          fontSize: ResponsiveHelper.getResponsiveFontSize(
                                            context,
                                            mobile: 12,
                                            tablet: 13,
                                            desktop: 14,
                                          ),
                                        ),
                                      ),
                                    ),
                                    
                                    SizedBox(height: ResponsiveHelper.getResponsiveSpacing(
                                      context,
                                      mobile: AppDimensions.spacingXSmall,
                                      tablet: AppDimensions.spacingSmall,
                                      desktop: AppDimensions.spacingMedium, // Consistent spacing
                                    )),
                                    
                                    // Product Name with better font scaling
                                    Text(
                                      widget.product.name,
                                      style: AppTextStyles.heading1.copyWith(
                    color : AppConstants.getTextColor(context)
,
                                        fontSize: ResponsiveHelper.getResponsiveFontSize(
                                          context,
                                          mobile: 24,
                                          tablet: 26, // Reduced from 28
                                          desktop: 28, // Reduced from 32
                                        ),
                                        fontWeight: FontWeight.bold,
                                      ),
                                      maxLines: 2,
                                      overflow: TextOverflow.ellipsis,
                                    ),
                                    
                                    SizedBox(height: ResponsiveHelper.getResponsiveSpacing(
                                      context,
                                      mobile: AppDimensions.spacingXSmall,
                                      tablet: AppDimensions.spacingSmall,
                                      desktop: AppDimensions.spacingMedium,
                                    )),
                                    
                                    // Price with RM currency - Responsive layout
                                    Wrap(
                                      crossAxisAlignment: WrapCrossAlignment.center,
                                      children: [
                                        Text(
                                          'RM${widget.product.price.toStringAsFixed(2)}',
                                          style: AppTextStyles.heading1.copyWith(
                                            color: AppConstants.primaryColor,
                                            fontSize: ResponsiveHelper.getResponsiveFontSize(
                                              context,
                                              mobile: 28,
                                              tablet: 30, // Reduced from 32
                                              desktop: 32, // Reduced from 36
                                            ),
                                            fontWeight: FontWeight.bold,
                                          ),
                                        ),
                                        SizedBox(width: ResponsiveHelper.getResponsiveSpacing(
                                          context,
                                          mobile: AppDimensions.spacingXSmall,
                                          tablet: AppDimensions.spacingSmall,
                                          desktop: AppDimensions.spacingMedium,
                                        )),
                                        Text(
                                          '/${widget.product.unit}',
                                          style: AppTextStyles.bodyTextGrey.copyWith(
                                            fontSize: ResponsiveHelper.getResponsiveFontSize(
                                              context,
                                              mobile: 16,
                                              tablet: 17, // Reduced from 18
                                              desktop: 18, // Reduced from 20
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                    
                                    SizedBox(height: ResponsiveHelper.getResponsiveSpacing(
                                      context,
                                      mobile: AppDimensions.spacingXSmall,
                                      tablet: AppDimensions.spacingSmall,
                                      desktop: AppDimensions.spacingMedium,
                                    )),
                                    
                                    // Description
                                    Text(
                                      'Description',
                                      style: AppTextStyles.subheading.copyWith(
                    color : AppConstants.getTextColor(context)
,
                                        fontWeight: FontWeight.bold,
                                        fontSize: ResponsiveHelper.getResponsiveFontSize(
                                          context,
                                          mobile: 18,
                                          tablet: 19, // Reduced from 20
                                          desktop: 20, // Reduced from 22
                                        ),
                                      ),
                                    ),
                                    
                                    SizedBox(height: ResponsiveHelper.getResponsiveSpacing(
                                      context,
                                      mobile: AppDimensions.spacingXSmall,
                                      tablet: AppDimensions.spacingSmall,
                                      desktop: AppDimensions.spacingMedium,
                                    )),
                                    
                                    Text(
                                      widget.product.description,
                                      style: AppTextStyles.bodyText.copyWith(
                    color : AppConstants.getTextColor(context)
,
                                        height: 1.5,
                                        fontSize: ResponsiveHelper.getResponsiveFontSize(
                                          context,
                                          mobile: 16,
                                          tablet: 16, // Reduced from 17
                                          desktop: 17, // Reduced from 18
                                        ),
                                      ),
                                    ),
                                    
                                    SizedBox(height: ResponsiveHelper.getResponsiveSpacing(
                                      context,
                                      mobile: AppDimensions.spacingSmall,
                                      tablet: AppDimensions.spacingSmall,
                                      desktop: AppDimensions.spacingMedium,
                                    )),
                                    
                                    // Quantity Selector - Responsive layout
                                    Row(
  mainAxisAlignment: MainAxisAlignment.spaceBetween,
  crossAxisAlignment: CrossAxisAlignment.center,
  children: [
    Text(
      'Quantity:',
      style: AppTextStyles.subheading.copyWith(
                    color : AppConstants.getTextColor(context)
,
        fontWeight: FontWeight.bold,
        fontSize: ResponsiveHelper.getResponsiveFontSize(
          context,
          mobile: 18,
          tablet: 19,
          desktop: 20,
        ),
      ),
    ),
    Container(
      decoration: BoxDecoration(
        color: AppConstants.surfaceColor,
        borderRadius: BorderRadius.circular(AppConstants.getPlatformBorderRadius(context)),
        border: Border.all(
          color: AppConstants.primaryColor.withOpacity(0.3),
        ),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Material(
            color: Colors.transparent,
            child: InkWell(
              onTap: () => _updateQuantity(-1),
              borderRadius: BorderRadius.horizontal(
                left: Radius.circular(AppConstants.getPlatformBorderRadius(context)),
              ),
              child: Container(
                width: ResponsiveHelper.getResponsiveSpacing(
                  context,
                  mobile: 40,
                  tablet: 50,
                  desktop: 52,
                ),
                height: ResponsiveHelper.getResponsiveSpacing(
                  context,
                  mobile: 40,
                  tablet: 50,
                  desktop: 52,
                ),
                alignment: Alignment.center,
                child: Icon(
                  Icons.remove,
                  color: AppConstants.primaryColor,
                  size: ResponsiveHelper.getResponsiveIconSize(
                    context,
                    mobile: 20,
                    tablet: 21,
                    desktop: 22,
                  ),
                ),
              ),
            ),
          ),
          Container(
            padding: EdgeInsets.symmetric(
              horizontal: ResponsiveHelper.getResponsiveSpacing(
                context,
                mobile: AppDimensions.spacingSmall,
                tablet: AppDimensions.spacingMedium,
                desktop: AppDimensions.spacingMedium,
              ),
            ),
            child: Text(
              '$_quantity',
              style: AppTextStyles.bodyTextBold.copyWith(
                fontSize: ResponsiveHelper.getResponsiveFontSize(
                  context,
                  mobile: 18,
                  tablet: 19,
                  desktop: 20,
                ),
              ),
            ),
          ),
          Material(
            color: Colors.transparent,
            child: InkWell(
              onTap: () => _updateQuantity(1),
              borderRadius: BorderRadius.horizontal(
                right: Radius.circular(AppConstants.getPlatformBorderRadius(context)),
              ),
              child: Container(
                width: ResponsiveHelper.getResponsiveSpacing(
                  context,
                  mobile: 40,
                  tablet: 50,
                  desktop: 52,
                ),
                height: ResponsiveHelper.getResponsiveSpacing(
                  context,
                  mobile: 40,
                  tablet: 50,
                  desktop: 52,
                ),
                alignment: Alignment.center,
                child: Icon(
                  Icons.add,
                  color: AppConstants.primaryColor,
                  size: ResponsiveHelper.getResponsiveIconSize(
                    context,
                    mobile: 20,
                    tablet: 21,
                    desktop: 22,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    ),
  ],
),
                                    
                                    SizedBox(height: ResponsiveHelper.getResponsiveSpacing(
                                      context,
                                      mobile: AppDimensions.spacingMedium,
                                      tablet: AppDimensions.spacingMedium,
                                      desktop: AppDimensions.spacingMedium,
                                    )),
                                    
                                    // Add to Cart Button with RM currency
                                    SizedBox(
                                      width: double.infinity,
                                      height: ResponsiveHelper.getResponsiveSpacing(
                                        context,
                                        mobile: AppDimensions.buttonHeight,
                                        tablet: AppDimensions.buttonHeight + 6, // Reduced from 8
                                        desktop: AppDimensions.buttonHeight + 12, // Reduced from 16
                                      ),
                                      child: PlatformButton(
                                        text: 'Add to Cart - RM${(_quantity * widget.product.price).toStringAsFixed(2)}',
                                        onPressed: _addToCart,
                                        backgroundColor: AppConstants.primaryColor,
                                      ),
                                    ),
                                    
                                    SizedBox(height: ResponsiveHelper.getResponsiveSpacing(
                                      context,
                                      mobile: AppDimensions.spacingMedium,
                                      tablet: AppDimensions.spacingLarge,
                                      desktop: AppDimensions.spacingLarge, // Reduced from XLarge
                                    )),
                                  ],
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              );
            },
          ),
        );
      },
    );
  }
}
