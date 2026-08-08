import 'product.dart';

class CartItem {
  final Product product;
  final String storeId;
  int quantity;

  CartItem({
    required this.product,
    required this.storeId,
    this.quantity = 1,
  });

  double get subtotal => product.price * quantity;
}