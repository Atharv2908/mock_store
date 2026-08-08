import 'package:flutter/foundation.dart';
import '../services/store_service.dart';
import '../services/product_service.dart';
import '../services/location_service.dart';
import '../models/store.dart';
import '../models/product.dart';
import '../utils/view_state.dart';

class StoreManagementController extends ChangeNotifier {
  final StoreService _storeService = StoreService();
  final ProductService _productService = ProductService();
  final LocationService _locationService = LocationService();

  Store? myStore;
  List<Product> myProducts = [];
  ViewStatus status = ViewStatus.loading;
  String errorMessage = '';

  Future<void> createStore(String name, String? category) async {
    try {
      final position = await _locationService.getCurrentPosition();
      final store = Store(
        id: '',
        name: name,
        latitude: position.latitude,
        longitude: position.longitude,
        category: category,
        createdAt: DateTime.now(),
      );
      myStore = await _storeService.createStore(store);
      status = ViewStatus.loaded;
    } catch (e) {
      errorMessage = e.toString();
      status = ViewStatus.error;
    }
    notifyListeners();
  }

  Future<void> loadMyProducts() async {
    if (myStore == null) return;
    status = ViewStatus.loading;
    notifyListeners();
    try {
      myProducts = await _productService.getProductsByStore(myStore!.id);
      status = myProducts.isEmpty ? ViewStatus.empty : ViewStatus.loaded;
    } catch (e) {
      errorMessage = e.toString();
      status = ViewStatus.error;
    }
    notifyListeners();
  }

  Future<void> addProduct(String name, String desc, double price, String imageUrl, int stock) async {
    if (myStore == null) return;
    final product = Product(
      id: '',
      storeId: myStore!.id,
      name: name,
      description: desc,
      price: price,
      imageUrl: imageUrl,
      stockQty: stock,
      updatedAt: DateTime.now(),
    );
    await _productService.createProduct(product);
    await loadMyProducts();
  }

  Future<void> updateProduct(Product product) async {
    await _productService.updateProduct(product);
    await loadMyProducts();
  }

  Future<void> deleteProduct(String id) async {
    await _productService.deleteProduct(id);
    await loadMyProducts();
  }
}