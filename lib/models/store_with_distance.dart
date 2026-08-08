import 'store.dart';

class StoreWithDistance {
  final Store store;
  final double distanceKm;
  StoreWithDistance({required this.store, required this.distanceKm});
  String get distanceLabel => '${distanceKm.toStringAsFixed(1)} km away';
}