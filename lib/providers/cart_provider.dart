// lib/providers/cart_provider.dart
import 'package:flutter/foundation.dart';
import 'package:vag2_app/models/product.dart';
import 'package:vag2_app/models/order.dart'; // Add this import

class CartProvider extends ChangeNotifier {
  final Map<String, int> _cartItems = {};
  final Map<String, Product> _products = {};

  Map<String, int> get cartItems => Map.unmodifiable(_cartItems);
  Map<String, Product> get products => Map.unmodifiable(_products);

  // Remove this comment and any checkout-related code:
  // Add this getter for checkout compatibility
  Map<String, int> get items => Map.unmodifiable(_cartItems);

  // Add this getter for order processing
  double get subtotal => totalPrice;

  // Add this method to convert cart items to OrderItem objects
  List<OrderItem> get orderItems {
    return _cartItems.entries.map((entry) {
      final productId = entry.key;
      final quantity = entry.value;
      final product = _products[productId];
      
      if (product == null) {
        throw Exception('Product not found: $productId');
      }
      
      return OrderItem(
        productId: productId,
        productName: product.name,
        price: product.price,
        quantity: quantity,
      );
    }).toList();
  }

  int get itemCount => _cartItems.values.fold(0, (sum, quantity) => sum + quantity);

  double get totalPrice {
    double total = 0.0;
    _cartItems.forEach((productId, quantity) {
      final product = _products[productId];
      if (product != null) {
        total += product.price * quantity;
      }
    });
    return total;
  }

  void addToCart(Product product, {int quantity = 1}) {
    try {
      if (_cartItems.containsKey(product.id)) {
        _cartItems[product.id] = _cartItems[product.id]! + quantity;
      } else {
        _cartItems[product.id] = quantity;
        _products[product.id] = product;
      }
      notifyListeners();
    } catch (e) {
      debugPrint('Error adding to cart: $e');
      rethrow;
    }
  }

  void removeFromCart(String productId) {
    if (_cartItems.containsKey(productId)) {
      _cartItems.remove(productId);
      _products.remove(productId);
      notifyListeners();
    }
  }

  void updateQuantity(String productId, int quantity) {
    if (quantity <= 0) {
      removeFromCart(productId);
      return;
    }
    
    if (!_cartItems.containsKey(productId)) {
      debugPrint('Product not found in cart: $productId');
      return;
    }
    
    _cartItems[productId] = quantity;
    notifyListeners();
  }

  void clearCart() {
    _cartItems.clear();
    _products.clear();
    notifyListeners();
  }

  Product? getProduct(String productId) {
    return _products[productId];
  }

  int getQuantity(String productId) {
    return _cartItems[productId] ?? 0;
  }

  bool isInCart(String productId) {
    return _cartItems.containsKey(productId);
  }
}


