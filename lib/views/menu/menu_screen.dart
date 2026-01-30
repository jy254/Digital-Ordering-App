import 'package:flutter/material.dart';
import 'package:vag2_app/core/constants.dart';
// import 'package:vag2_app/core/dimensions.dart';
import 'package:vag2_app/core/responsive_helper.dart';
import 'package:vag2_app/core/text_styles.dart';
import 'package:vag2_app/models/product.dart';
import 'package:vag2_app/services/navigation_service.dart';
import 'package:vag2_app/widgets/custom_bottom_nav_bar.dart';
import 'package:vag2_app/widgets/platform_aware_widget.dart';
import 'package:vag2_app/widgets/product_card.dart';

class MenuScreen extends StatefulWidget {
  const MenuScreen({super.key});

  @override
  State<MenuScreen> createState() => _MenuScreenState();
}

class _MenuScreenState extends State<MenuScreen> {
  int _currentIndex = 1; // Menu tab index
  final TextEditingController _searchController = TextEditingController();
  List<Map<String, dynamic>> _filteredCategories = [];
  List<Product> _filteredProducts = [];

  final List<Map<String, dynamic>> _allCategories = [
    {
      'name': 'Fruits',
      'icon': Icons.apple,
      'items': '3',
      'products': Product.generateDummyProducts(3, 'Fruits'),
    },
    {
      'name': 'Vegetables',
      'icon': Icons.eco,
      'items': '6',
      'products': Product.generateDummyProducts(6, 'Vegetables'),
    },
    {
      'name': 'Leafy Greens',
      'icon': Icons.grass,
      'items': '2',
      'products': Product.generateDummyProducts(2, 'Leafy Greens'),
    },
    {
      'name': 'Root Vegetables',
      'icon': Icons.spa,
      'items': '2',
      'products': Product.generateDummyProducts(2, 'Root Vegetables'),
    },
    {
      'name': 'Beverages',
      'icon': Icons.local_drink,
      'items': '1',
      'products': Product.generateDummyProducts(1, 'Beverages'),
    },
    {
      'name': 'Bakery',
      'icon': Icons.bakery_dining,
      'items': '1',
      'products': Product.generateDummyProducts(1, 'Bakery'),
    },
  ];
  late final List<Product> _allProducts;

  @override
  void initState() {
    super.initState();
    _allProducts = _allCategories.expand((cat) => cat['products'] as List<Product>).toList();
    _filteredCategories = _allCategories;
    _filteredProducts = _allProducts;
    _searchController.addListener(_filterResults);
  }

  void _filterResults() {
    final query = _searchController.text.toLowerCase().trim();
    
    if (query.isEmpty) {
      setState(() {
        _filteredCategories = _allCategories;
        _filteredProducts = _allProducts;
      });
      return;
    }
    
    setState(() {
      // Filter and sort categories
      _filteredCategories = _allCategories.where((category) {
        return category['name'].toLowerCase().contains(query);
      }).toList();
      
      // Sort categories: exact matches first, then partial matches
      _filteredCategories.sort((a, b) {
        final aName = a['name'].toLowerCase();
        final bName = b['name'].toLowerCase();
        
        // Exact match priority
        if (aName == query && bName != query) return -1;
        if (bName == query && aName != query) return 1;
        
        // Starts with query priority
        if (aName.startsWith(query) && !bName.startsWith(query)) return -1;
        if (bName.startsWith(query) && !aName.startsWith(query)) return 1;
        
        // Alphabetical order for same priority
        return aName.compareTo(bName);
      });
    
      // Filter and sort products
      _filteredProducts = _allProducts.where((product) {
        return product.name.toLowerCase().contains(query) ||
               product.category.toLowerCase().contains(query);
      }).toList();
      
      // Sort products: exact matches first, then partial matches
      _filteredProducts.sort((a, b) {
        final aName = a.name.toLowerCase();
        final bName = b.name.toLowerCase();
        final aCategory = a.category.toLowerCase();
        final bCategory = b.category.toLowerCase();
        
        // Exact name match priority
        if (aName == query && bName != query) return -1;
        if (bName == query && aName != query) return 1;
        
        // Name starts with query priority
        if (aName.startsWith(query) && !bName.startsWith(query)) return -1;
        if (bName.startsWith(query) && !aName.startsWith(query)) return 1;
        
        // Category exact match priority
        if (aCategory == query && bCategory != query) return -1;
        if (bCategory == query && aCategory != query) return 1;
        
        // Category starts with query priority
        if (aCategory.startsWith(query) && !bCategory.startsWith(query)) return -1;
        if (bCategory.startsWith(query) && !aCategory.startsWith(query)) return 1;
        
        // Alphabetical order for same priority
        return aName.compareTo(bName);
      });
    });
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final bool isSearching = _searchController.text.isNotEmpty;

    return LayoutBuilder(
      builder: (context, constraints) {
        return Scaffold(
          appBar: PlatformAppBar(
            title: 'Categories',
            backgroundColor: AppConstants.getBackgroundColor(context),
            automaticallyImplyLeading: false,
          ),
          body: ConstrainedBox(
            constraints: BoxConstraints(
              maxWidth: ResponsiveHelper.isDesktop(context) ? 1200 : double.infinity,
            ),
            child: Center(
              child: SingleChildScrollView(
                child: Padding(
                  padding: EdgeInsets.all(
                    ResponsiveHelper.getResponsiveSpacing(context),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _buildSearchBar(),
                      SizedBox(height: ResponsiveHelper.getResponsiveSpacing(context)),
                      if (isSearching)
                        _buildSearchResults()
                      else
                        _buildCategoryGrid(),
                    ],
                  ),
                ),
              ),
            ),
          ),
          bottomNavigationBar: CustomBottomNavBar(
            currentIndex: _currentIndex,
            onTap: (index) => setState(() => _currentIndex = index),
          ),
        );
      },
    );
  }

  Widget _buildSearchResults() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (_filteredCategories.isNotEmpty)
          _buildSectionTitle('Categories'),
        if (_filteredCategories.isNotEmpty)
          _buildFilteredCategoryList(),
        if (_filteredProducts.isNotEmpty)
          SizedBox(height: ResponsiveHelper.getResponsiveSpacing(context)),
        if (_filteredProducts.isNotEmpty)
          _buildSectionTitle('Products'),
        if (_filteredProducts.isNotEmpty)
          _buildFilteredProductGrid(),
        if (_filteredCategories.isEmpty && _filteredProducts.isEmpty)
          Center(
            child: Text(
              'No results found.',
              style: AppTextStyles.bodyText.copyWith(
                fontSize: ResponsiveHelper.getResponsiveFontSize(context),
              ),
            ),
          ),
      ],
    );
  }

  Widget _buildFilteredCategoryList() {
    return ListView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: _filteredCategories.length,
      itemBuilder: (context, index) {
        final category = _filteredCategories[index];
        return Padding(
          padding: EdgeInsets.symmetric(
            vertical: ResponsiveHelper.getResponsiveSpacing(context),
          ),
          child: ListTile(
            contentPadding: EdgeInsets.symmetric(
              horizontal: ResponsiveHelper.getResponsiveSpacing(context),
              vertical: ResponsiveHelper.getResponsiveSpacing(context),
            ),
            leading: Icon(
              category['icon'],
              color: AppConstants.primaryColor,
              size: ResponsiveHelper.getResponsiveIconSize(context),
            ),
            title: Text(
              category['name']!,
              style: AppTextStyles.subheading.copyWith(
                    color : AppConstants.getTextColor(context)
,
                fontSize: ResponsiveHelper.getResponsiveFontSize(context),
              ),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
            subtitle: Text(
              '${category['items']} items',
              style: AppTextStyles.bodyTextGrey.copyWith(
                fontSize: ResponsiveHelper.getResponsiveFontSize(context),
              ),
            ),
            onTap: () => NavigationService().navigateToCategoryProducts(
              category['name']!,
              category['products'] as List<Product>,
            ),
          ),
        );
      },
    );
  }

  Widget _buildFilteredProductGrid() {
    return LayoutBuilder(
      builder: (context, constraints) {
        final crossAxisCount = ResponsiveHelper.getResponsiveGridCrossAxisCount(context);
        final spacing = ResponsiveHelper.getResponsiveSpacing(context);
        
        return GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: crossAxisCount,
            crossAxisSpacing: spacing,
            mainAxisSpacing: spacing,
            childAspectRatio: ResponsiveHelper.isMobile(context) ? 0.75 : 0.8, // Changed from 0.72 to 0.75 for mobile
          ),
          itemCount: _filteredProducts.length,
          itemBuilder: (context, index) {
            final product = _filteredProducts[index];
            return GestureDetector(
              onTap: () => NavigationService().navigateToProductDetail(product),
              child: ProductCard(
                product: product,
              ),
            );
          },
        );
      },
    );
  }

  Widget _buildSectionTitle(String title) {
    return Padding(
      padding: EdgeInsets.only(
        bottom: ResponsiveHelper.getResponsiveSpacing(context),
      ),
      child: Text(
        title,
        style: AppTextStyles.heading2.copyWith(
          fontSize: ResponsiveHelper.getResponsiveFontSize(context),
                    color : AppConstants.getTextColor(context)
          
        ),
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
      ),
    );
  }

  Widget _buildSearchBar() {
    return LayoutBuilder(
      builder: (context, constraints) {
        return Container(
          width: double.infinity,
          padding: EdgeInsets.symmetric(
            horizontal: ResponsiveHelper.getResponsiveSpacing(context),
          ),
          decoration: BoxDecoration(
            color: AppConstants.getSurfaceColor(context),
            borderRadius: BorderRadius.circular(AppConstants.getPlatformBorderRadius(context)),
          ),
          child: TextField(
            controller: _searchController,
            style: TextStyle(
              fontSize: ResponsiveHelper.getResponsiveFontSize(context),
            ),
            decoration: InputDecoration(
              hintText: 'Search vegetables...',
              hintStyle: TextStyle(
                fontSize: ResponsiveHelper.getResponsiveFontSize(context),
              ),
              border: InputBorder.none,
              icon: Icon(
                Icons.search,
                size: ResponsiveHelper.getResponsiveIconSize(context),
              ),
              suffixIcon: _searchController.text.isNotEmpty
                  ? IconButton(
                      icon: Icon(
                        Icons.clear,
                        size: ResponsiveHelper.getResponsiveIconSize(context),
                      ),
                      onPressed: () {
                        _searchController.clear();
                      },
                    )
                  : null,
            ),
          ),
        );
      },
    );
  }

  Widget _buildCategoryGrid() {
    return LayoutBuilder(
      builder: (context, constraints) {
        final crossAxisCount = ResponsiveHelper.isDesktop(context) ? 4 : 
                              ResponsiveHelper.isTablet(context) ? 3 : 2;
        final spacing = ResponsiveHelper.getResponsiveSpacing(context);
        
        return GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: crossAxisCount,
            childAspectRatio: ResponsiveHelper.isDesktop(context) ? 1.0 : 0.85,
            crossAxisSpacing: spacing,
            mainAxisSpacing: spacing,
          ),
          itemCount: _filteredCategories.length,
          itemBuilder: (context, index) {
            final category = _filteredCategories[index];
            return _buildCategoryCard(
              category['name']!,
              category['icon']!,
              category['items']!,
              category['products'] as List<Product>,
            );
          },
        );
      },
    );
  }

  Widget _buildCategoryCard(String name, IconData icon, String items, List<Product> products) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final cardWidth = constraints.maxWidth;
        final cardHeight = constraints.maxHeight;
        
        return Container(
          width: cardWidth,
          height: cardHeight,
          decoration: BoxDecoration(
            color: AppConstants.getCardColor(context),
            borderRadius: BorderRadius.circular(AppConstants.getPlatformBorderRadius(context)),
            boxShadow: [
              BoxShadow(
                color: AppConstants.getDividerColor(context),
                spreadRadius: 2,
                blurRadius: 8,
                offset: const Offset(0, 3),
              ),
            ],
          ),
          child: Material(
            color: Colors.transparent,
            child: InkWell(
              onTap: () {
                NavigationService().navigateToCategoryProducts(name, products);
              },
              borderRadius: BorderRadius.circular(AppConstants.getPlatformBorderRadius(context)),
              child: Padding(
                padding: EdgeInsets.all(
                  ResponsiveHelper.getResponsiveSpacing(context),
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Flexible(
                      flex: 3,
                      child: Container(
                        padding: EdgeInsets.all(
                          ResponsiveHelper.getResponsiveSpacing(context),
                        ),
                        decoration: BoxDecoration(
                          color: AppConstants.primaryColor.withOpacity(0.1),
                          shape: BoxShape.circle,
                        ),
                        child: Icon(
                          icon,
                          size: ResponsiveHelper.getResponsiveIconSize(context),
                          color: AppConstants.primaryColor,
                        ),
                      ),
                    ),
                    SizedBox(height: ResponsiveHelper.getResponsiveSpacing(context)),
                    Flexible(
                      flex: 2,
                      child: Text(
                        name,
                        style: AppTextStyles.subheading.copyWith(
                          
                          fontSize: ResponsiveHelper.getResponsiveFontSize(
                            context,
                            mobile: 16,
                            tablet: 18,
                            desktop: 20,
                          ),
                    color : AppConstants.getTextColor(context)

                        ),
                        textAlign: TextAlign.center,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    SizedBox(height: ResponsiveHelper.getResponsiveSpacing(context)),
                    Flexible(
                      flex: 1,
                      child: Text(
                        '$items items',
                        style: AppTextStyles.bodyTextGrey.copyWith(
                    color : AppConstants.getSecondaryTextColor(context)
,
                          fontSize: ResponsiveHelper.getResponsiveFontSize(
                            context,
                            mobile: 14,
                            tablet: 16,
                            desktop: 18,
                          ),
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}