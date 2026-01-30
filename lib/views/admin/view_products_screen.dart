import 'package:flutter/material.dart';
import 'package:vag2_app/core/constants.dart';
import 'package:vag2_app/core/text_styles.dart';
import 'package:vag2_app/core/dimensions.dart';
import 'package:vag2_app/widgets/platform_aware_widget.dart';
import 'package:vag2_app/models/product.dart';
import 'package:vag2_app/views/admin/add_product_screen.dart';

class ViewProductsScreen extends StatefulWidget {
  final String? initialCategory;
  
  const ViewProductsScreen({super.key, this.initialCategory});

  @override
  State<ViewProductsScreen> createState() => _ViewProductsScreenState();
}

class _ViewProductsScreenState extends State<ViewProductsScreen> with TickerProviderStateMixin {
  final TextEditingController _searchController = TextEditingController();
  String _searchQuery = '';
  String _selectedStockStatus = 'All';
  String _selectedCategory = 'All';
  bool _isGridView = true;

  final List<String> _categories = ['All', 'Fruits', 'Vegetables', 'Dairy', 'Meat', 'Beverages'];
  final List<String> _stockFilters = ['All', 'In Stock', 'Low Stock', 'Out of Stock', 'Overstocked'];
  List<Product> _allProducts = [];

  @override
  void initState() {
    super.initState();
    _loadProducts();
    
    // Set initial category if provided
    if (widget.initialCategory != null) {
      _selectedCategory = widget.initialCategory!;
    }
  }

  void _loadProducts() {
    _allProducts = [];
    for (String category in _categories.skip(1)) { // Skip 'All' category
      _allProducts.addAll(Product.generateDummyProducts(8, category));
    }
    setState(() {});
  }

  List<Product> get _filteredProducts {
    return _allProducts.where((product) {
      final matchesSearch = product.name.toLowerCase().contains(_searchQuery.toLowerCase());
      final matchesCategory = _selectedCategory == 'All' || product.category == _selectedCategory;
      final matchesStock = _selectedStockStatus == 'All' || product.stockStatus == _selectedStockStatus;
      return matchesSearch && matchesCategory && matchesStock;
    }).toList();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor:AppConstants.surfaceColor, // iOS background
      appBar: PlatformAppBar(
        title: 'Product Management',
        backgroundColor: Colors.white,
        foregroundColor: AppConstants.textColor,
        actions: [
          IconButton(
            icon: Icon(_isGridView ? Icons.view_list_rounded : Icons.grid_view_rounded, size: 22),
            onPressed: () => setState(() => _isGridView = !_isGridView),
          ),
          IconButton(
            icon: const Icon(Icons.add_rounded, size: 22,),
            onPressed: () => _navigateToAddProduct(),
          ),
          
        ],
      ),
      body: Column(
        children: [
          // Search and Filter Section
          Container(
            padding: const EdgeInsets.all(AppDimensions.spacingSmall),
            color: AppConstants.backgroundColor,
            child: Column(
              // --- NEW --- Aligns labels to the left
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Search Bar
                Container(
                  decoration: BoxDecoration(
                    color: const Color(0xFFF8F9FA),
                    borderRadius: BorderRadius.circular(14),
                    border: Border.all(color: Colors.grey[200]!, width: 1),
                  ),
                  child: TextField(
                    controller: _searchController,
                    onChanged: (value) => setState(() => _searchQuery = value),
                    style: AppTextStyles.bodyText,
                    decoration: InputDecoration(
                      hintText: 'Search products...',
                      hintStyle: AppTextStyles.bodyText.copyWith(color: AppConstants.lightTextColor),
                      prefixIcon: const Icon(Icons.search_rounded, color: AppConstants.lightTextColor),
                      border: InputBorder.none,
                      contentPadding: const EdgeInsets.symmetric(
                        horizontal: AppDimensions.spacingMedium,
                        vertical: 12,
                      ),
                    ),
                  ),
                ),
                const SizedBox(height:10),

                // --- NEW --- Category Filter Label
                Padding(
                  padding: const EdgeInsets.only(left: 4.0, bottom: 4.0),
                  child: Text('Category', style: AppTextStyles.bodyTextLink.copyWith(color: Colors.grey, fontSize: 10)),

                ),
                
                // Category Filter Chips
                SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    children: _categories.map((category) => _buildCategoryFilterChip(category)).toList(),
                  ),
                ),
                const SizedBox(height: 6),

                // --- NEW --- Stock Filter Label
                Padding(
                  padding: const EdgeInsets.only(left: 4.0, bottom: 4.0),
                  child: Text('Stock Status',  style: AppTextStyles.bodyTextLink.copyWith(color: Colors.grey, fontSize: 10)),
                ),

                // Stock Filter Pills
                SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    children: _stockFilters.map((filter) => _buildFilterPill(filter)).toList(),
                  ),
                ),
              ],
            ),
          ),
          // Products Grid/List
          Expanded(
            child: _buildProductsView(),
          ),
        ],
      ),
    );
  }

  Widget _buildCategoryFilterChip(String category) {
    final isSelected = _selectedCategory == category;
    return Container(
      margin: const EdgeInsets.only(right: 8),
      child: GestureDetector(
        onTap: () => setState(() => _selectedCategory = category),
        child: Container(
          padding: const EdgeInsets.symmetric(
            horizontal: AppDimensions.spacingMedium,
            vertical: 8,
          ),
        decoration: BoxDecoration(
          color: isSelected
                ? AppConstants.primaryColor
                : Colors.grey[100],
            borderRadius: BorderRadius.circular(20),
             border: Border.all(
              color: isSelected
                  ? AppConstants.primaryColor
                  : Colors.grey[300]!,
              width: 1,
            ),
        ),

        child: Text(
          category,
          style: AppTextStyles.bodyText.copyWith(
            color: isSelected ? Colors.white : AppConstants.textColor,
            fontWeight: isSelected ? FontWeight.w600 : FontWeight.normal,
          ),
        ),
      ),
      ),
    );
  }

  Widget _buildFilterPill(String filter) {
    final isSelected = _selectedStockStatus == filter;
    return Container(
      margin: const EdgeInsets.only(right: 8),
      child: GestureDetector(
        onTap: () => setState(() => _selectedStockStatus = filter),
        child: Container(
          padding: const EdgeInsets.symmetric(
            horizontal: AppDimensions.spacingMedium,
            vertical: 8,
          ),
          decoration: BoxDecoration(
            color: isSelected
                ? AppConstants.primaryColor
                : Colors.grey[100],
            borderRadius: BorderRadius.circular(20),
            border: Border.all(
              color: isSelected
                  ? AppConstants.primaryColor
                  : Colors.grey[300]!,
              width: 1,
            ),
          ),
          child: Text(
            filter,
            style: AppTextStyles.bodyText.copyWith(
              color: isSelected
                  ? Colors.white
                  : AppConstants.textColor,
              fontWeight: isSelected ? FontWeight.w600 : FontWeight.normal,
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildProductsView() {
    if (_filteredProducts.isEmpty) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.inventory_2_outlined,
              size: 64,
              color: AppConstants.lightTextColor,
            ),
            const SizedBox(height: AppDimensions.spacingMedium),
            Text(
              'No products found',
              style: AppTextStyles.heading2.copyWith(
                color: AppConstants.lightTextColor,
              ),
            ),
          ],
        ),
      );
    }

    return Padding(
      padding: const EdgeInsets.all(AppDimensions.spacingSmall),
      child: _isGridView ? _buildGridView() : _buildListView(),
    );
  }

  Widget _buildGridView() {
    return GridView.builder(
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        childAspectRatio: 0.75,
        crossAxisSpacing: AppDimensions.spacingSmall,
        mainAxisSpacing: AppDimensions.spacingSmall,
      ),
      itemCount: _filteredProducts.length,
      itemBuilder: (context, index) => _buildEnhancedProductCard(_filteredProducts[index]),
    );
  }

  Widget _buildListView() {
    return ListView.builder(
      itemCount: _filteredProducts.length,
      itemBuilder: (context, index) => _buildEnhancedProductListTile(_filteredProducts[index]),
    );
  }

  Widget _buildEnhancedProductCard(Product product) {
    return Container(
      // padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        color: AppConstants.backgroundColor,
        borderRadius: BorderRadius.circular(
          AppConstants.getPlatformBorderRadius(context),
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            spreadRadius: 0,
            blurRadius: 10,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        child: GestureDetector(
          onTap: () => _showProductMenu(context, product),
          child: InkWell(
            // onTap: () => _showProductDetails(product),
            // borderRadius: BorderRadius.circular(
            //   AppConstants.getPlatformBorderRadius(context),
            // ),
            child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Product Image with badges
              Expanded(
                flex: 3,
                child: Stack(
                  children: [
                    Container(
                      width: double.infinity,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.vertical(
                          top: Radius.circular(
                            AppConstants.getPlatformBorderRadius(context),
                          ),
                        ),
                        image: DecorationImage(
                          image: AssetImage(product.image),
                          fit: BoxFit.cover,
                        ),
                      ),
                    ),
                    // Hot Deal Badge
                    if (product.isHotDeal)
                      Positioned(
                        top: 10,
                        left: 10,
                        child: Container(
                          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                          decoration: BoxDecoration(
                            color: AppConstants.errorColor,
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              const Icon(
                                Icons.local_fire_department_rounded,
                                color: Colors.white,
                                size: 12,
                              ),
                              const SizedBox(width: 2),
                              Text(
                                'HOT',
                                style: AppTextStyles.labelText.copyWith(
                                  color: Colors.white,
                                  fontSize: 10,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    // Stock Status Badge
                    Positioned(
                      top: 10,
                      right: 10,
                      child: Container(
                        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                        decoration: BoxDecoration(
                          color: product.stockStatusColor.withOpacity(0.9),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Text(
                          '${product.currentStock}',
                          style: AppTextStyles.labelText.copyWith(
                            color: Colors.white,
                            fontSize: 10,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),

                  ],
                ),
              ),
              // Product Info
              Expanded(
                flex: 3,
                child: Padding(
                  padding: const EdgeInsets.all(8),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Category Tag
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                        decoration: BoxDecoration(
                          color: AppConstants.primaryColor.withOpacity(0.1),
                          borderRadius: BorderRadius.circular(4),
                        ),
                        child: Text(
                          product.category,
                          style: AppTextStyles.labelText.copyWith(
                            color: AppConstants.primaryColor,
                            fontSize: 10,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                      const SizedBox(height: 4),
                      // Product Name with three dots menu
                      Row(
                        children: [
                          Expanded(
                            child: Text(
                              product.name,
                              style: AppTextStyles.bodyText.copyWith(
                                fontWeight: FontWeight.w600,
                                fontSize: 16,
                              ),
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                          // PopupMenuButton(
                          //   icon: Icon(
                          //     Icons.more_vert_rounded,
                          //     color: AppConstants.lightTextColor,
                          //     size: 18,
                          //   ),
                          //   shape: RoundedRectangleBorder(
                          //     borderRadius: BorderRadius.circular(8),
                          //   ),
                          //   itemBuilder: (context) => [
                          //     PopupMenuItem(
                          //       value: 'edit',
                          //       child: Row(
                          //         children: [
                          //           const Icon(Icons.edit_rounded, size: 18, color: AppConstants.primaryColor),
                          //           const SizedBox(width: 8),
                          //           Text('Edit', style: AppTextStyles.bodyText),
                          //         ],
                          //       ),
                          //     ),
                          //     PopupMenuItem(
                          //       value: 'stock',
                          //       child: Row(
                          //         children: [
                          //           const Icon(Icons.inventory_rounded, size: 18, color: AppConstants.secondaryColor),
                          //           const SizedBox(width: 8),
                          //           Text('Update Stock', style: AppTextStyles.bodyText),
                          //         ],
                          //       ),
                          //     ),
                          //     PopupMenuItem(
                          //       value: 'delete',
                          //       child: Row(
                          //         children: [
                          //           const Icon(Icons.delete_rounded, size: 18, color: AppConstants.errorColor),
                          //           const SizedBox(width: 8),
                          //           Text('Delete', style: AppTextStyles.bodyText),
                          //         ],
                          //       ),
                          //     ),
                          //   ],
                          //   onSelected: (value) {
                          //     switch (value) {
                          //       case 'edit':
                          //         _navigateToEditProduct(product);
                          //         break;
                          //       case 'stock':
                          //         _showStockUpdateDialog(product);
                          //         break;
                          //       case 'delete':
                          //         _deleteProduct(product);
                          //         break;
                          //     }
                          //   },
                          // ),
                        ],
                      ),
                     const SizedBox(height: 4),
                      // Price Row
                      Row(
                        children: [
                          if (product.isHotDeal && product.originalPrice != null) ...[
                            Text(
                              'RM${product.originalPrice!.toStringAsFixed(2)}',
                              style: AppTextStyles.labelText.copyWith(
                                decoration: TextDecoration.lineThrough,
                                color: AppConstants.lightTextColor,
                                fontSize: 11,
                              ),
                            ),
                            const SizedBox(width: 4),
                          ],
                          Text(
                            'RM${product.price.toStringAsFixed(2)}',
                            style: AppTextStyles.bodyText.copyWith(
                              fontWeight: FontWeight.bold,
                              color: product.isHotDeal ? AppConstants.errorColor : AppConstants.primaryColor,
                              fontSize: 14,
                            ),
                          ),
                        ],
                      ),
                      // const SizedBox(height: 1),
                      // Stock Status
                      Text(
                        product.stockStatus,
                        style: AppTextStyles.labelText.copyWith(
                          color: product.stockStatusColor,
                          fontSize: 11,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
      ));
  }

  Widget _buildEnhancedProductListTile(Product product) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: AppConstants.backgroundColor,
        borderRadius: BorderRadius.circular(
          AppConstants.getPlatformBorderRadius(context),
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            spreadRadius: 0,
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          // onTap: () => _showProductDetails(product),
          // borderRadius: BorderRadius.circular(
          //   AppConstants.getPlatformBorderRadius(context),
          // ),
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Row(
              children: [
                // Product Image
                Stack(
                  children: [
                    Container(
                      width: 60,
                      height: 60,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(8),
                        image: DecorationImage(
                          image: AssetImage(product.image),
                          fit: BoxFit.cover,
                        ),
                      ),
                    ),
                    if (product.isHotDeal)
                      Positioned(
                        top: -2,
                        right: -2,
                        child: Container(
                          padding: const EdgeInsets.all(2),
                          decoration: BoxDecoration(
                            color: AppConstants.errorColor,
                            shape: BoxShape.circle,
                          ),
                          child: const Icon(
                            Icons.local_fire_department_rounded,
                            color: Colors.white,
                            size: 12,
                          ),
                        ),
                      ),
                  ],
                ),
                const SizedBox(width: AppDimensions.spacingMedium),
                // Product Details
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                            decoration: BoxDecoration(
                              color: AppConstants.primaryColor.withOpacity(0.1),
                              borderRadius: BorderRadius.circular(4),
                            ),
                            child: Text(
                              product.category,
                              style: AppTextStyles.labelText.copyWith(
                                color: AppConstants.primaryColor,
                                fontSize: 10,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                          const Spacer(),
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                            decoration: BoxDecoration(
                              color: product.stockStatusColor.withOpacity(0.1),
                              borderRadius: BorderRadius.circular(4),
                            ),
                            child: Text(
                              '${product.currentStock} units',
                              style: AppTextStyles.labelText.copyWith(
                                color: product.stockStatusColor,
                                fontSize: 10,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 4),
                      Text(
                        product.name,
                        style: AppTextStyles.bodyText.copyWith(
                          fontWeight: FontWeight.w600,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                      const SizedBox(height: 4),
                      Row(
                        children: [
                          if (product.isHotDeal && product.originalPrice != null) ...[
                            Text(
                              'RM${product.originalPrice!.toStringAsFixed(2)}',
                              style: AppTextStyles.labelText.copyWith(
                                decoration: TextDecoration.lineThrough,
                                color: AppConstants.lightTextColor,
                                fontSize: 12,
                              ),
                            ),
                            const SizedBox(width: 4),
                          ],
                          Text(
                            'RM${product.price.toStringAsFixed(2)}',
                            style: AppTextStyles.bodyText.copyWith(
                              fontWeight: FontWeight.bold,
                              color: product.isHotDeal ? AppConstants.errorColor : AppConstants.primaryColor,
                            ),
                          ),
                          const Spacer(),
                          Text(
                            product.stockStatus,
                            style: AppTextStyles.labelText.copyWith(
                              color: product.stockStatusColor,
                              fontSize: 12,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                // Action Menu
                PopupMenuButton(
                  icon: Icon(
                    Icons.more_vert_rounded,
                    color: AppConstants.lightTextColor,
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                  itemBuilder: (context) => [
                    PopupMenuItem(
                      value: 'edit',
                      child: Row(
                        children: [
                          const Icon(Icons.edit_rounded, size: 18, color: AppConstants.primaryColor),
                          const SizedBox(width: 8),
                          Text('Edit', style: AppTextStyles.bodyText),
                        ],
                      ),
                    ),
                    PopupMenuItem(
                      value: 'stock',
                      child: Row(
                        children: [
                          const Icon(Icons.inventory_rounded, size: 18, color: AppConstants.secondaryColor),
                          const SizedBox(width: 8),
                          Text('Update Stock', style: AppTextStyles.bodyText),
                        ],
                      ),
                    ),
                    PopupMenuItem(
                      value: 'delete',
                      child: Row(
                        children: [
                          const Icon(Icons.delete_rounded, size: 18, color: AppConstants.errorColor),
                          const SizedBox(width: 8),
                          Text('Delete', style: AppTextStyles.bodyText),
                        ],
                      ),
                    ),
                  ],
                  onSelected: (value) {
                    switch (value) {
                      case 'edit':
                        _navigateToEditProduct(product);
                        break;
                      case 'stock':
                        _showStockUpdateDialog(product);
                        break;
                      case 'delete':
                        _deleteProduct(product);
                        break;
                    }
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

 void _navigateToAddProduct() {
  Navigator.push(
    context,
    MaterialPageRoute(
      builder: (context) => const AddProductScreen(),
    ),
  ).then((newProduct) {
    if (newProduct != null && newProduct is Product) {
      setState(() {
        _allProducts.add(newProduct);
      });
    }
  });
}

void _navigateToEditProduct(Product product) {
  Navigator.push(
    context,
    MaterialPageRoute(
      builder: (context) => AddProductScreen(product: product),
    ),
  ).then((updatedProduct) {
    if (updatedProduct != null && updatedProduct is Product) {
      setState(() {
        final index = _allProducts.indexWhere((p) => p.id == updatedProduct.id);
        if (index != -1) {
          _allProducts[index] = updatedProduct;
        }
      });
    }
  });
}

  void _showProductDetails(Product product) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
        ),
        title: Text(
          product.name,
          style: AppTextStyles.heading2.copyWith(
            fontSize: 18,
            fontWeight: FontWeight.w600,
          ),
        ),
        content: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(8),
                child: Image.asset(
                  product.image,
                  height: 150,
                  width: double.infinity,
                  fit: BoxFit.cover,
                ),
              ),
                  const SizedBox(height: 4),
              Row(
                children: [
                  if (product.isHotDeal && product.originalPrice != null) ...[
                    Text(
                      'Original: RM${product.originalPrice!.toStringAsFixed(2)}',
                      style: AppTextStyles.bodyText.copyWith(
                        fontSize: 14,
                        decoration: TextDecoration.lineThrough,
                        color: AppConstants.lightTextColor,
                      ),
                    ),
                    const SizedBox(width: 8),
                  ],
                  Text(
                    'Price: RM${product.price.toStringAsFixed(2)}',
                    style: AppTextStyles.bodyText.copyWith(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: product.isHotDeal ? AppConstants.errorColor : AppConstants.primaryColor,
                    ),
                  ),
                ],
              ),
                            const SizedBox(height: 8),

                _buildDetailRow('Description', product.description),
              _buildDetailRow('Category', product.category),
              _buildDetailRow('SKU', product.sku),
              const SizedBox(height: 3),
              Divider(
  color: Colors.grey, // Optional: Set the color of the divider
  thickness: 0.5,     // Optional: Set the thickness of the divider
  height: 20.0,      // Optional: Set the height of the space occupied by the divider
  indent: 1.0,      // Optional: Set the start indentation
  endIndent: 1.0,   // Optional: Set the end indentation
),
              _buildDetailRow('Current Stock', '${product.currentStock} ${product.unit}'),
              _buildDetailRow('Min Stock', '${product.minStock} ${product.unit}'),
              _buildDetailRow('Max Stock', '${product.maxStock} ${product.unit}'),
              const SizedBox(height: 12),
              Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: product.stockStatusColor.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Row(
                  children: [
                    Icon(
                      Icons.inventory_rounded,
                      color: product.stockStatusColor,
                      size: 16,
                    ),
                    const SizedBox(width: 8),
                    Text(
                      'Status: ${product.stockStatus}',
                      style: AppTextStyles.bodyText.copyWith(
                        color: product.stockStatusColor,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),
              if (product.isHotDeal)
                Container(
                  margin: const EdgeInsets.only(top: 8),
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: AppConstants.errorColor.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Row(
                    children: [
                      const Icon(
                        Icons.local_fire_department_rounded,
                        color: AppConstants.errorColor,
                        size: 16,
                      ),
                      const SizedBox(width: 8),
                      Text(
                        'Hot Deal Active!',
                        style: AppTextStyles.bodyText.copyWith(
                          color: AppConstants.errorColor,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text(
              'Close',
              style: AppTextStyles.bodyText.copyWith(
                color: AppConstants.lightTextColor,
              ),
            ),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
              _navigateToEditProduct(product);
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: AppConstants.primaryColor,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
            child: Text(
              'Edit',
              style: AppTextStyles.bodyText.copyWith(
                color: Colors.white,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDetailRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 1),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 90,
            child: Text(
              '$label:',
              style: AppTextStyles.bodyText.copyWith(
                color: AppConstants.lightTextColor,
                fontWeight: FontWeight.w600,
                fontSize: 12,
              ),
            ),
          ),
          Expanded(
            child: Text(
              value,
              style: AppTextStyles.bodyText.copyWith(
                fontSize: 12,
              ),
            ),
          ),
        ],
      ),
    );
  }

  void _showProductMenu(BuildContext context, Product product) {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) => Container(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              product.name,
              style: AppTextStyles.heading3.copyWith(
                fontWeight: FontWeight.w600,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 20),
            ListTile(
              leading: const Icon(Icons.edit_rounded, color: AppConstants.primaryColor),
              title: Text('Edit Product', style: AppTextStyles.bodyText),
              onTap: () {
                Navigator.pop(context);
                _navigateToEditProduct(product);
              },
            ),
            ListTile(
              leading: const Icon(Icons.inventory_rounded, color: AppConstants.secondaryColor),
              title: Text('Update Stock', style: AppTextStyles.bodyText),
              onTap: () {
                Navigator.pop(context);
                _showStockUpdateDialog(product);
              },
            ),
            ListTile(
              leading: const Icon(Icons.delete_rounded, color: AppConstants.errorColor),
              title: Text('Delete Product', style: AppTextStyles.bodyText),
              onTap: () {
                Navigator.pop(context);
                _deleteProduct(product);
              },
            ),
            const SizedBox(height: 10),
          ],
        ),
      ),
    );
  }

  void _showStockUpdateDialog(Product product) {
    final controller = TextEditingController(text: product.currentStock.toString());
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
        ),
        title: Text(
          'Update Stock',
          style: AppTextStyles.heading3.copyWith(
            fontWeight: FontWeight.w600,
          ),
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              product.name,
              style: AppTextStyles.bodyText.copyWith(
                color: AppConstants.lightTextColor,
              ),
            ),
            const SizedBox(height: AppDimensions.spacingMedium),
            TextField(
              controller: controller,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(
                labelText: 'New Quantity',
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text(
              'Cancel',
              style: AppTextStyles.bodyText.copyWith(
                color: AppConstants.lightTextColor,
              ),
            ),
          ),
          ElevatedButton(
            onPressed: () {
              // Your update logic here
              Navigator.pop(context);
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: AppConstants.primaryColor,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8),
              ),
            ),
            child: Text(
              'Confirm',
              style: AppTextStyles.bodyText.copyWith(
                color: Colors.white,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
    );
  }

  void _deleteProduct(Product product) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
        ),
        title: Text(
          'Confirm Deletion',
          style: AppTextStyles.heading3.copyWith(
            fontWeight: FontWeight.w600,
          ),
        ),
        content: Text(
          'Are you sure you want to delete ${product.name}? This action cannot be undone.',
          style: AppTextStyles.bodyText,
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text(
              'Cancel',
              style: AppTextStyles.bodyText.copyWith(
                color: AppConstants.lightTextColor,
              ),
            ),
          ),
          ElevatedButton(
            onPressed: () {
              setState(() => _allProducts.remove(product));
              Navigator.pop(context);
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: AppConstants.errorColor,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8),
              ),
            ),
            child: Text(
              'Delete',
              style: AppTextStyles.bodyText.copyWith(
                color: Colors.white,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
    );
  }

  // void _showProductMenu(BuildContext context, Product product) {
  //   showModalBottomSheet(
  //     context: context,
  //     shape: const RoundedRectangleBorder(
  //       borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
  //     ),
  //     builder: (context) => Container(
  //       padding: const EdgeInsets.all(16),
  //       child: Column(
  //         mainAxisSize: MainAxisSize.min,
  //         children: [
  //           ListTile(
  //             leading: const Icon(Icons.visibility_rounded, color: AppConstants.primaryColor),
  //             title: Text('View Details', style: AppTextStyles.bodyText),
  //             onTap: () {
  //               Navigator.pop(context);
  //               _showProductDetails(product);
  //             },
  //           ),
  //           ListTile(
  //             leading: const Icon(Icons.edit_rounded, color: AppConstants.primaryColor),
  //             title: Text('Edit Product', style: AppTextStyles.bodyText),
  //             onTap: () {
  //               Navigator.pop(context);
  //               _navigateToEditProduct(product);
  //             },
  //           ),
  //           ListTile(
  //             leading: const Icon(Icons.inventory_rounded, color: AppConstants.secondaryColor),
  //             title: Text('Update Stock', style: AppTextStyles.bodyText),
  //             onTap: () {
  //               Navigator.pop(context);
  //               _showStockUpdateDialog(product);
  //             },
  //           ),
  //           ListTile(
  //             leading: const Icon(Icons.delete_rounded, color: AppConstants.errorColor),
  //             title: Text('Delete Product', style: AppTextStyles.bodyText),
  //             onTap: () {
  //               Navigator.pop(context);
  //               _deleteProduct(product);
  //             },
  //           ),
  //         ],
  //       ),
  //     ),
  //   );
  // }
}