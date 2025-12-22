import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:flutter_dotenv/flutter_dotenv.dart';
import '../models/child.dart';
import '../models/trip.dart';
import '../models/bus_location.dart';
import 'storage_service.dart';
import 'mock_data_service.dart';

class ApiService {
  final String baseUrl = dotenv.env['BASE_URL'] ?? 'https://bus-tracking-app.free.beeceptor.com';

  Future<Map<String, String>> _getHeaders() async {
    final token = await StorageService.getToken();
    return {
      'Content-Type': 'application/json',
      if (token != null) 'Authorization': 'Bearer $token',
    };
  }

  Future<String?> login(String email, String password) async {
    try {
      final response = await http.post(
        Uri.parse('$baseUrl/api/auth/login'),
        headers: {'Content-Type': 'application/json'},
        body: json.encode({'email': email, 'password': password}),
      );
      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        return data['token'];
      }
    } catch (e) {
      print('Login error: $e');
    }
    return null;
  }

  Future<List<Child>> getParentChildren(String parentId) async {
    try {
      final response = await http.get(
        Uri.parse('$baseUrl/api/parent/children'),
        headers: await _getHeaders(),
      ).timeout(const Duration(seconds: 5));
      if (response.statusCode == 200) {
        final List data = json.decode(response.body);
        return data.map((json) => Child.fromMap(json, json['id'] ?? '')).toList();
      }
    } catch (e) {
      print('Error loading children: $e - Using mock data');
    }
    return MockDataService.getMockChildren(parentId);
  }

  Future<BusLocation?> getBusLocation(String busId) async {
    try {
      final response = await http.get(
        Uri.parse('$baseUrl/api/bus/$busId/location'),
        headers: await _getHeaders(),
      ).timeout(const Duration(seconds: 5));
      if (response.statusCode == 200) {
        return BusLocation.fromJson(json.decode(response.body));
      }
    } catch (e) {
      print('Error loading bus location: $e - Using mock data');
    }
    return MockDataService.getMockBusLocation(busId);
  }

  Future<BusETA?> getBusETA(String busId, String stopId) async {
    try {
      final response = await http.get(
        Uri.parse('$baseUrl/api/bus/$busId/eta?stopId=$stopId'),
        headers: await _getHeaders(),
      ).timeout(const Duration(seconds: 5));
      if (response.statusCode == 200) {
        return BusETA.fromJson(json.decode(response.body));
      }
    } catch (e) {
      print('Error loading ETA: $e - Using mock data');
    }
    return MockDataService.getMockETA(busId, stopId);
  }

  Future<List<Trip>> getTrips(String childId, DateTime from, DateTime to) async {
    try {
      final response = await http.get(
        Uri.parse('$baseUrl/api/trips?childId=$childId&from=${from.toIso8601String()}&to=${to.toIso8601String()}'),
        headers: await _getHeaders(),
      ).timeout(const Duration(seconds: 5));
      if (response.statusCode == 200) {
        final List data = json.decode(response.body);
        return data.map((json) => Trip.fromMap(json, json['id'] ?? '')).toList();
      }
    } catch (e) {
      print('Error loading trips: $e - Using mock data');
    }
    return MockDataService.getMockTrips(childId);
  }

  Future<bool> registerNotificationToken(String token) async {
    try {
      final response = await http.post(
        Uri.parse('$baseUrl/api/notifications/token'),
        headers: await _getHeaders(),
        body: json.encode({'token': token}),
      );
      return response.statusCode == 200;
    } catch (e) {
      print('Error registering notification token: $e');
    }
    return false;
  }
}
