import '../models/child.dart';
import '../models/trip.dart';
import '../models/bus_location.dart';

class MockDataService {
  static List<Child> getMockChildren(String parentId) {
    return [
      Child(
        id: 'child1',
        name: 'Emma Johnson',
        grade: '5',
        school: 'Lincoln Elementary',
        parentId: parentId,
        vanId: 'BUS-101',
        homeLocation: {'lat': 40.7128, 'lng': -74.0060},
        status: 'not_picked',
        photoUrl: null,
      ),
      Child(
        id: 'child2',
        name: 'Liam Smith',
        grade: '3',
        school: 'Lincoln Elementary',
        parentId: parentId,
        vanId: 'BUS-101',
        homeLocation: {'lat': 40.7580, 'lng': -73.9855},
        status: 'in_transit',
        photoUrl: null,
      ),
    ];
  }

  static BusLocation getMockBusLocation(String busId) {
    return BusLocation(
      busId: busId,
      latitude: 40.7489,
      longitude: -73.9680,
      speed: 35.5,
      timestamp: DateTime.now(),
    );
  }

  static BusETA getMockETA(String busId, String stopId) {
    return BusETA(
      minutes: 8,
      stopId: stopId,
      estimatedArrival: DateTime.now().add(const Duration(minutes: 8)),
    );
  }

  static List<Trip> getMockTrips(String childId) {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final yesterday = today.subtract(const Duration(days: 1));
    
    return [
      Trip(
        id: 'trip1',
        vanId: 'BUS-101',
        type: 'pickup',
        startTime: today.add(const Duration(hours: 7, minutes: 30)),
        endTime: today.add(const Duration(hours: 8, minutes: 45)),
        status: 'completed',
        stops: [],
      ),
      Trip(
        id: 'trip2',
        vanId: 'BUS-101',
        type: 'dropoff',
        startTime: yesterday.add(const Duration(hours: 14, minutes: 30)),
        endTime: yesterday.add(const Duration(hours: 15, minutes: 45)),
        status: 'completed',
        stops: [],
      ),
    ];
  }
}
