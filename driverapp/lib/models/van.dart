class Van {
  final String id;
  final String driverName;
  final String plateNumber;
  final String driverId;
  final Map<String, double> currentLocation;
  final String status;
  final int capacity;

  Van({
    required this.id,
    required this.driverName,
    required this.plateNumber,
    required this.driverId,
    required this.currentLocation,
    required this.status,
    required this.capacity,
  });

  factory Van.fromMap(Map<String, dynamic> map, String id) {
    return Van(
      id: id,
      driverName: map['driverName'] ?? '',
      plateNumber: map['plateNumber'] ?? '',
      driverId: map['driverId'] ?? '',
      currentLocation: Map<String, double>.from(map['currentLocation'] ?? {'lat': 0.0, 'lng': 0.0}),
      status: map['status'] ?? 'idle',
      capacity: map['capacity'] ?? 0,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'driverName': driverName,
      'plateNumber': plateNumber,
      'driverId': driverId,
      'currentLocation': currentLocation,
      'status': status,
      'capacity': capacity,
    };
  }
}
