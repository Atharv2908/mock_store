import 'package:flutter/foundation.dart';
import '../services/product_service.dart';
import '../models/product.dart';
import '../utils/view_state.dart';

class ProductListController extends ChangeNotifier {
  final ProductService _productService = ProductService();

  ViewStatus status = ViewStatus.loading;
  List<Product> allProducts = [];
  List<Product> filteredProducts = [];
  String errorMessage = '';
  String searchQuery = '';

  Future<void> loadProducts(String storeId) async {
    status = ViewStatus.loading;
    notifyListeners();
    try {
      allProducts = await _productService.getProductsByStore(storeId);
      filteredProducts = allProducts;
      status = allProducts.isEmpty ? ViewStatus.empty : ViewStatus.loaded;
    } catch (e) {
      errorMessage = e.toString();
      status = ViewStatus.error;
    }
    notifyListeners();
  }

  void search(String query) {
    searchQuery = query;
    filteredProducts = _productService.searchProducts(allProducts, query);
    notifyListeners();
  }
}