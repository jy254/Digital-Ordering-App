import 'package:flutter/material.dart';
import 'package:vag2_app/core/constants.dart';
import 'package:vag2_app/core/dimensions.dart';
import 'package:vag2_app/core/text_styles.dart';
import 'package:vag2_app/widgets/platform_aware_widget.dart';
import 'package:vag2_app/models/product.dart';

class LowStockScreen extends StatefulWidget {
  const LowStockScreen({super.key});

  @override
  State<LowStockScreen> createState() => _LowStockScreenState();
}

class _LowStockScreenState extends State<LowStockScreen> {
  final List<Map<String, dynamic>> _lowStockItems = [
    {
      'id': 'PRD-001',
      'name': 'Fresh Carrots',
      'category': 'Vegetables',
      'currentStock': 5,
      'minThreshold': 20,
      'maxCapacity': 100,
      'unit': 'kg',
      'price': 3.50,
      'supplier': 'Green Valley Farms',
      'lastRestocked': DateTime.now().subtract(const Duration(days: 3)),
      'averageDailySales': 8,
      'image': 'assets/carrot.png',
      'priority': 'Critical',
    },
    {
      'id': 'PRD-002',
      'name': 'Organic Spinach',
      'category': 'Leafy Greens',
      'currentStock': 12,
      'minThreshold': 25,
      'maxCapacity': 80,
      'unit': 'kg',
      'price': 4.20,
      'supplier': 'Organic Harvest Co.',
      'lastRestocked': DateTime.now().subtract(const Duration(days: 2)),
      'averageDailySales': 6,
      'image': 'assets/vegetable.png',
      'priority': 'High',
    },
    {
      'id': 'PRD-003',
      'name': 'Red Bell Peppers',
      'category': 'Vegetables',
      'currentStock': 8,
      'minThreshold': 15,
      'maxCapacity': 60,
      'unit': 'kg',
      'price': 5.80,
      'supplier': 'Fresh Produce Ltd.',
      'lastRestocked': DateTime.now().subtract(const Duration(days: 1)),
      'averageDailySales': 4,
      'image': 'assets/vegetable.png',
      'priority': 'High',
    },
    {
      'id': 'PRD-004',
      'name': 'Fresh Tomatoes',
      'category': 'Vegetables',
      'currentStock': 18,
      'minThreshold': 30,
      'maxCapacity': 120,
      'unit': 'kg',
      'price': 4.50,
      'supplier': 'Sunny Farms',
      'lastRestocked': DateTime.now().subtract(const Duration(days: 4)),
      'averageDailySales': 12,
      'image': 'assets/vegetable.png',
      'priority': 'Medium',
    },
    {
      'id': 'PRD-005',
      'name': 'Green Broccoli',
      'category': 'Vegetables',
      'currentStock': 7,
      'minThreshold': 20,
      'maxCapacity': 70,
      'unit': 'kg',
      'price': 6.20,
      'supplier': 'Garden Fresh Supplies',
      'lastRestocked': DateTime.now().subtract(const Duration(days: 5)),
      'averageDailySales': 5,
      'image': 'assets/vegetable.png',
      'priority': 'High',
    },
    {
      'id': 'PRD-006',
      'name': 'Sweet Corn',
      'category': 'Vegetables',
      'currentStock': 14,
      'minThreshold': 25,
      'maxCapacity': 90,
      'unit': 'kg',
      'price': 3.80,
      'supplier': 'Countryside Farms',
      'lastRestocked': DateTime.now().subtract(const Duration(days: 2)),
      'averageDailySales': 7,
      'image': 'assets/vegetable.png',
      'priority': 'Medium',
    },
    {
      'id': 'PRD-007',
      'name': 'Fresh Cucumbers',
      'category': 'Vegetables',
      'currentStock': 3,
      'minThreshold': 18,
      'maxCapacity': 75,
      'unit': 'kg',
      'price': 2.90,
      'supplier': 'Green Valley Farms',
      'lastRestocked': DateTime.now().subtract(const Duration(days: 6)),
      'averageDailySales': 9,
      'image': 'assets/vegetable.png',
      'priority': 'Critical',
    },
    {
      'id': 'PRD-008',
      'name': 'Purple Eggplant',
      'category': 'Vegetables',
      'currentStock': 11,
      'minThreshold': 22,
      'maxCapacity': 65,
      'unit': 'kg',
      'price': 4.70,
      'supplier': 'Fresh Produce Ltd.',
      'lastRestocked': DateTime.now().subtract(const Duration(days: 3)),
      'averageDailySales': 3,
      'image': 'assets/vegetable.png',
      'priority': 'Medium',
    },
  ];

  String _selectedFilter = 'All';
  final List<String> _filterOptions = ['All', 'Critical', 'High', 'Medium'];

  @override
  Widget build(BuildContext context) {
    final filteredItems = _getFilteredItems();
    
    return Scaffold(
      backgroundColor: AppConstants.backgroundColor,
      appBar: PlatformAppBar(
        title: 'Low Stock Items',
        backgroundColor: AppConstants.backgroundColor,
        foregroundColor: AppConstants.textColor,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: Column(
        children: [
          // Header with count and filters
          Container(
            padding: const EdgeInsets.all(18),
            color: Colors.white,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            '${filteredItems.length} Items Need Restocking',
                            style: AppTextStyles.heading3,
                          ),
                          const SizedBox(height: 4),
                          Text(
                            'Total value: RM${_calculateTotalValue(filteredItems).toStringAsFixed(2)}',
                            style: AppTextStyles.bodyText.copyWith(
                              color: AppConstants.secondaryColor,
                            ),
                          ),
                        ],
                      ),
                    ),
                    // ElevatedButton(
                    //   onPressed: _bulkRestock,
                    //   style: ElevatedButton.styleFrom(
                    //     backgroundColor: AppConstants.primaryColor,
                    //     foregroundColor: Colors.white,
                    //   ),
                    //   child: const Text('Bulk Restock'),
                    // ),
                  ],
                ),
                
                const SizedBox(height: AppDimensions.spacingSmall),
                
                // Priority filter chips - Updated to match product filter design
                SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    children: _filterOptions.map((filter) {
                      final isSelected = _selectedFilter == filter;
                      return Padding(
                        padding: const EdgeInsets.only(right: 8),
                        child: FilterChip(
                          label: Text(filter),
                          selected: isSelected,
                          onSelected: (selected) {
                            setState(() {
                              _selectedFilter = filter;
                            });
                          },
                          backgroundColor: Colors.grey[100],
                          selectedColor: AppConstants.primaryColor.withOpacity(0.2),
                          labelStyle: AppTextStyles.bodyText.copyWith(
                            color: isSelected ? AppConstants.primaryColor : Colors.grey[700],
                            fontWeight: isSelected ? FontWeight.w600 : FontWeight.normal,
                          ),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(20),
                            side: BorderSide(
                              color: isSelected ? AppConstants.primaryColor : Colors.transparent,
                            ),
                          ),
                        ),
                      );
                    }).toList(),
                  ),
                ),
                
                const SizedBox(height: AppDimensions.spacingSmall),
                
                // Quick stats
                Row(
                  children: [
                    Expanded(
                      child: _buildQuickStat(
                        'Critical',
                        '${_getCountByPriority('Critical')}',
                        AppConstants.errorColor,
                      ),
                    ),
                    Expanded(
                      child: _buildQuickStat(
                        'High',
                        '${_getCountByPriority('High')}',
                        AppConstants.warningColor,
                      ),
                    ),
                    Expanded(
                      child: _buildQuickStat(
                        'Medium',
                        '${_getCountByPriority('Medium')}',
                        AppConstants.secondaryColor,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          
          // Items list
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.all(AppDimensions.spacingMedium),
              itemCount: filteredItems.length,
              itemBuilder: (context, index) {
                final item = filteredItems[index];
                return _buildStockItemCard(item, index);
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildQuickStat(String label, String value, Color color) {
    return Container(
      padding: const EdgeInsets.all(8),
      margin: const EdgeInsets.symmetric(horizontal: 4),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Column(
        children: [
          Text(
            value,
            style: AppTextStyles.bodyTextBold.copyWith(
              color: color,
              fontSize: 16,
            ),
          ),
          Text(
            label,
            style: AppTextStyles.labelText.copyWith(
              color: color,
              fontWeight: FontWeight.w600,
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }

  Widget _buildStockItemCard(Map<String, dynamic> item, int index) {
    final priorityColor = _getPriorityColor(item['priority']);
    final stockPercentage = item['currentStock'] / item['maxCapacity'];
    final daysUntilEmpty = _calculateDaysUntilEmpty(item);
    
    return Container(
      margin: const EdgeInsets.only(bottom: AppDimensions.spacingMedium),
      padding: EdgeInsets.all(2),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.1),
            spreadRadius: 2,
            blurRadius: 5,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(AppDimensions.spacingSmall),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Header row
                Row(
                  children: [
                    // Product image
                    Container(
                      width: 55,
                      height: 55,
                      decoration: BoxDecoration(
                        color: AppConstants.surfaceColor,
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(8),
                        child: Image.asset(
                          item['image'],
                          fit: BoxFit.cover,
                          errorBuilder: (context, error, stackTrace) {
                            return Icon(
                              Icons.inventory_2,
                              color: AppConstants.lightTextColor,
                            );
                          },
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            item['name'],
                            style: AppTextStyles.bodyTextBold,
                          ),
                          const SizedBox(height: 1),
                          Text(
                            '${item['category']} • ${item['id']}',
                            style: AppTextStyles.bodyText.copyWith(
                              color: AppConstants.lightTextColor,
                              fontSize: 12,
                            ),
                          ),
                        ],
                      ),
                    ),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                      decoration: BoxDecoration(
                        color: priorityColor.withOpacity(0.1),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Text(
                        item['priority'],
                        style: AppTextStyles.labelText.copyWith(
                          color: priorityColor,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ],
                ),
                
                const SizedBox(height: AppDimensions.spacingMedium),
                
                // Stock level
                Row(
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                'Current Stock',
                                style: AppTextStyles.labelText.copyWith(
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                              Text(
                                '${item['currentStock']}/${item['maxCapacity']} ${item['unit']}',
                                style: AppTextStyles.labelText.copyWith(
                                  color: AppConstants.lightTextColor,
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 4),
                          LinearProgressIndicator(
                            value: stockPercentage,
                            backgroundColor: AppConstants.surfaceColor,
                            valueColor: AlwaysStoppedAnimation<Color>(
                              stockPercentage < 0.2 ? AppConstants.errorColor :
                              stockPercentage < 0.4 ? AppConstants.warningColor :
                              AppConstants.successColor,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                
                const SizedBox(height: AppDimensions.spacingMedium),
                
                // Details grid
                Row(
                  children: [
                    Expanded(
                      child: _buildDetailItem(
                        'Min Threshold',
                        '${item['minThreshold']} ${item['unit']}',
                        Icons.warning_outlined,
                      ),
                    ),
                    Expanded(
                      child: _buildDetailItem(
                        'Daily Sales',
                        '${item['averageDailySales']} ${item['unit']}',
                        Icons.trending_up,
                      ),
                    ),
                  ],
                ),
                
                const SizedBox(height: AppDimensions.spacingSmall),
                
                Row(
                  children: [
                    Expanded(
                      child: _buildDetailItem(
                        'Price per ${item['unit']}',
                        'RM${item['price'].toStringAsFixed(2)}',
                        Icons.attach_money,
                      ),
                    ),
                    Expanded(
                      child: _buildDetailItem(
                        'Days Until Empty',
                        '$daysUntilEmpty days',
                        Icons.schedule,
                      ),
                    ),
                  ],
                ),
                
                // const SizedBox(height: AppDimensions.spacingMedium),
                
                // Supplier info
                // Container(
                //   padding: const EdgeInsets.all(12),
                //   decoration: BoxDecoration(
                //     color: AppConstants.surfaceColor,
                //     borderRadius: BorderRadius.circular(8),
                //   ),
                //   child: Row(
                //     children: [
                //       Icon(
                //         Icons.business,
                //         size: 16,
                //         color: AppConstants.lightTextColor,
                //       ),
                //       const SizedBox(width: 8),
                //       Expanded(
                //         child: Column(
                //           crossAxisAlignment: CrossAxisAlignment.start,
                //           children: [
                //             Text(
                //               'Supplier',
                //               style: AppTextStyles.labelText.copyWith(
                //                 fontWeight: FontWeight.w600,
                //               ),
                //             ),
                //             Text(
                //               item['supplier'],
                //               style: AppTextStyles.labelText.copyWith(
                //                 color: AppConstants.lightTextColor,
                //               ),
                //             ),
                //           ],
                //         ),
                //       ),
                //       Text(
                //         'Last: ${_formatDate(item['lastRestocked'])}',
                //         style: AppTextStyles.labelText.copyWith(
                //           color: AppConstants.lightTextColor,
                //         ),
                //       ),
                //     ],
                //   ),
                // ),
              ],
            ),
          ),
          
           Padding(
          padding: const EdgeInsets.only(right:AppDimensions.spacingMedium,left:AppDimensions.spacingMedium,bottom: AppDimensions.spacingSmall),
          child: SizedBox(
            width: double.infinity,
            child: ElevatedButton.icon(
              onPressed: () => _restockItem(item),
              // icon: const Icon(Icons.add_shopping_cart, size: 18),
              label: const Text('Restock'),
              style: ElevatedButton.styleFrom(
                backgroundColor: priorityColor,
                foregroundColor: Colors.white,
                padding:
                    const EdgeInsets.symmetric(vertical: 14, horizontal: 16),
                textStyle: const TextStyle(fontWeight: FontWeight.w600),
              ),
            ),
          ),
        ),
        ],
      ),
    );
  }

  Widget _buildDetailItem(String label, String value, IconData icon) {
    return Container(
      padding: const EdgeInsets.all(8),
      child: Row(
        children: [
          Icon(
            icon,
            size: 16,
            color: AppConstants.lightTextColor,
          ),
          const SizedBox(width: 6),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: AppTextStyles.labelText.copyWith(
                    fontSize: 11,
                    color: AppConstants.lightTextColor,
                  ),
                ),
                Text(
                  value,
                  style: AppTextStyles.labelText.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  List<Map<String, dynamic>> _getFilteredItems() {
    if (_selectedFilter == 'All') {
      return _lowStockItems;
    }
    return _lowStockItems.where((item) => item['priority'] == _selectedFilter).toList();
  }

  Color _getPriorityColor(String priority) {
    switch (priority.toLowerCase()) {
      case 'critical':
        return AppConstants.errorColor;
      case 'high':
        return AppConstants.warningColor;
      case 'medium':
        return AppConstants.secondaryColor;
      default:
        return AppConstants.lightTextColor;
    }
  }

  int _getCountByPriority(String priority) {
    return _lowStockItems.where((item) => item['priority'] == priority).length;
  }

  double _calculateTotalValue(List<Map<String, dynamic>> items) {
    return items.fold<double>(0, (sum, item) => sum + (item['currentStock'] * item['price']));
  }

  int _calculateDaysUntilEmpty(Map<String, dynamic> item) {
    if (item['averageDailySales'] == 0) return 999;
    return (item['currentStock'] / item['averageDailySales']).ceil();
  }

  String _formatDate(DateTime date) {
    return '${date.day}/${date.month}/${date.year}';
  }

  void _contactSupplier(Map<String, dynamic> item) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Contact ${item['supplier']}'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Contact supplier for ${item['name']} restocking.',
              style: AppTextStyles.bodyText,
            ),
            const SizedBox(height: AppDimensions.spacingMedium),
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: AppConstants.surfaceColor,
                borderRadius: BorderRadius.circular(8),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Supplier: ${item['supplier']}',
                    style: AppTextStyles.bodyText.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  Text(
                    'Product: ${item['name']}',
                    style: AppTextStyles.bodyText,
                  ),
                  Text(
                    'Current Stock: ${item['currentStock']} ${item['unit']}',
                    style: AppTextStyles.bodyText,
                  ),
                  Text(
                    'Recommended Order: ${item['maxCapacity'] - item['currentStock']} ${item['unit']}',
                    style: AppTextStyles.bodyText,
                  ),
                ],
              ),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text('Contacting ${item['supplier']}...'),
                  backgroundColor: AppConstants.primaryColor,
                ),
              );
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: AppConstants.primaryColor,
            ),
            child: const Text('Contact'),
          ),
        ],
      ),
    );
  }

  void _restockItem(Map<String, dynamic> item) {
    final recommendedQuantity = item['maxCapacity'] - item['currentStock'];
    final TextEditingController quantityController = TextEditingController(
      text: recommendedQuantity.toString(),
    );
    
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Restock ${item['name']}'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              'Enter the quantity to restock:',
              style: AppTextStyles.bodyText,
            ),
            const SizedBox(height: AppDimensions.spacingMedium),
            TextField(
              controller: quantityController,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(
                labelText: 'Quantity (${item['unit']})',
                border: const OutlineInputBorder(),
                suffixText: item['unit'],
              ),
            ),
            const SizedBox(height: AppDimensions.spacingSmall),
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: AppConstants.surfaceColor,
                borderRadius: BorderRadius.circular(8),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Current Stock: ${item['currentStock']} ${item['unit']}',
                    style: AppTextStyles.labelText,
                  ),
                  Text(
                    'Max Capacity: ${item['maxCapacity']} ${item['unit']}',
                    style: AppTextStyles.labelText,
                  ),
                  Text(
                    'Recommended: $recommendedQuantity ${item['unit']}',
                    style: AppTextStyles.labelText.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () {
              final quantity = int.tryParse(quantityController.text) ?? 0;
              if (quantity > 0) {
                Navigator.pop(context);
                _performRestock(item, quantity);
              }
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: AppConstants.primaryColor,
            ),
            child: const Text('Restock'),
          ),
        ],
      ),
    );
  }

  void _performRestock(Map<String, dynamic> item, int quantity) {
    setState(() {
      item['currentStock'] += quantity;
      item['lastRestocked'] = DateTime.now();
      
      // Remove from low stock list if stock is now above threshold
      if (item['currentStock'] >= item['minThreshold']) {
        _lowStockItems.removeWhere((i) => i['id'] == item['id']);
      }
    });
    
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('${item['name']} restocked with $quantity ${item['unit']}'),
        backgroundColor: AppConstants.successColor,
      ),
    );
  }

  void _bulkRestock() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Bulk Restock'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              'This will automatically restock all items to their maximum capacity.',
              style: AppTextStyles.bodyText,
            ),
            const SizedBox(height: AppDimensions.spacingMedium),
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: AppConstants.surfaceColor,
                borderRadius: BorderRadius.circular(8),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Items to restock: ${_lowStockItems.length}',
                    style: AppTextStyles.bodyText.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  Text(
                    'Estimated cost: RM${_calculateBulkRestockCost().toStringAsFixed(2)}',
                    style: AppTextStyles.bodyText,
                  ),
                ],
              ),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
              _performBulkRestock();
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: AppConstants.primaryColor,
            ),
            child: const Text('Confirm'),
          ),
        ],
      ),
    );
  }

  double _calculateBulkRestockCost() {
    return _lowStockItems.fold<double>(0, (sum, item) {
      final quantityNeeded = item['maxCapacity'] - item['currentStock'];
      return sum + (quantityNeeded * item['price']);
    });
  }

  void _performBulkRestock() {
    final count = _lowStockItems.length;
    setState(() {
      for (var item in _lowStockItems) {
        item['currentStock'] = item['maxCapacity'];
        item['lastRestocked'] = DateTime.now();
      }
      _lowStockItems.clear();
    });
    
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('$count items restocked successfully'),
        backgroundColor: AppConstants.successColor,
      ),
    );
  }
}