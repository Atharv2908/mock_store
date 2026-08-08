import 'package:flutter/foundation.dart';
import '../models/cart_item.dart';
import '../models/product.dart';
import '../services/cart_service.dart';

class CartController extends ChangeNotifier {
  final CartService _cartService = CartService();
  List<CartItem> items = [];

  void addProduct(Product product) {
    items = _cartService.addOrUpdate(items, product);
    notifyListeners();
  }

  void updateQuantity(String productId, int qty) {
    final index = items.indexWhere((c) => c.product.id == productId);
    if (index >= 0) {
      if (qty <= 0) {
        items.removeAt(index);
      } else {
        items[index].quantity = qty;
      }
      notifyListeners();
    }
  }

  void removeProduct(String productId) {
    items.removeWhere((c) => c.product.id == productId);
    notifyListeners();
  }

  double get total => _cartService.calculateTotal(items);
}