import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
import 'diary_entry_model.dart';

class DiaryDatabase {
  static final DiaryDatabase instance = DiaryDatabase._init();
  static Database? _database;

  DiaryDatabase._init();

  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDB('diary.db');
    return _database!;
  }

  Future<Database> _initDB(String filePath) async {
    final dbPath = await getDatabasesPath();
    final path = join(dbPath, filePath);
    return await openDatabase(path, version: 1, onCreate: _createDB);
  }

  Future _createDB(Database db, int version) async {
    await db.execute('''
      CREATE TABLE entries (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        date TEXT NOT NULL,
        pain_level INTEGER NOT NULL,
        mood_level INTEGER NOT NULL,
        cycle_phase TEXT NOT NULL,
        notes TEXT
      )
    ''');
  }

  Future<DiaryEntry> insertEntry(DiaryEntry entry) async {
    final db = await database;
    final id = await db.insert('entries', entry.toMap());
    return entry.copyWith(id: id);
  }

  Future<List<DiaryEntry>> getAllEntries() async {
    final db = await database;
    final maps = await db.query('entries', orderBy: 'date DESC');
    return maps.map((m) => DiaryEntry.fromMap(m)).toList();
  }

  Future<void> deleteEntry(int id) async {
    final db = await database;
    await db.delete('entries', where: 'id = ?', whereArgs: [id]);
  }
}
