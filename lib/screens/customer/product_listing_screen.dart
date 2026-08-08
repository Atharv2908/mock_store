import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:cached_network_image/cached_network_image.dart';
import '../../controllers/product_list_controller.dart';
import '../../widgets/state_handler.dart';
import 'product_details_screen.dart';
import 'cart_screen.dart';

class ProductListingScreen extends StatefulWidget {
  final String storeId;
  final String storeName;
  final double userLat;
  final double userLng;

  const ProductListingScreen({
    super.key,
    required this.storeId,
    required this.storeName,
    required this.userLat,
    required this.userLng,
  });

  @override
  State<ProductListingScreen> createState() => _ProductListingScreenState();
}

class _ProductListingScreenState extends State<ProductListingScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<ProductListController>().loadProducts(widget.storeId);
    });
  }

  @override
  Widget build(BuildContext context) {
    final controller = context.watch<ProductListController>();
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.storeName),
        actions: [
          IconButton(
            icon: const Icon(Icons.shopping_cart_outlined),
            onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const CartScreen())),
          ),
        ],
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(12),
            child: TextField(
              decoration: const InputDecoration(
                hintText: 'Search products...',
                prefixIcon: Icon(Icons.search),
                border: OutlineInputBorder(),
              ),
              onChanged: (q) => controller.search(q),
            ),
          ),
          Expanded(
            child: StateHandler(
              status: controller.status,
              errorMessage: controller.errorMessage,
              emptyMessage: 'No products found.',
              onRetry: () => controller.loadProducts(widget.storeId),
              child: ListView.builder(
                itemCount: controller.filteredProducts.length,
                itemBuilder: (ctx, i) {
                  final p = controller.filteredProducts[i];
                  return ListTile(
                    leading: SizedBox(
                      width: 50, height: 50,
                      child: CachedNetworkImage(
                        imageUrl: p.imageUrl,
                        fit: BoxFit.cover,
                        placeholder: (c, u) => const CircularProgressIndicator(strokeWidth: 2),
                        errorWidget: (c, u, e) => const Icon(Icons.image_not_supported),
                      ),
                    ),
                    title: Text(p.name),
                    subtitle: Text(p.inStock ? '₹${p.price}' : 'Out of stock'),
                    onTap: () => Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => ProductDetailScreen(
                          product: p,
                          userLat: widget.userLat,
                          userLng: widget.userLng,
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
          ),
        ],
      ),
    );
  }
}