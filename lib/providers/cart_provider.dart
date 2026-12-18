import 'package:flutter/material.dart';
import '../models/product_model.dart';

class CartProvider extends ChangeNotifier {
  final Map<int, int> _cart = {};

  int quantity(int productId) {
    return _cart[productId] ?? 0;
  }

  int get totalItems {
    return _cart.values.fold(0, (sum, quantity) => sum + quantity);
  }

  int totalPrice(List<Product> products) {
    return products.fold(
      0,
      (sum, product) => sum + product.price * quantity(product.id),
    );
  }

  void addProduct(Product product) {
    _cart[product.id] = quantity(product.id) + 1;
    notifyListeners();
  }

  void removeProduct(Product product) {
    final current = quantity(product.id);

    if (current == 0) return;

    if (current == 1) {
      _cart.remove(product.id);
    } else {
      _cart[product.id] = current - 1;
    }

    notifyListeners();
  }

  void clearCart() {
    _cart.clear();
    notifyListeners();
  }
}
