import 'dart:async';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../models/bus_location.dart';
import '../../../services/mock_data_service.dart';

final busLocationProvider = StreamProvider.family<BusLocation, String>((ref, busId) {
  return Stream.periodic(const Duration(seconds: 3), (_) {
    return MockDataService.getMockBusLocation(busId);
  });
});

final busETAProvider = Provider.family<BusETA, String>((ref, busId) {
  return MockDataService.getMockETA(busId, 'stop1');
});
