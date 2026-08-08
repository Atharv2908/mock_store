import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/store.dart';

class StoreApi {
  final _collection = FirebaseFirestore.instance.collection('stores');

  Future<List<Store>> fetchAllStores() async {
    final snap = await _collection.get();
    return snap.docs.map((d) => Store.fromMap(d.id, d.data())).toList();
  }

  Future<Store?> fetchStoreById(String storeId) async {
    final doc = await _collection.doc(storeId).get();
    if (!doc.exists) return null;
    return Store.fromMap(doc.id, doc.data()!);
  }

  Future<Store> createStore(Store store) async {
    final docRef = await _collection.add(store.toMap());
    return Store.fromMap(docRef.id, store.toMap());
  }

  Future<void> updateStore(Store store) async {
    await _collection.doc(store.id).update(store.toMap());
  }

  Future<void> deleteStore(String storeId) async {
    await _collection.doc(storeId).delete();
  }
}