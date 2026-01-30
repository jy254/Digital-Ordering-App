// lib/views/category/category_products_screen.dart
import 'package:flutter/material.dart';
// import 'package:provider/provider.dart';
import 'package:vag2_app/core/constants.dart';
import 'package:vag2_app/models/product.dart';
// import 'package:vag2_app/providers/cart_provider.dart';
import 'package:vag2_app/views/product/product_detail_screen.dart';
import 'package:vag2_app/widgets/platform_aware_widget.dart'; // For PlatformAppBar
import 'package:vag2_app/widgets/product_card.dart';
import 'package:vag2_app/core/responsive_helper.dart';

class CategoryProductsScreen extends StatelessWidget {
  final String categoryTitle;
  final List<Product> products;

  const CategoryProductsScreen({
    super.key,
    required this.categoryTitle,
    required this.products,
  });

  // Remove the _handleQuantityChanged method entirely

  void _navigateToProductDetail(BuildContext context, Product product) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => ProductDetailScreen(product: product),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final gridCrossAxisCount = ResponsiveHelper.getResponsiveGridCrossAxisCount(context);

    return Scaffold(
      appBar: PlatformAppBar(
        title: categoryTitle,
        backgroundColor: AppConstants.getBackgroundColor(context),
        foregroundColor: AppConstants.getTextColor(context),
      ),
      body: products.isEmpty
          ? Center(
              child: Padding(
                padding: EdgeInsets.all(ResponsiveHelper.getResponsiveSpacing(context)),
                child: Text(
                  'No products found in ${categoryTitle.toLowerCase()}.',
                  style: TextStyle(
                    fontSize: ResponsiveHelper.getResponsiveFontSize(context, mobile: 16, tablet: 18, desktop: 20),
                    color: Colors.grey.shade600,
                  ),
                ),
              ),
            )
          : SingleChildScrollView(
              padding: ResponsiveHelper.getResponsivePaddingAll(context),
              child: GridView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: gridCrossAxisCount,
                  childAspectRatio: ResponsiveHelper.isMobile(context) ? 0.75 : 0.8, // Confirmed consistent
                  crossAxisSpacing: ResponsiveHelper.getResponsiveSpacing(context),
                  mainAxisSpacing: ResponsiveHelper.getResponsiveSpacing(context),
                ),
                itemCount: products.length,
                itemBuilder: (context, index) {
                  final product = products[index];
                  return GestureDetector(
                    onTap: () => _navigateToProductDetail(context, product),
                    child: ProductCard(
                      product: product,
                      // Remove all commented onQuantityChanged code
                    ),
                  );
                },
              ),
            ),
    );
  }
}