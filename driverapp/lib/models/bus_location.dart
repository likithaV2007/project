class BusLocation {
  final double latitude;
  final double longitude;
  final double speed;
  final DateTime timestamp;
  final String busId;

  BusLocation({
    required this.latitude,
    required this.longitude,
    required this.speed,
    required this.timestamp,
    required this.busId,
  });

  factory BusLocation.fromJson(Map<String, dynamic> json) {
    return BusLocation(
      latitude: (json['latitude'] ?? json['lat'] ?? 0.0).toDouble(),
      longitude: (json['longitude'] ?? json['lng'] ?? 0.0).toDouble(),
      speed: (json['speed'] ?? 0.0).toDouble(),
      timestamp: json['timestamp'] != null 
          ? DateTime.parse(json['timestamp']) 
          : DateTime.now(),
      busId: json['busId'] ?? '',
    );
  }

  Map<String, dynamic> toJson() => {
    'latitude': latitude,
    'longitude': longitude,
    'speed': speed,
    'timestamp': timestamp.toIso8601String(),
    'busId': busId,
  };
}

class BusETA {
  final int minutes;
  final String stopId;
  final DateTime estimatedArrival;

  BusETA({
    required this.minutes,
    required this.stopId,
    required this.estimatedArrival,
  });

  factory BusETA.fromJson(Map<String, dynamic> json) {
    return BusETA(
      minutes: json['minutes'] ?? 0,
      stopId: json['stopId'] ?? '',
      estimatedArrival: json['estimatedArrival'] != null
          ? DateTime.parse(json['estimatedArrival'])
          : DateTime.now().add(Duration(minutes: json['minutes'] ?? 0)),
    );
  }
}
