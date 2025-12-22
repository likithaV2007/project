import 'dart:async';
import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:flutter_dotenv/flutter_dotenv.dart';
import '../models/bus_location.dart';

class TrackingService {
  final String baseUrl = dotenv.env['BASE_URL'] ?? '';
  Timer? _locationTimer;

  Stream<BusLocation> trackBus(String busId) async* {
    _locationTimer?.cancel();
    
    await for (final _ in Stream.periodic(const Duration(seconds: 10))) {
      try {
        final response = await http.get(Uri.parse('$baseUrl/api/bus/$busId/location'));
        if (response.statusCode == 200) {
          final data = json.decode(response.body);
          yield BusLocation.fromJson(data);
        }
      } catch (e) {
        // Continue polling on error
      }
    }
  }

  Future<BusETA?> getETA(String busId, String stopId) async {
    try {
      final response = await http.get(Uri.parse('$baseUrl/api/bus/$busId/eta?stopId=$stopId'));
      if (response.statusCode == 200) {
        return BusETA.fromJson(json.decode(response.body));
      }
    } catch (e) {
      return null;
    }
    return null;
  }

  void dispose() {
    _locationTimer?.cancel();
  }
}
