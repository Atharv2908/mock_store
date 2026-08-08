import '../api/store_api.dart';
import '../api/product_api.dart';
import '../models/store.dart';
import '../models/store_with_distance.dart';
import '../services/location_service.dart';
import '../utils/constants.dart';

class StoreService {
  final StoreApi _storeApi = StoreApi();
  final ProductApi _productApi = ProductApi();
  final LocationService _locationService = LocationService();

  Future<List<StoreWithDistance>> getNearbyStores(double userLat, double userLng) async {
    final allStores = await _storeApi.fetchAllStores();
    final withDistance = allStores.map((store) {
      final meters = _locationService.distanceInMeters(userLat, userLng, store.latitude, store.longitude);
      return StoreWithDistance(store: store, distanceKm: meters / 1000);
    }).toList();
    final withinRadius = withDistance.where((s) => s.distanceKm <= AppConstants.nearbyRadiusKm).toList();
    withinRadius.sort((a, b) => a.distanceKm.compareTo(b.distanceKm));
    return withinRadius;
  }

  Future<StoreWithDistance?> findAlternativeStore({
    required String productName,
    required String currentStoreId,
    required double userLat,
    required double userLng,
  }) async {
    final matches = await _productApi.fetchProductsByName(productName);
    final inStockElsewhere = matches.where((p) => p.storeId != currentStoreId && p.inStock).toList();
    if (inStockElsewhere.isEmpty) return null;

    final candidates = <StoreWithDistance>[];
    for (final product in inStockElsewhere) {
      final store = await _storeApi.fetchStoreById(product.storeId);
      if (store == null) continue;
      final meters = _locationService.distanceInMeters(userLat, userLng, store.latitude, store.longitude);
      candidates.add(StoreWithDistance(store: store, distanceKm: meters / 1000));
    }
    if (candidates.isEmpty) return null;
    candidates.sort((a, b) => a.distanceKm.compareTo(b.distanceKm));
    return candidates.first;
  }

  Future<Store> createStore(Store store) => _storeApi.createStore(store);
  Future<void> updateStore(Store store) => _storeApi.updateStore(store);
  Future<Store?> getStoreById(String id) => _storeApi.fetchStoreById(id);
}