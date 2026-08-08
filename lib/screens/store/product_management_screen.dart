import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../controllers/store_management_controller.dart';
import '../../models/product.dart';
import '../../widgets/state_handler.dart';

class ProductManagementScreen extends StatelessWidget {
  const ProductManagementScreen({super.key});

  void _showProductForm(BuildContext context, {Product? existing}) {
    final nameCtrl = TextEditingController(text: existing?.name ?? '');
    final descCtrl = TextEditingController(text: existing?.description ?? '');
    final priceCtrl = TextEditingController(text: existing?.price.toString() ?? '');
    final imageCtrl = TextEditingController(text: existing?.imageUrl ?? '');
    final stockCtrl = TextEditingController(text: existing?.stockQty.toString() ?? '');
    final controller = context.read<StoreManagementController>();

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      builder: (ctx) => Padding(
        padding: EdgeInsets.only(
          left: 16, right: 16, top: 16,
          bottom: MediaQuery.of(ctx).viewInsets.bottom + 16,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(controller: nameCtrl, decoration: const InputDecoration(labelText: 'Name')),
            TextField(controller: descCtrl, decoration: const InputDecoration(labelText: 'Description')),
            TextField(controller: priceCtrl, decoration: const InputDecoration(labelText: 'Price'), keyboardType: TextInputType.number),
            TextField(controller: imageCtrl, decoration: const InputDecoration(labelText: 'Image URL')),
            TextField(controller: stockCtrl, decoration: const InputDecoration(labelText: 'Stock quantity'), keyboardType: TextInputType.number),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: () async {
                final price = double.tryParse(priceCtrl.text) ?? 0.0;
                final stock = int.tryParse(stockCtrl.text) ?? 0;
                if (existing == null) {
                  await controller.addProduct(nameCtrl.text, descCtrl.text, price, imageCtrl.text, stock);
                } else {
                  await controller.updateProduct(existing.copyWith(
                    name: nameCtrl.text, description: descCtrl.text, price: price, imageUrl: imageCtrl.text, stockQty: stock,
                  ));
                }
                if (ctx.mounted) Navigator.pop(ctx);
              },
              child: Text(existing == null ? 'Add Product' : 'Save Changes'),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final controller = context.watch<StoreManagementController>();
    return Scaffold(
      appBar: AppBar(title: const Text('Product Management')),
      floatingActionButton: FloatingActionButton(
        onPressed: () => _showProductForm(context),
        child: const Icon(Icons.add),
      ),
      body: StateHandler(
        status: controller.status,
        errorMessage: controller.errorMessage,
        emptyMessage: 'No products yet. Tap + to add one.',
        onRetry: () => controller.loadMyProducts(),
        child: ListView.builder(
          itemCount: controller.myProducts.length,
          itemBuilder: (ctx, i) {
            final p = controller.myProducts[i];
            return ListTile(
              title: Text(p.name),
              subtitle: Text('₹${p.price} • Stock: ${p.stockQty}'),
              trailing: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  IconButton(icon: const Icon(Icons.edit), onPressed: () => _showProductForm(context, existing: p)),
                  IconButton(icon: const Icon(Icons.delete), onPressed: () => controller.deleteProduct(p.id)),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}