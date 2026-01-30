import 'package:flutter/material.dart';
// import 'package:provider/provider.dart';
import 'package:vag2_app/core/constants.dart';  // Uncomment this
import 'package:vag2_app/core/text_styles.dart';  // Add this
import 'package:vag2_app/core/dimensions.dart';   // Add this
import 'package:vag2_app/models/product.dart';
// import 'package:vag2_app/views/product/product_detail_screen.dart';
import 'package:vag2_app/widgets/image_slider.dart';
import 'package:vag2_app/widgets/platform_aware_widget.dart';
import 'package:vag2_app/widgets/menu_drawer.dart';
import 'package:vag2_app/widgets/custom_bottom_nav_bar.dart';
import 'package:vag2_app/widgets/product_card.dart';
import 'package:vag2_app/core/responsive_helper.dart';
// Import the new category products screen
// import 'package:vag2_app/views/category/category_product_screen.dart'; // <--- NEW IMPORT
import 'package:vag2_app/services/navigation_service.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _currentIndex = 0;

  // Define a display limit for categories on the home screen
  final int _displayLimit = 4; // Show 4 products by default

  // Sample products data
  final List<Product> _products = [
    Product(
      id: '1',
      name: 'Fresh Tomatoes',
      image: 'assets/tomatoes.png',
      price: 2.99,
      unit: 'kg',
      category: 'Vegetables',
      description: 'Fresh and juicy tomatoes picked from our local farms. Perfect for salads, sauces, and cooking. These tomatoes are rich in flavor and nutrients.',
      currentStock: 50,
      minStock: 10,
      maxStock: 100,
      sku: 'VEG001',
      lastUpdated: DateTime.now(),
    ),
    Product(
      id: '2',
      name: 'Organic Spinach',
      image: 'assets/spinach.png',
      price: 3.49,
      unit: 'bunch',
      category: 'Vegetables',
      description: 'Organic fresh spinach leaves, carefully harvested and cleaned. Packed with vitamins and minerals, perfect for healthy salads and smoothies.',
      currentStock: 30,
      minStock: 5,
      maxStock: 50,
      sku: 'VEG002',
      lastUpdated: DateTime.now(),
    ),
    Product(
      id: '3',
      name: 'Red Onions',
      image: 'assets/redonions.png',
      price: 1.99,
      unit: 'kg',
      category: 'Vegetables',
      description: 'Fresh red onions with a mild, sweet flavor. Great for cooking, salads, and garnishing. These onions are known for their health benefits.',
      currentStock: 75,
      minStock: 15,
      maxStock: 100,
      sku: 'VEG003',
      lastUpdated: DateTime.now(),
    ),
    Product(
      id: '4',
      name: 'Fresh Carrots',
      image: 'assets/carrot.png',
      price: 2.49,
      unit: 'kg',
      category: 'Vegetables',
      description: 'Sweet and crunchy carrots, rich in beta-carotene and fiber. Perfect for snacking, juicing, or cooking in various dishes.',
      currentStock: 60,
      minStock: 10,
      maxStock: 80,
      sku: 'VEG004',
      lastUpdated: DateTime.now(),
    ),
    Product(
      id: '5',
      name: 'Green Bell Peppers',
      image: 'assets/green_pepper.png',
      price: 3.99,
      unit: 'kg',
      category: 'Vegetables',
      description: 'Crisp green bell peppers with a mild, slightly bitter taste. Excellent for stuffing, stir-frying, or adding to salads.',
      currentStock: 40,
      minStock: 8,
      maxStock: 60,
      sku: 'VEG005',
      lastUpdated: DateTime.now(),
    ),
    Product(
      id: '6',
      name: 'Fresh Broccoli',
      image: 'assets/brocolli.png',
      price: 4.29,
      unit: 'kg',
      category: 'Vegetables',
      description: 'Nutritious broccoli heads with tender florets. High in vitamins C and K, perfect for steaming, roasting, or adding to stir-fries.',
      currentStock: 25,
      minStock: 5,
      maxStock: 40,
      sku: 'VEG006',
      lastUpdated: DateTime.now(),
    ),
    Product(
      id: '7',
      name: 'Apple',
      image: 'assets/apple.png',
      price: 1.29,
      unit: 'kg',
      category: 'Fruits',
      description: 'Sweet and healthy apple. Perfect for a quick snack or adding to smoothies.',
      currentStock: 80,
      minStock: 20,
      maxStock: 120,
      sku: 'FRU001',
      lastUpdated: DateTime.now(),
    ),
    Product(
      id: '8',
      name: 'Milk',
      image: 'assets/milk.png',
      price: 2.50,
      unit: 'liter',
      category: 'Dairy',
      description: 'Fresh cow\'s milk, full of essential nutrients. Ideal for drinking, cereals, and cooking.',
      currentStock: 35,
      minStock: 10,
      maxStock: 50,
      sku: 'DAI001',
      lastUpdated: DateTime.now(),
    ),
    Product(
      id: '9',
      name: 'Whole Wheat Bread',
      image: 'assets/bread.png',
      price: 3.00,
      unit: 'loaf',
      category: 'Bakery',
      description: 'Nutritious whole wheat bread, perfect for sandwiches or toast. Made with wholesome grains.',
      currentStock: 20,
      minStock: 5,
      maxStock: 30,
      sku: 'BAK001',
      lastUpdated: DateTime.now(),
    ),
  ];

  late final List<Product> _featuredProducts;
  late final List<Product> _popularProducts;
  late final List<Product> _savedProducts;
  late final List<Product> _recentlyOrdered;

  @override
  void initState() {
    super.initState();
    // Initialize product lists (you'd fetch these from a backend in a real app)
    _featuredProducts = _products; // All products for featured for now
    _popularProducts = List.from(_products)..shuffle(); // Shuffle for variety
    _savedProducts = [_products[0], _products[2], _products[5], _products[7]]; // Example: specific products
      _recentlyOrdered = [_products[1], _products[4], _products[7], _products[0]]; // Example: specific products
  }

  // Remove the _handleQuantityChanged method entirely

  void _navigateToProductDetail(Product product) {
  NavigationService().navigateToProductDetail(product);
}


void _navigateToCategoryProductsScreen(String title, List<Product> products) {
  NavigationService().navigateToCategoryProducts(title, products);
}

  Future<void> _refreshProducts() async {
    // Simulate loading delay
    await Future.delayed(const Duration(milliseconds: 1000));
    setState(() {
      // In a real app, you would fetch fresh data here
      // For now, re-shuffle popular products to show a change on refresh
      _popularProducts.shuffle();
    });
  }

  @override
  Widget build(BuildContext context) {
    final gridCrossAxisCount = ResponsiveHelper.getResponsiveGridCrossAxisCount(context);

    return Scaffold(
      appBar: PlatformAppBar(
        title: 'VAG App',
        backgroundColor: AppConstants.getBackgroundColor(context),
        foregroundColor: AppConstants.getTextColor(context),
        leading: Builder(
          builder: (context) => IconButton(
            icon: Icon(Icons.menu),
            onPressed: () => Scaffold.of(context).openDrawer(),
          ),
        ),
        actions: [
          IconButton(
            icon: Icon(Icons.search),
            onPressed: () => NavigationService().navigateToMenu(),
          ),
        ],
      ),
      drawer: const MenuDrawer(),
      body: RefreshIndicator(
        onRefresh: _refreshProducts,
        child: SingleChildScrollView(
          physics: const AlwaysScrollableScrollPhysics(),
          child: Padding(
            padding: ResponsiveHelper.getResponsivePaddingAll(context),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Banner
                ImageSlider(
                  imageAssets: [
                    'assets/apps_cover.jpg',
                    'assets/apps_cover2.jpeg',
                    'assets/apps_cover3.jpg',
                    'assets/vegetable.png',
                  ],
                  height: ResponsiveHelper.isMobile(context) ? 180 : 220,
                  autoPlayInterval: const Duration(seconds: 4),
                ),

SizedBox(height: AppDimensions.spacingMedium),
                // --- Featured Products Section ---
                _buildProductSection(
                  context,
                  title: 'Featured Products',
                  products: _featuredProducts,
                  gridCrossAxisCount: gridCrossAxisCount,
                  onViewAll: () => _navigateToCategoryProductsScreen('Featured Products', _featuredProducts),
                ),

SizedBox(height: AppDimensions.spacingMedium),
                // --- Popular Products Section ---
                _buildProductSection(
                  context,
                  title: 'Popular Products',
                  products: _popularProducts,
                  gridCrossAxisCount: gridCrossAxisCount,
                  onViewAll: () => _navigateToCategoryProductsScreen('Popular Products', _popularProducts),
                ),

SizedBox(height: AppDimensions.spacingMedium),
                // --- Saved Products Section ---
                _buildProductSection(
                  context,
                  title: 'Saved Products',
                  products: _savedProducts,
                  gridCrossAxisCount: gridCrossAxisCount,
                  onViewAll: () => _navigateToCategoryProductsScreen('Saved Products', _savedProducts),
                ),

SizedBox(height: AppDimensions.spacingMedium),
                // --- Recently Ordered Section ---
                _buildProductSection(
                  context,
                  title: 'Recently Ordered',
                  products: _recentlyOrdered,
                  gridCrossAxisCount: gridCrossAxisCount,
                  onViewAll: () => _navigateToCategoryProductsScreen('Recently Ordered', _recentlyOrdered),
                ),
              ],
            ),
          ),
        ),
      ),
      bottomNavigationBar: CustomBottomNavBar(
        currentIndex: _currentIndex,
        onTap: (index) {
          setState(() {
            _currentIndex = index;
          });
        },
      ),
    );
  }

  Widget _buildProductSection(
    BuildContext context, {
    required String title,
    required List<Product> products,
    required int gridCrossAxisCount,
    required VoidCallback onViewAll, // This is now a navigation callback
  }) {
    // Determine the number of items to display on the home screen
    final List<Product> displayedProducts = products.take(_displayLimit).toList();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              title,
              style: AppTextStyles.heading2.copyWith(color: AppConstants.getTextPrimaryColor(context)),
            ),
            // Show "View All" button only if there are more products than the limit
            if (products.length > _displayLimit)
              TextButton(
                onPressed: onViewAll,
                child: Text(
                  'View All',
                  style: AppTextStyles.bodyText.copyWith(
                    color: AppConstants.primaryColor,
                  ),
                ),
              ),
          ],
        ),
        SizedBox(height: AppDimensions.spacingMedium),
        displayedProducts.isEmpty
            ? Center(
                child: Padding(
                  padding: EdgeInsets.all(ResponsiveHelper.getResponsiveSpacing(context)),
                  child: Text(
                    'No products in this category yet.',
                    style: AppTextStyles.bodyTextGrey,
                  ),
                ),
              )
            : GridView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: gridCrossAxisCount,
                  childAspectRatio: ResponsiveHelper.isMobile(context) ? 0.75 : 0.8, // Already correct
                  crossAxisSpacing: ResponsiveHelper.getResponsiveSpacing(context),
                  mainAxisSpacing: ResponsiveHelper.getResponsiveSpacing(context),
                ),
                itemCount: displayedProducts.length, // Display only the limited number
                itemBuilder: (context, index) {
                  return GestureDetector(
                    onTap: () => _navigateToProductDetail(displayedProducts[index]),
                    child: ProductCard(
                      product: displayedProducts[index],
                      // Remove the onQuantityChanged parameter
                    ),
                  );
                },
              ),
      ],
    );
  }
}