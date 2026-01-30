import 'dart:math';
import 'package:flutter/material.dart'; // Add this import for Colors

class Product {
  final String id;
  final String name;
  final String image;
  final double price;
  final String unit;
  final String category;
  final String description;
  final bool isHotDeal;
  final double? originalPrice;
  final int currentStock;
  final int minStock;
  final int maxStock;
  final String sku;
  final DateTime lastUpdated;

  Product({
    required this.id,
    required this.name,
    required this.image,
    required this.price,
    required this.unit,
    required this.category,
    required this.description,
    this.isHotDeal = false,
    this.originalPrice,
    required this.currentStock,
    required this.minStock,
    required this.maxStock,
    required this.sku,
    required this.lastUpdated,
  });

  String get stockStatus {
    if (currentStock <= 0) return 'Out of Stock';
    if (currentStock <= minStock) return 'Low Stock';
    if (currentStock >= maxStock) return 'Overstocked';
    return 'In Stock';
  }

  Color get stockStatusColor {
    switch (stockStatus) {
      case 'Out of Stock':
        return Colors.red;
      case 'Low Stock':
        return Colors.orange;
      case 'Overstocked':
        return Colors.purple;
      default:
        return Colors.green;
    }
  }

  static List<Product> generateDummyProducts(int count, String categoryName) {
    // Create category-specific product data
    final Map<String, List<Map<String, String>>> categoryProducts = {
      'Fruits': [
        {'name': 'Fresh Apple', 'image': 'assets/apple.png'},
        {'name': 'Avocado', 'image': 'assets/avo.png'},
        {'name': 'Pineapple', 'image': 'assets/pineapple.png'},
      ],
      'Vegetables': [
        {'name': 'Fresh Carrots', 'image': 'assets/carrot.png'},
        {'name': 'Fresh Broccoli', 'image': 'assets/brocolli.png'},
        {'name': 'Fresh Tomatoes', 'image': 'assets/tomatoes.png'},
        {'name': 'Cucumber', 'image': 'assets/cucumber.png'},
        {'name': 'Green Bell Pepper', 'image': 'assets/green_pepper.png'},
        {'name': 'Red Onions', 'image': 'assets/redonions.png'},
      ],
      'Leafy Greens': [
        {'name': 'Organic Spinach', 'image': 'assets/spinach.png'},
        {'name': 'Fresh Broccoli', 'image': 'assets/brocolli.png'},
      ],
      'Root Vegetables': [
        {'name': 'Fresh Carrots', 'image': 'assets/carrot.png'},
        {'name': 'Red Onions', 'image': 'assets/redonions.png'},
      ],
      'Beverages': [
        {'name': 'Fresh Milk', 'image': 'assets/milk.png'},
      ],
      'Bakery': [
        {'name': 'Whole Wheat Bread', 'image': 'assets/bread.png'},
      ],
    };
    
    // Get products for the specific category, fallback to all products if category not found
    List<Map<String, String>> productData = categoryProducts[categoryName] ?? [
      {'name': 'Fresh Carrots', 'image': 'assets/carrot.png'},
      {'name': 'Fresh Broccoli', 'image': 'assets/brocolli.png'},
      {'name': 'Organic Spinach', 'image': 'assets/spinach.png'},
      {'name': 'Fresh Tomatoes', 'image': 'assets/tomatoes.png'},
      {'name': 'Cucumber', 'image': 'assets/cucumber.png'},
      {'name': 'Green Bell Pepper', 'image': 'assets/green_pepper.png'},
      {'name': 'Red Onions', 'image': 'assets/redonions.png'},
      {'name': 'Fresh Apple', 'image': 'assets/apple.png'},
      {'name': 'Avocado', 'image': 'assets/avo.png'},
      {'name': 'Pineapple', 'image': 'assets/pineapple.png'},
      {'name': 'Fresh Milk', 'image': 'assets/milk.png'},
      {'name': 'Whole Wheat Bread', 'image': 'assets/bread.png'},
    ];
    
    // Use category name as seed for consistent results across calls
    final Random random = Random(categoryName.hashCode);
    final List<Map<String, String>> shuffledProducts = List.from(productData)..shuffle(random);

    return List.generate(count, (index) {
      final isHotDeal = random.nextBool();
      final basePrice = (random.nextDouble() * 5) + 1;
      final originalPrice = isHotDeal ? basePrice + (random.nextDouble() * 2) : null;
      final currentStock = random.nextInt(100);
      
      // Use modulo to cycle through products if count > available products
      final productIndex = index % shuffledProducts.length;
      final selectedProduct = shuffledProducts[productIndex];
      
      return Product(
        id: '${categoryName.replaceAll(' ', '_').toLowerCase()}_$index',
        name: selectedProduct['name']!,
        image: selectedProduct['image']!,
        price: basePrice,
        unit: 'kg',
        category: categoryName,
        description: 'A fresh and delicious ${selectedProduct['name']!.toLowerCase()}.',
        isHotDeal: isHotDeal,
        originalPrice: originalPrice,
        currentStock: currentStock,
        minStock: 10,
        maxStock: 100,
        sku: 'SKU${categoryName.substring(0, 3).toUpperCase()}${index.toString().padLeft(3, '0')}',
        lastUpdated: DateTime.now().subtract(Duration(days: random.nextInt(30))),
      );
    });
  }
}