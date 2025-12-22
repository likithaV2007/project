import 'package:cloud_firestore/cloud_firestore.dart';

class Trip {
  final String id;
  final String vanId;
  final String type;
  final DateTime startTime;
  final DateTime? endTime;
  final String status;
  final List<TripStop> stops;

  Trip({
    required this.id,
    required this.vanId,
    required this.type,
    required this.startTime,
    this.endTime,
    required this.status,
    required this.stops,
  });

  factory Trip.fromMap(Map<String, dynamic> map, String id) {
    return Trip(
      id: id,
      vanId: map['vanId'] ?? '',
      type: map['type'] ?? 'pickup',
      startTime: (map['startTime'] as Timestamp).toDate(),
      endTime: map['endTime'] != null ? (map['endTime'] as Timestamp).toDate() : null,
      status: map['status'] ?? 'pending',
      stops: (map['stops'] as List<dynamic>?)?.map((s) => TripStop.fromMap(s)).toList() ?? [],
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'vanId': vanId,
      'type': type,
      'startTime': Timestamp.fromDate(startTime),
      'endTime': endTime != null ? Timestamp.fromDate(endTime!) : null,
      'status': status,
      'stops': stops.map((s) => s.toMap()).toList(),
    };
  }
}

class TripStop {
  final String childId;
  final String childName;
  final Map<String, double> location;
  final DateTime? actualTime;
  final String status;

  TripStop({
    required this.childId,
    required this.childName,
    required this.location,
    this.actualTime,
    required this.status,
  });

  factory TripStop.fromMap(Map<String, dynamic> map) {
    return TripStop(
      childId: map['childId'] ?? '',
      childName: map['childName'] ?? '',
      location: Map<String, double>.from(map['location'] ?? {'lat': 0.0, 'lng': 0.0}),
      actualTime: map['actualTime'] != null ? (map['actualTime'] as Timestamp).toDate() : null,
      status: map['status'] ?? 'pending',
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'childId': childId,
      'childName': childName,
      'location': location,
      'actualTime': actualTime != null ? Timestamp.fromDate(actualTime!) : null,
      'status': status,
    };
  }
}
