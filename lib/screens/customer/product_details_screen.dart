import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:cached_network_image/cached_network_image.dart';
import '../../models/product.dart';
import '../../models/store_with_distance.dart';
import '../../controllers/cart_controller.dart';
import '../../services/store_service.dart';

class ProductDetailScreen extends StatefulWidget {
  final Product product;
  final double userLat;
  final double userLng;

  const ProductDetailScreen({super.key, required this.product, required this.userLat, required this.userLng});

  @override
  State<ProductDetailScreen> createState() => _ProductDetailScreenState();
}

class _ProductDetailScreenState extends State<ProductDetailScreen> {
  final _storeService = StoreService();
  StoreWithDistance? _alternative;
  bool _checkedAlternative = false;

  @override
  void initState() {
    super.initState();
    if (!widget.product.inStock) _checkAlternative();
  }

  Future<void> _checkAlternative() async {
    final alt = await _storeService.findAlternativeStore(
      productName: widget.product.name,
      currentStoreId: widget.product.storeId,
      userLat: widget.userLat,
      userLng: widget.userLng,
    );
    setState(() {
      _alternative = alt;
      _checkedAlternative = true;
    });
  }

  @override
  Widget build(BuildContext context) {
    final p = widget.product;
    return Scaffold(
      appBar: AppBar(title: Text(p.name)),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            AspectRatio(
              aspectRatio: 1.4,
              child: CachedNetworkImage(
                imageUrl: p.imageUrl,
                fit: BoxFit.cover,
                placeholder: (c, u) => const Center(child: CircularProgressIndicator()),
                errorWidget: (c, u, e) => const Icon(Icons.image_not_supported, size: 48),
              ),
            ),
            const SizedBox(height: 16),
            Text(p.name, style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            Text('₹${p.price}', style: const TextStyle(fontSize: 18, color: Colors.teal)),
            const SizedBox(height: 8),
            Text(p.description),
            const SizedBox(height: 12),
            if (!p.inStock) ...[
              const Text('Out of stock at this store', style: TextStyle(color: Colors.red, fontWeight: FontWeight.bold)),
              const SizedBox(height: 8),
              if (!_checkedAlternative)
                const Text('Checking nearby stores...')
              else if (_alternative != null)
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(color: Colors.amber[50], borderRadius: BorderRadius.circular(8)),
                  child: Text('Available at ${_alternative!.store.name}, ${_alternative!.distanceLabel}'),
                )
              else
                const Text('Not available at any nearby store right now.'),
            ] else
              ElevatedButton(
                onPressed: () {
                  context.read<CartController>().addProduct(p);
                  ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Added to cart')));
                },
                child: const Text('Add to Cart'),
              ),
          ],
        ),
      ),
    );
  }
}