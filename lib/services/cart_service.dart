import '../models/cart_item.dart';
import '../models/product.dart';

class CartService {
  List<CartItem> addOrUpdate(List<CartItem> cart, Product product, {int qty = 1}) {
    final updated = List<CartItem>.from(cart);
    if (updated.isNotEmpty && updated.first.storeId != product.storeId) {
      updated.clear(); // different store -> reset cart
    }
    final existingIndex = updated.indexWhere((c) => c.product.id == product.id);
    if (existingIndex >= 0) {
      updated[existingIndex].quantity += qty;
    } else {
      updated.add(CartItem(product: product, storeId: product.storeId, quantity: qty));
    }
    return updated;
  }

  double calculateTotal(List<CartItem> cart) =>
      cart.fold(0.0, (sum, item) => sum + item.subtotal);
}