import '../api/product_api.dart';
import '../models/product.dart';

class ProductService {
  final ProductApi _productApi = ProductApi();

  Future<List<Product>> getProductsByStore(String storeId) =>
      _productApi.fetchProductsByStore(storeId);

  List<Product> searchProducts(List<Product> products, String query) {
    if (query.trim().isEmpty) return products;
    final q = query.toLowerCase();
    return products.where((p) => p.name.toLowerCase().contains(q)).toList();
  }

  Future<Product> createProduct(Product product) => _productApi.createProduct(product);
  Future<void> updateProduct(Product product) => _productApi.updateProduct(product);
  Future<void> deleteProduct(String id) => _productApi.deleteProduct(id);
}