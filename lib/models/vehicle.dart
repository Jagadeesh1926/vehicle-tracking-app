class Vehicle {
  final String id;
  final String name;
  final String numberPlate;
  double latitude;
  double longitude;
  double speedKmh;
  DateTime lastUpdated;

  Vehicle({
    required this.id,
    required this.name,
    required this.numberPlate,
    required this.latitude,
    required this.longitude,
    this.speedKmh = 0,
    DateTime? lastUpdated,
  }) : lastUpdated = lastUpdated ?? DateTime.now();

  bool get isMoving => speedKmh > 1;

  String get status => isMoving ? 'Moving' : 'Stopped';

  factory Vehicle.fromJson(Map<String, dynamic> json) {
    return Vehicle(
      id: json['id'] as String,
      name: json['name'] as String,
      numberPlate: json['numberPlate'] as String,
      latitude: (json['latitude'] as num).toDouble(),
      longitude: (json['longitude'] as num).toDouble(),
      speedKmh: (json['speedKmh'] as num?)?.toDouble() ?? 0,
      lastUpdated: DateTime.parse(json['lastUpdated'] as String),
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'name': name,
        'numberPlate': numberPlate,
        'latitude': latitude,
        'longitude': longitude,
        'speedKmh': speedKmh,
        'lastUpdated': lastUpdated.toIso8601String(),
      };
}
