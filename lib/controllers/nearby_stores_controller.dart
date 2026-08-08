import 'package:flutter/foundation.dart';
import '../services/location_service.dart';
import '../services/store_service.dart';
import '../models/store_with_distance.dart';
import '../utils/view_state.dart';

class NearbyStoresController extends ChangeNotifier {
  final LocationService _locationService = LocationService();
  final StoreService _storeService = StoreService();

  ViewStatus status = ViewStatus.loading;
  List<StoreWithDistance> stores = [];
  String? errorMessage;
  double? userLat;
  double? userLng;

  Future<void> loadNearbyStores() async {
    status = ViewStatus.loading;
    notifyListeners();
    try {
      final position = await _locationService.getCurrentPosition();
      userLat = position.latitude;
      userLng = position.longitude;
      final result = await _storeService.getNearbyStores(userLat!, userLng!);
      stores = result;
      status = stores.isEmpty ? ViewStatus.empty : ViewStatus.loaded;
    } catch (e) {
      errorMessage = e.toString();
      status = ViewStatus.error;
    }
    notifyListeners();
  }
}