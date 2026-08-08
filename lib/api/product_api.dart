import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/product.dart';

class ProductApi {
  final _collection = FirebaseFirestore.instance.collection('products');

  Future<List<Product>> fetchProductsByStore(String storeId) async {
    final snap = await _collection.where('storeId', isEqualTo: storeId).get();
    return snap.docs.map((d) => Product.fromMap(d.id, d.data())).toList();
  }

  Future<List<Product>> fetchProductsByName(String name) async {
    final snap = await _collection.where('name', isEqualTo: name).get();
    return snap.docs.map((d) => Product.fromMap(d.id, d.data())).toList();
  }

  Future<Product> createProduct(Product product) async {
    final docRef = await _collection.add(product.toMap());
    return Product.fromMap(docRef.id, product.toMap());
  }

  Future<void> updateProduct(Product product) async {
    await _collection.doc(product.id).update(product.toMap());
  }

  Future<void> deleteProduct(String productId) async {
    await _collection.doc(productId).delete();
  }
}