import 'package:flutter/foundation.dart';
import '../models/product_model.dart';

/// Central cart state — decoupled from UI for future API sync.
class CartService extends ChangeNotifier {
  final Map<String, ProductModel> _items = {};

  Map<String, ProductModel> get items => Map.unmodifiable(_items);

  int get totalCount =>
      _items.values.fold(0, (sum, p) => sum + p.quantity);

  double get totalAmount => _items.values.fold(
        0,
        (sum, p) => sum + p.discountedPrice * p.quantity,
      );

  bool isInCart(String productId) => _items.containsKey(productId);

  int quantityOf(String productId) => _items[productId]?.quantity ?? 0;

  void addItem(ProductModel product) {
    if (_items.containsKey(product.id)) {
      _items[product.id]!.quantity++;
    } else {
      _items[product.id] = product.copyWith(quantity: 1);
    }
    notifyListeners();
  }

  void removeItem(String productId) {
    final item = _items[productId];
    if (item == null) return;
    if (item.quantity > 1) {
      item.quantity--;
    } else {
      _items.remove(productId);
    }
    notifyListeners();
  }

  void clearCart() {
    _items.clear();
    notifyListeners();
  }

  int countForStore(String storeType) => _items.values
      .where((p) => p.storeType == storeType)
      .fold(0, (sum, p) => sum + p.quantity);
}
