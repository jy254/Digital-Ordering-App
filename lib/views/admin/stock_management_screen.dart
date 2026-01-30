import 'package:flutter/material.dart';
import 'package:vag2_app/core/constants.dart';
import 'package:vag2_app/core/text_styles.dart';
import 'package:vag2_app/core/dimensions.dart';
import 'package:vag2_app/widgets/platform_aware_widget.dart';

class StockManagementScreen extends StatefulWidget {
  const StockManagementScreen({super.key});

  @override
  State<StockManagementScreen> createState() => _StockManagementScreenState();
}

class _StockManagementScreenState extends State<StockManagementScreen> {
  String _selectedFilter = 'All';
  final TextEditingController _searchController = TextEditingController();
  String _searchQuery = '';

  // Mock stock data
  final List<Map<String, dynamic>> _stockItems = [
    {
      'id': '1',
      'name': 'Wireless Headphones',
      'sku': 'WH-001',
      'currentStock': 5,
      'minStock': 10,
      'maxStock': 50,
      'price': 99.99,
      'lastUpdated': '2024-01-20',
    },
    {
      'id': '2',
      'name': 'Cotton T-Shirt',
      'sku': 'CT-002',
      'currentStock': 0,
      'minStock': 5,
      'maxStock': 100,
      'price': 19.99,
      'lastUpdated': '2024-01-19',
    },
    {
      'id': '3',
      'name': 'Smartphone Case',
      'sku': 'SC-003',
      'currentStock': 25,
      'minStock': 10,
      'maxStock': 75,
      'price': 14.99,
      'lastUpdated': '2024-01-20',
    },
    {
      'id': '4',
      'name': 'Running Shoes',
      'sku': 'RS-004',
      'currentStock': 8,
      'minStock': 15,
      'maxStock': 60,
      'price': 79.99,
      'lastUpdated': '2024-01-18',
    },
  ];

  List<Map<String, dynamic>> get _filteredItems {
    return _stockItems.where((item) {
      final matchesSearch = item['name'].toLowerCase().contains(_searchQuery.toLowerCase()) ||
                           item['sku'].toLowerCase().contains(_searchQuery.toLowerCase());
      
      bool matchesFilter = true;
      switch (_selectedFilter) {
        case 'Low Stock':
          matchesFilter = item['currentStock'] <= item['minStock'] && item['currentStock'] > 0;
          break;
        case 'Out of Stock':
          matchesFilter = item['currentStock'] == 0;
          break;
        case 'Overstocked':
          matchesFilter = item['currentStock'] > item['maxStock'];
          break;
        case 'Normal':
          matchesFilter = item['currentStock'] > item['minStock'] && item['currentStock'] <= item['maxStock'];
          break;
      }
      
      return matchesSearch && matchesFilter;
    }).toList();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF2F2F7),
      appBar: PlatformAppBar(
        title: 'Stock Management',
        backgroundColor: Colors.white,
        foregroundColor: AppConstants.textColor,
      ),
      body: Column(
        children: [
          // Search and Filter Section
          Container(
            padding: const EdgeInsets.all(16),
            margin: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.04),
                  blurRadius: 8,
                  offset: const Offset(0, 2),
                ),
              ],
            ),
            child: Column(
              children: [
                // Search Bar
                TextField(
                  controller: _searchController,
                  onChanged: (value) {
                    setState(() {
                      _searchQuery = value;
                    });
                  },
                  decoration: InputDecoration(
                    hintText: 'Search products or SKU...',
                    hintStyle: AppTextStyles.bodyText.copyWith(
                      color: Colors.grey[500],
                    ),
                    prefixIcon: Icon(
                      Icons.search,
                      color: Colors.grey[500],
                    ),
                    filled: true,
                    fillColor: const Color(0xFFF8F9FA),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: BorderSide.none,
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: BorderSide(
                        color: Colors.grey[200]!,
                        width: 1,
                      ),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: BorderSide(
                        color: AppConstants.primaryColor,
                        width: 2,
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 16),
                // Filter Pills
                SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    children: [
                      'All',
                      'Low Stock',
                      'Out of Stock',
                      'Normal',
                      'Overstocked',
                    ].map((filter) => _buildFilterPill(filter)).toList(),
                  ),
                ),
              ],
            ),
          ),
          // Stock Items List
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              itemCount: _filteredItems.length,
              itemBuilder: (context, index) {
                final item = _filteredItems[index];
                return _buildStockCard(item);
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFilterPill(String filter) {
    final isSelected = _selectedFilter == filter;
    return Container(
      margin: const EdgeInsets.only(right: 8),
      child: GestureDetector(
        onTap: () {
          setState(() {
            _selectedFilter = filter;
          });
        },
        child: Container(
          padding: const EdgeInsets.symmetric(
            horizontal: 16,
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
              fontWeight: isSelected
                  ? FontWeight.w600
                  : FontWeight.w500,
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildStockCard(Map<String, dynamic> item) {
    final stockStatus = _getStockStatus(item);
    
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.04),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Padding(
        padding: const EdgeInsets.all(20),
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
                        item['name'],
                        style: AppTextStyles.bodyText.copyWith(
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        'SKU: ${item['sku']}',
                        style: AppTextStyles.labelText.copyWith(
                          color: Colors.grey[600],
                        ),
                      ),
                    ],
                  ),
                ),
                _buildStockBadge(stockStatus),
              ],
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                Expanded(
                  child: _buildStockInfo(
                    'Current',
                    '${item['currentStock']}',
                    stockStatus['color'],
                  ),
                ),
                Expanded(
                  child: _buildStockInfo(
                    'Min Stock',
                    '${item['minStock']}',
                    Colors.grey[600]!,
                  ),
                ),
                Expanded(
                  child: _buildStockInfo(
                    'Price',
                    '\$${item['price'].toStringAsFixed(2)}',
                    AppConstants.primaryColor,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                Expanded(
                  child: Text(
                    'Last updated: ${item['lastUpdated']}',
                    style: AppTextStyles.labelText.copyWith(
                      color: Colors.grey[500],
                    ),
                  ),
                ),
                ElevatedButton(
                  onPressed: () => _showUpdateStockDialog(item),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppConstants.primaryColor,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(20),
                    ),
                    padding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 8,
                    ),
                  ),
                  child: Text(
                    'Update',
                    style: AppTextStyles.labelText.copyWith(
                      color: Colors.white,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildStockBadge(Map<String, dynamic> stockStatus) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: 12,
        vertical: 6,
      ),
      decoration: BoxDecoration(
        color: stockStatus['color'].withOpacity(0.1),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: stockStatus['color'],
          width: 1,
        ),
      ),
      child: Text(
        stockStatus['text'],
        style: AppTextStyles.labelText.copyWith(
          color: stockStatus['color'],
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }

  Widget _buildStockInfo(String label, String value, Color color) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: AppTextStyles.labelText.copyWith(
            color: Colors.grey[600],
          ),
        ),
        const SizedBox(height: 4),
        Text(
          value,
          style: AppTextStyles.bodyText.copyWith(
            color: color,
            fontWeight: FontWeight.w600,
          ),
        ),
      ],
    );
  }

  Map<String, dynamic> _getStockStatus(Map<String, dynamic> item) {
    final currentStock = item['currentStock'];
    final minStock = item['minStock'];
    final maxStock = item['maxStock'];

    if (currentStock == 0) {
      return {
        'text': 'Out of Stock',
        'color': Colors.red,
      };
    } else if (currentStock <= minStock) {
      return {
        'text': 'Low Stock',
        'color': Colors.orange,
      };
    } else if (currentStock > maxStock) {
      return {
        'text': 'Overstocked',
        'color': Colors.purple,
      };
    } else {
      return {
        'text': 'Normal',
        'color': Colors.green,
      };
    }
  }

  void _showUpdateStockDialog(Map<String, dynamic> item) {
    final stockController = TextEditingController(
      text: item['currentStock'].toString(),
    );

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
              item['name'],
              style: AppTextStyles.bodyText.copyWith(
                fontWeight: FontWeight.w500,
              ),
            ),
            const SizedBox(height: 16),
            TextField(
              controller: stockController,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(
                labelText: 'Stock Quantity',
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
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
              style: TextStyle(color: Colors.grey[600]),
            ),
          ),
          ElevatedButton(
            onPressed: () {
              final newStock = int.tryParse(stockController.text);
              if (newStock != null) {
                setState(() {
                  final index = _stockItems.indexWhere((i) => i['id'] == item['id']);
                  if (index != -1) {
                    _stockItems[index]['currentStock'] = newStock;
                    _stockItems[index]['lastUpdated'] = DateTime.now().toString().split(' ')[0];
                  }
                });
                Navigator.pop(context);
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text('Stock updated for ${item['name']}'),
                    backgroundColor: AppConstants.successColor,
                    behavior: SnackBarBehavior.floating,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                );
              }
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: AppConstants.primaryColor,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
            child: const Text(
              'Update',
              style: TextStyle(color: Colors.white),
            ),
          ),
        ],
      ),
    );
  }
}
