import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../controllers/cart_controller.dart';
import 'order_summary_screen.dart';

class CartScreen extends StatelessWidget {
  const CartScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = context.watch<CartController>();
    return Scaffold(
      appBar: AppBar(title: const Text('Cart')),
      body: controller.items.isEmpty
          ? const Center(child: Text('Your cart is empty.'))
          : ListView.builder(
        itemCount: controller.items.length,
        itemBuilder: (ctx, i) {
          final item = controller.items[i];
          return ListTile(
            title: Text(item.product.name),
            subtitle: Text('₹${item.product.price} x ${item.quantity}'),
            trailing: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                IconButton(icon: const Icon(Icons.remove_circle_outline), onPressed: () => controller.updateQuantity(item.product.id, item.quantity - 1)),
                Text('${item.quantity}'),
                IconButton(icon: const Icon(Icons.add_circle_outline), onPressed: () => controller.updateQuantity(item.product.id, item.quantity + 1)),
              ],
            ),
          );
        },
      ),
      bottomNavigationBar: controller.items.isEmpty
          ? null
          : Padding(
        padding: const EdgeInsets.all(16),
        child: ElevatedButton(
          style: ElevatedButton.styleFrom(minimumSize: const Size(double.infinity, 50)),
          onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const OrderSummaryScreen())),
          child: Text('View Order Summary (₹${controller.total.toStringAsFixed(2)})'),
        ),
      ),
    );
  }
}