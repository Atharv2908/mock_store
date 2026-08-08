class Store {
  final String id;
  final String name;
  final double latitude;
  final double longitude;
  final String? category;
  final DateTime createdAt;

  Store({
    required this.id,
    required this.name,
    required this.latitude,
    required this.longitude,
    this.category,
    required this.createdAt,
  });

  factory Store.fromMap(String id, Map<String, dynamic> map) {
    return Store(
      id: id,
      name: map['name'] as String? ?? '',
      latitude: (map['latitude'] as num?)?.toDouble() ?? 0.0,
      longitude: (map['longitude'] as num?)?.toDouble() ?? 0.0,
      category: map['category'] as String?,
      createdAt: map['createdAt'] != null
          ? DateTime.parse(map['createdAt'] as String)
          : DateTime.now(),
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'name': name,
      'latitude': latitude,
      'longitude': longitude,
      'category': category,
      'createdAt': createdAt.toIso8601String(),
    };
  }

  Store copyWith({
    String? name,
    double? latitude,
    double? longitude,
    String? category,
  }) {
    return Store(
      id: id,
      name: name ?? this.name,
      latitude: latitude ?? this.latitude,
      longitude: longitude ?? this.longitude,
      category: category ?? this.category,
      createdAt: createdAt,
    );
  }
}