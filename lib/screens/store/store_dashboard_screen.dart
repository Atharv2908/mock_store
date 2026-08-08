import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../controllers/store_management_controller.dart';
import 'product_management_screen.dart';

class StoreDashboardScreen extends StatefulWidget {
  const StoreDashboardScreen({super.key});
  @override
  State<StoreDashboardScreen> createState() => _StoreDashboardScreenState();
}

class _StoreDashboardScreenState extends State<StoreDashboardScreen> {
  final _nameController = TextEditingController();
  final _categoryController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final controller = context.watch<StoreManagementController>();

    return Scaffold(
      appBar: AppBar(title: const Text('Store Dashboard')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: controller.myStore == null
            ? Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text('Create your store', style: TextStyle(fontSize: 18)),
            const SizedBox(height: 16),
            TextField(controller: _nameController, decoration: const InputDecoration(labelText: 'Store name')),
            const SizedBox(height: 8),
            TextField(controller: _categoryController, decoration: const InputDecoration(labelText: 'Category (optional)')),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: () async {
                if (_nameController.text.trim().isEmpty) return;
                await context.read<StoreManagementController>().createStore(
                  _nameController.text.trim(),
                  _categoryController.text.trim().isEmpty ? null : _categoryController.text.trim(),
                );
              },
              child: const Text('Create Store (uses current GPS location)'),
            ),
          ],
        )
            : Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(controller.myStore!.name, style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
            Text(controller.myStore!.category ?? 'No category'),
            const SizedBox(height: 24),
            ElevatedButton.icon(
              icon: const Icon(Icons.inventory_2_outlined),
              label: const Text('Manage Products'),
              onPressed: () {
                context.read<StoreManagementController>().loadMyProducts();
                Navigator.push(context, MaterialPageRoute(builder: (_) => const ProductManagementScreen()));
              },
            ),
          ],
        ),
      ),
    );
  }
}