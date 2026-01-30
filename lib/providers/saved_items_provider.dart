import 'package:flutter/foundation.dart';
import 'package:vag2_app/models/product.dart';

class SavedItemsProvider extends ChangeNotifier {
  final Set<String> _savedItemIds = {};
  final Map<String, Product> _savedProducts = {};

  Set<String> get savedItemIds => Set.unmodifiable(_savedItemIds);
  Map<String, Product> get savedProducts => Map.unmodifiable(_savedProducts);
  List<Product> get savedItemsList => _savedProducts.values.toList();

  int get savedItemsCount => _savedItemIds.length;

  bool isSaved(String productId) {
    return _savedItemIds.contains(productId);
  }

  void toggleSavedItem(Product product) {
    if (_savedItemIds.contains(product.id)) {
      _savedItemIds.remove(product.id);
      _savedProducts.remove(product.id);
    } else {
      _savedItemIds.add(product.id);
      _savedProducts[product.id] = product;
    }
    notifyListeners();
  }

  void addToSaved(Product product) {
    if (!_savedItemIds.contains(product.id)) {
      _savedItemIds.add(product.id);
      _savedProducts[product.id] = product;
      notifyListeners();
    }
  }

  void removeFromSaved(String productId) {
    if (_savedItemIds.contains(productId)) {
      _savedItemIds.remove(productId);
      _savedProducts.remove(productId);
      notifyListeners();
    }
  }

  void clearSavedItems() {
    _savedItemIds.clear();
    _savedProducts.clear();
    notifyListeners();
  }

  Product? getSavedProduct(String productId) {
    return _savedProducts[productId];
  }
}