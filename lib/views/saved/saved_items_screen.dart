import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:vag2_app/widgets/custom_bottom_nav_bar.dart';
import 'package:vag2_app/widgets/platform_aware_widget.dart';
import 'package:vag2_app/widgets/product_card.dart';
import 'package:vag2_app/providers/saved_items_provider.dart';
import 'package:vag2_app/providers/cart_provider.dart';
import 'package:vag2_app/models/product.dart';
import 'package:vag2_app/core/constants.dart';
import 'package:vag2_app/core/text_styles.dart';
import 'package:vag2_app/core/dimensions.dart';
import 'package:vag2_app/core/responsive_helper.dart';
import 'package:vag2_app/services/navigation_service.dart';

class SavedItemsScreen extends StatefulWidget {
  const SavedItemsScreen({super.key});

  @override
  State<SavedItemsScreen> createState() => _SavedItemsScreenState();
}

class _SavedItemsScreenState extends State<SavedItemsScreen> {
  int _currentIndex = 3; // Saved items tab index
  bool _isSelectionMode = false;
  Set<String> _selectedItems = {};

  void _toggleSelectionMode() {
    setState(() {
      _isSelectionMode = !_isSelectionMode;
      if (!_isSelectionMode) {
        _selectedItems.clear();
      }
    });
  }

  void _selectAll() {
    final savedItemsProvider = Provider.of<SavedItemsProvider>(context, listen: false);
    setState(() {
      if (_selectedItems.length == savedItemsProvider.savedItemsCount) {
        _selectedItems.clear();
      } else {
        _selectedItems = Set.from(savedItemsProvider.savedItemIds);
      }
    });
  }

  void _toggleItemSelection(String productId) {
    setState(() {
      if (_selectedItems.contains(productId)) {
        _selectedItems.remove(productId);
      } else {
        _selectedItems.add(productId);
      }
    });
  }

  void _deleteSelectedItems() {
    if (_selectedItems.isEmpty) return;
    
    final selectedCount = _selectedItems.length;
    
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text('Remove Selected Items'),
          content: Text('Are you sure you want to remove $selectedCount selected item${selectedCount > 1 ? 's' : ''} from saved items?'),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: const Text('Cancel'),
            ),
            TextButton(
              onPressed: () {
                final savedItemsProvider = Provider.of<SavedItemsProvider>(context, listen: false);
                for (final productId in _selectedItems) {
                  savedItemsProvider.removeFromSaved(productId);
                }
                setState(() {
                  _selectedItems.clear();
                  _isSelectionMode = false;
                });
                Navigator.of(context).pop();
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text('$selectedCount items removed from saved items'),
                    backgroundColor: AppConstants.errorColor,
                  ),
                );
              },
              child: const Text('Remove'),
            ),
          ],
        );
      },
    );
  }

  // void _removeFromSaved(Product product) {
  //   final savedItemsProvider = Provider.of<SavedItemsProvider>(context, listen: false);
  //   savedItemsProvider.removeFromSaved(product.id);
    
  //   ScaffoldMessenger.of(context).showSnackBar(
  //     SnackBar(
  //       content: Text('${product.name} removed from saved items'),
  //       backgroundColor: AppConstants.errorColor,
  //       duration: const Duration(seconds: 2),
  //       behavior: SnackBarBehavior.floating,
  //       shape: RoundedRectangleBorder(
  //         borderRadius: BorderRadius.circular(AppConstants.getPlatformBorderRadius(context)),
  //       ),
  //       action: SnackBarAction(
  //         label: 'Undo',
  //         textColor: Colors.white,
  //         onPressed: () {
  //           savedItemsProvider.addToSaved(product);
  //         },
  //       ),
  //     ),
  //   );
  // }

  // void _addToCart(Product product) {
  //   final cartProvider = Provider.of<CartProvider>(context, listen: false);
  //   cartProvider.addToCart(product);
    
  //   ScaffoldMessenger.of(context).showSnackBar(
  //     SnackBar(
  //       content: Text('${product.name} added to cart'),
  //       backgroundColor: AppConstants.primaryColor,
  //       duration: const Duration(seconds: 2),
  //       behavior: SnackBarBehavior.floating,
  //       shape: RoundedRectangleBorder(
  //         borderRadius: BorderRadius.circular(AppConstants.getPlatformBorderRadius(context)),
  //       ),
  //     ),
  //   );
  // }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: PlatformAppBar(
        title: _isSelectionMode 
          ? '${_selectedItems.length} Selected'
          : 'Saved Items',
        backgroundColor:AppConstants.getBackgroundColor(context),
        automaticallyImplyLeading: false,
        leading: _isSelectionMode
          ? Padding(
              padding: EdgeInsets.only(left: 8), // Add left padding to move button right
              child: IconButton(
                color: AppConstants.getTextPrimaryColor(context),
                icon: const Icon(Icons.arrow_back),
                onPressed: _toggleSelectionMode,
                tooltip: 'Cancel Selection',
              ),
            )
          : null,
        actions: [
          if (_isSelectionMode) ...[
            // Select All button positioned to the right in actions
            Consumer<SavedItemsProvider>(
              builder: (context, savedItemsProvider, child) {
                return Container(
                  margin: EdgeInsets.only(right: 10),
                  decoration: BoxDecoration(
                    border: Border.all(
                      color: AppConstants.getBackgroundColor(context),
                      width:0,
                    ),
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: TextButton(
                    onPressed: _selectAll,
                    style: TextButton.styleFrom(
                      padding: EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                      minimumSize: Size.zero,
                      tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                    ),
                    child: Text(
                      _selectedItems.length == savedItemsProvider.savedItemsCount 
                        ? 'Deselect All' 
                        : 'Select All',
                      style: TextStyle(
                        color: AppConstants.textColor,
                        fontWeight: FontWeight.w600,
                        fontSize: 15,
                      ),
                      maxLines: 1,
                    ),
                  ),
                );
              },
            ),
          ] else ...[
            Consumer<SavedItemsProvider>(
              builder: (context, savedItemsProvider, child) {
                if (savedItemsProvider.savedItemsCount == 0) {
                  return const SizedBox.shrink();
                }
                return IconButton(
                  icon: const Icon(Icons.checklist),
                  onPressed: _toggleSelectionMode,
                  tooltip: 'Select Items',
                );
              },
            ),
          ],
        ],
      ),
      body: Stack(
        children: [
          Consumer<SavedItemsProvider>(
            builder: (context, savedItemsProvider, child) {
              final savedItems = savedItemsProvider.savedItemsList;
              
              if (savedItems.isEmpty) {
                return _buildEmptyState();
              }
              
              return RefreshIndicator(
                onRefresh: () async {
                  // Simulate refresh - in a real app, you might sync with backend
                  await Future.delayed(const Duration(milliseconds: 500));
                },
                child: Padding(
                  padding: EdgeInsets.all(AppDimensions.spacingMedium),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Header with count and actions
                      if (!_isSelectionMode) ...[
                        Padding(
                          padding: EdgeInsets.only(bottom: AppDimensions.spacingMedium),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                '${savedItems.length} ${savedItems.length == 1 ? 'Item' : 'Items'} Saved',
                                style: AppTextStyles.subheading.copyWith(
                    color : AppConstants.getTextColor(context)
,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                              TextButton.icon(
                                onPressed: () {
                                  // Add all saved items to cart
                                  final cartProvider = Provider.of<CartProvider>(context, listen: false);
                                  for (final product in savedItems) {
                                    cartProvider.addToCart(product);
                                  }
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    SnackBar(
                                      content: Text('${savedItems.length} items added to cart'),
                                      backgroundColor: AppConstants.primaryColor,
                                    ),
                                  );
                                },
                                icon: const Icon(Icons.add_shopping_cart, size: 18),
                                label: const Text('Add All to Cart'),
                                style: TextButton.styleFrom(
                                  foregroundColor: AppConstants.primaryColor,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                      
                      // Grid of saved items - Match home screen exactly
                      Expanded(
                        child: GridView.builder(
                          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                            crossAxisCount: ResponsiveHelper.getResponsiveGridCrossAxisCount(context),
                            crossAxisSpacing: ResponsiveHelper.getResponsiveSpacing(context),
                            mainAxisSpacing: ResponsiveHelper.getResponsiveSpacing(context),
                            childAspectRatio: ResponsiveHelper.isMobile(context) ? 0.75 : 0.8, // Already correct
                          ),
                          itemCount: savedItems.length,
                          itemBuilder: (context, index) {
                            final product = savedItems[index];
                            return GestureDetector(
                              onTap: _isSelectionMode 
                                ? () => _toggleItemSelection(product.id)
                                : () => NavigationService().navigateToProductDetail(product),
                              child: Container(
                                decoration: _isSelectionMode && _selectedItems.contains(product.id)
                                  ? BoxDecoration(
                                      borderRadius: BorderRadius.circular(AppConstants.getPlatformBorderRadius(context)),
                                      border: Border.all(color: AppConstants.primaryColor, width: 2),
                                    )
                                  : null,
                                child: ProductCard(
                                  product: product,
                                  onLikeChanged: (product, isLiked) {
                                    if (!isLiked && _isSelectionMode) {
                                      _selectedItems.remove(product.id);
                                    }
                                  },
                                ),
                              ),
                            );
                          },
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
          
          // Dustbin button in bottom right corner above navigation bar
          if (_isSelectionMode && _selectedItems.isNotEmpty)
            Positioned(
              bottom:60, // Above the navigation bar
              right: 20,
              child: FloatingActionButton(
                onPressed: _deleteSelectedItems,
                backgroundColor: AppConstants.errorColor,
                child: const Icon(
                  Icons.delete,
                  color: Colors.white,
                ),
              ),
            ),
        ],
      ),
      bottomNavigationBar: CustomBottomNavBar(
        currentIndex: _currentIndex,
        onTap: (index) => setState(() => _currentIndex = index),
      ),
    );
  }

  Widget _buildEmptyState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.bookmark_border,
            size: 80,
            color: Colors.grey.shade400,
          ),
          SizedBox(height: AppDimensions.spacingMedium),
          Text(
            'No saved items yet',
            style: AppTextStyles.heading2.copyWith(
              color: Colors.grey.shade600,
            ),
          ),
          SizedBox(height: AppDimensions.spacingSmall),
          Text(
            'Save products you like to view them later',
            style: AppTextStyles.bodyText.copyWith(
              color: Colors.grey.shade500,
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
                  NavigationService().navigateToHomeFromBottomNav();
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
                      // Icon(
                      //   Icons.shopping_bag_outlined,
                      //   color: Colors.white,
                      //   size: 20,
                      // ),
                      // SizedBox(width: 8),
                      Text(
                        'Browse Products',
                        style: AppTextStyles.bodyText.copyWith(
                          color: Colors.white,
                          fontWeight: FontWeight.w600,
                          fontSize: 20,
                        ),
                      ),
                      // SizedBox(width: 8),
                      // Icon(
                      //   Icons.arrow_forward_rounded,
                      //   color: Colors.white,
                      //   size: 18,
                      // ),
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

  // Remove this entire method:
  // Widget _buildSavedItemCard(Product product) {
  //   ... (remove all the custom card implementation)
  // }
}