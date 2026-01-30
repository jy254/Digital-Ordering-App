import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:vag2_app/models/product.dart';
import 'package:vag2_app/providers/saved_items_provider.dart';
import 'package:vag2_app/core/constants.dart';
import 'package:vag2_app/core/text_styles.dart';
import 'package:vag2_app/core/responsive_helper.dart';
import 'package:vag2_app/core/dimensions.dart';

class ProductCard extends StatefulWidget {
  final Product product;
  final Function(Product product, bool isLiked)? onLikeChanged;

  const ProductCard({
    super.key,
    required this.product,
    this.onLikeChanged,
  });

  @override
  State<ProductCard> createState() => _ProductCardState();
}

class _ProductCardState extends State<ProductCard> {
  void _toggleLike() {
    final savedItemsProvider = Provider.of<SavedItemsProvider>(context, listen: false);
    savedItemsProvider.toggleSavedItem(widget.product);
    
    if (widget.onLikeChanged != null) {
      widget.onLikeChanged!(widget.product, savedItemsProvider.isSaved(widget.product.id));
    }
  }

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        // Calculate responsive dimensions based on available space
        final cardWidth = constraints.maxWidth;
        final imageHeight = ResponsiveHelper.isMobile(context) 
            ? cardWidth * 0.6 
            : cardWidth * 0.55;
        final spacing = ResponsiveHelper.getResponsiveSpacing(context);
        final fontSize = ResponsiveHelper.getResponsiveFontSize(context);
        
        return Container(
          width: cardWidth,
          decoration: BoxDecoration(
            color: AppConstants.getBackgroundColor(context),
            borderRadius: BorderRadius.circular(
              AppConstants.getPlatformBorderRadius(context),
            ),
            boxShadow: [
              BoxShadow(
                color: AppConstants.getBorderColor(context),
                spreadRadius: 1,
                blurRadius: 4,
                offset: const Offset(0, 2),
              ),
            ],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              // Product Image with Favorite Button
              SizedBox(
                height: imageHeight,
                width: double.infinity,
                child: Stack(
                  children: [
                    ClipRRect(
                      borderRadius: BorderRadius.vertical(
                        top: Radius.circular(
                          AppConstants.getPlatformBorderRadius(context),
                        ),
                      ),
                      child: Image.asset(
                        widget.product.image,
                        height: imageHeight,
                        width: double.infinity,
                        fit: BoxFit.cover,
                        errorBuilder: (context, error, stackTrace) => Container(
                          height: imageHeight,
                          width: double.infinity,
                          color: AppConstants.getSurfaceColor(context),
                          child: Center(
                            child: Icon(
                              Icons.broken_image,
                              size: ResponsiveHelper.getResponsiveIconSize(
                                context,
                                mobile: 30,
                                tablet: 40,
                                desktop: 50,
                              ),
                              color: AppConstants.getIconColor(context),
                            ),
                          ),
                        ),
                      ),
                    ),
                    Positioned(
                      top: spacing * 0.5,
                      right: spacing * 0.5,
                      child: Consumer<SavedItemsProvider>(
                        builder: (context, savedItemsProvider, child) {
                          final isLiked = savedItemsProvider.isSaved(widget.product.id);
                          return Material(
                            color: Colors.transparent,
                            child: InkWell(
                              onTap: _toggleLike,
                              borderRadius: BorderRadius.circular(20),
                              child: Container(
                                padding: EdgeInsets.all(
                                  ResponsiveHelper.isMobile(context) ? 4 : 6,
                                ),
                                decoration:  BoxDecoration(
                                  color: AppConstants.getCardColor(context),
                                  shape: BoxShape.circle,
                                ),
                                child: Icon(
                                  isLiked ? Icons.favorite : Icons.favorite_border,
                                  size: ResponsiveHelper.getResponsiveIconSize(
                                    context,
                                    mobile: 20,
                                    tablet: 24,
                                    desktop: 28,
                                  ),
                                  color: isLiked 
                                      ? AppConstants.errorColor 
                                      : AppConstants.lightTextColor,
                                ),
                              ),
                            ),
                          );
                        },
                      ),
                    ),
                  ],
                ),
              ),

              // Product Details with flexible layout
              Flexible(
                child: Padding(
                  padding: EdgeInsets.all(spacing * 1),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.max, // Changed from min to max
                    children: [
                      // Category Tag
                      Container(
                        padding: EdgeInsets.symmetric(
                          horizontal: spacing * 0.5, // Reduced padding
                          vertical: spacing * 0.3, // Reduced padding
                        ),
                        decoration: BoxDecoration(
                          color: AppConstants.primaryColor.withOpacity(0.1),
                          borderRadius: BorderRadius.circular(6),
                        ),
                        child: Text(
                          widget.product.category,
                          style: AppTextStyles.bodyTextBold.copyWith(
                            color: AppConstants.primaryColor,
                            fontSize: ResponsiveHelper.getResponsiveFontSize(
                              context,
                              mobile: 12, // Reduced from 14
                              tablet: 14, // Reduced from 16
                              desktop: 16, // Reduced from 18
                            ),
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),

                      SizedBox(height:2), // Reduced spacing

                      // Product Name with expanded space
                      Expanded( // Changed from Flexible to Expanded
                        flex: 1, // Give more space to product name
                        child: Text(
                          widget.product.name,
                          style: AppTextStyles.subheading.copyWith(
                            height: 2, // Reduced line height
                            fontSize: ResponsiveHelper.getResponsiveFontSize(
                              context,
                              mobile: 15, // Reduced from 18
                              tablet: 17, // Reduced from 20
                              desktop: 19, // Reduced from 22
                            ),
                    color : AppConstants.getTextColor(context)
,
                            fontWeight: FontWeight.w600,
                          ),
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          softWrap: true, // Added for better text wrapping
                        ),
                      ),

// SizedBox(height: AppDimensions.spacingSmall),
                      // Price and Unit with flexible layout
                      Flexible(
                        flex: 1,
                        child: Row(
                          children: [
                            Flexible(
                              child: RichText(
                                text: TextSpan(
                                  children: [
                                    TextSpan(
                                      text: 'RM${widget.product.price.toStringAsFixed(2)}',
                                      style: AppTextStyles.bodyText.copyWith(
                                        fontWeight: FontWeight.bold,
                                        color: AppConstants.primaryColor,
                                        fontSize: ResponsiveHelper.getResponsiveFontSize(
                                          context,
                                          mobile: 15,
                                          tablet: 19,
                                          desktop: 21,
                                        ),
                                      ),
                                    ),
                                    TextSpan(
                                      text: '/${widget.product.unit}',
                                      style: AppTextStyles.bodyText.copyWith(
                                        color: AppConstants.getTextSecondaryColor(context),
                                        fontSize: ResponsiveHelper.getResponsiveFontSize(
                                          context,
                                          mobile: 15,
                                          tablet: 17,
                                          desktop: 19,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}