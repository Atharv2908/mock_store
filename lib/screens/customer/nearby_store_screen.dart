import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../controllers/nearby_stores_controller.dart';
import '../../widgets/state_handler.dart';
import 'product_listing_screen.dart';

class NearbyStoresScreen extends StatefulWidget {
  const NearbyStoresScreen({super.key});
  @override
  State<NearbyStoresScreen> createState() => _NearbyStoresScreenState();
}

class _NearbyStoresScreenState extends State<NearbyStoresScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<NearbyStoresController>().loadNearbyStores();
    });
  }

  @override
  Widget build(BuildContext context) {
    final controller = context.watch<NearbyStoresController>();
    return Scaffold(
      appBar: AppBar(title: const Text('Nearby Stores')),
      body: StateHandler(
        status: controller.status,
        errorMessage: controller.errorMessage,
        emptyMessage: 'No stores found nearby.',
        onRetry: () => controller.loadNearbyStores(),
        child: ListView.builder(
          itemCount: controller.stores.length,
          itemBuilder: (ctx, i) {
            final s = controller.stores[i];
            return ListTile(
              leading: const Icon(Icons.store),
              title: Text(s.store.name),
              subtitle: Text(s.distanceLabel),
              onTap: () => Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => ProductListingScreen(
                    storeId: s.store.id,
                    storeName: s.store.name,
                    userLat: controller.userLat!,
                    userLng: controller.userLng!,
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}