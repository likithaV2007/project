import 'package:shared_preferences/shared_preferences.dart';
import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
import 'dart:convert';
import '../models/bus_location.dart';
import '../models/trip.dart';

class StorageService {
  static Database? _database;

  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDB();
    return _database!;
  }

  Future<Database> _initDB() async {
    String path = join(await getDatabasesPath(), 'bus_tracking.db');
    return await openDatabase(
      path,
      version: 1,
      onCreate: (db, version) async {
        await db.execute('''
          CREATE TABLE cached_locations(
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            busId TEXT,
            latitude REAL,
            longitude REAL,
            speed REAL,
            timestamp TEXT
          )
        ''');
        await db.execute('''
          CREATE TABLE cached_trips(
            id TEXT PRIMARY KEY,
            data TEXT,
            timestamp TEXT
          )
        ''');
      },
    );
  }

  Future<void> cacheLocation(BusLocation location) async {
    final db = await database;
    await db.insert('cached_locations', location.toJson(), conflictAlgorithm: ConflictAlgorithm.replace);
  }

  Future<BusLocation?> getLastLocation(String busId) async {
    final db = await database;
    final maps = await db.query('cached_locations', where: 'busId = ?', whereArgs: [busId], orderBy: 'timestamp DESC', limit: 1);
    if (maps.isNotEmpty) {
      return BusLocation.fromJson(maps.first);
    }
    return null;
  }

  Future<void> cacheTrips(List<Trip> trips) async {
    final db = await database;
    for (var trip in trips) {
      await db.insert('cached_trips', {
        'id': trip.id,
        'data': json.encode(trip.toMap()),
        'timestamp': DateTime.now().toIso8601String(),
      }, conflictAlgorithm: ConflictAlgorithm.replace);
    }
  }

  // Shared Preferences helpers
  static Future<String?> getToken() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString('auth_token');
  }

  static Future<void> saveToken(String token) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('auth_token', token);
  }

  static Future<void> clearToken() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove('auth_token');
  }

  static Future<String?> getSelectedChildId() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString('selected_child_id');
  }

  static Future<void> saveSelectedChildId(String childId) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('selected_child_id', childId);
  }
}
