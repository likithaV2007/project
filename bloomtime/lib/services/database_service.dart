import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
import '../models/period_entry.dart';

class DatabaseService {
  static final DatabaseService instance = DatabaseService._init();
  static Database? _database;

  DatabaseService._init();

  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDB('bloomtime.db');
    return _database!;
  }

  Future<Database> _initDB(String filePath) async {
    final dbPath = await getDatabasesPath();
    final path = join(dbPath, filePath);

    return await openDatabase(
      path,
      version: 1,
      onCreate: _createDB,
    );
  }

  Future _createDB(Database db, int version) async {
    await db.execute('''
      CREATE TABLE period_entries (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        date INTEGER NOT NULL,
        flow INTEGER NOT NULL,
        pain INTEGER NOT NULL,
        mood INTEGER NOT NULL,
        notes TEXT,
        created_at INTEGER NOT NULL
      )
    ''');
  }

  Future<int> createEntry(PeriodEntry entry) async {
    final db = await instance.database;
    return await db.insert('period_entries', entry.toMap());
  }

  Future<List<PeriodEntry>> getAllEntries() async {
    final db = await instance.database;
    final result = await db.query(
      'period_entries',
      orderBy: 'date DESC',
    );
    return result.map((map) => PeriodEntry.fromMap(map)).toList();
  }

  Future<PeriodEntry?> getEntryByDate(DateTime date) async {
    final db = await instance.database;
    final startOfDay = DateTime(date.year, date.month, date.day);
    final endOfDay = startOfDay.add(const Duration(days: 1));
    
    final result = await db.query(
      'period_entries',
      where: 'date >= ? AND date < ?',
      whereArgs: [
        startOfDay.millisecondsSinceEpoch,
        endOfDay.millisecondsSinceEpoch,
      ],
    );
    
    if (result.isNotEmpty) {
      return PeriodEntry.fromMap(result.first);
    }
    return null;
  }

  Future<int> updateEntry(PeriodEntry entry) async {
    final db = await instance.database;
    return await db.update(
      'period_entries',
      entry.toMap(),
      where: 'id = ?',
      whereArgs: [entry.id],
    );
  }

  Future close() async {
    final db = await instance.database;
    db.close();
  }
}