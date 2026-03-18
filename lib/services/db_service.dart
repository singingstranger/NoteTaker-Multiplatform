import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
import '../models/note.dart';

class DBService {
  // Singleton pattern
  static final DBService _instance = DBService._internal();
  factory DBService() => _instance;
  DBService._internal();

  Database? _database;

  // Database getter
  Future<Database> get db async {
    if (_database != null) return _database!;
    _database = await _initDb();
    return _database!;
  }

  // Initialize database
  Future<Database> _initDb() async {
    final path = join(await getDatabasesPath(), 'notes.db');
    return openDatabase(
      path,
      version: 2, // <- bump this when schema changes
      onCreate: _onCreate,
      onUpgrade: _onUpgrade,
    );
  }

  // Create table for new installs
  Future<void> _onCreate(Database db, int version) async {
    await db.execute('''
      CREATE TABLE Notes(
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        text TEXT NOT NULL,
        createdDateTime INTEGER NOT NULL
      )
    ''');
  }

  // Handle database upgrades
  Future<void> _onUpgrade(Database db, int oldVersion, int newVersion) async {
    if (oldVersion < 2) {
      // Add createdDateTime column for existing databases
      await db.execute('ALTER TABLE Notes ADD COLUMN createdDateTime INTEGER');
    }
  }

  // Get all notes
  Future<List<Note>> getNotes() async {
    final dbClient = await db;
    final result = await dbClient.query('Notes', orderBy: 'createdDateTime DESC');
    return result.map((e) => Note.fromMap(e)).toList();
  }

  // Add a new note
  Future<void> addNote(Note note) async {
    final dbClient = await db;
    await dbClient.insert(
      'Notes',
      note.toMap(),
    );
  }

  // Edit an existing note
  Future<void> editNote(Note note) async {
    final dbClient = await db;
    await dbClient.update(
      'Notes',
      note.toMap(),
      where: 'id = ?',
      whereArgs: [note.id],
    );
  }

  // Delete a note
  Future<void> deleteNote(int id) async {
    final dbClient = await db;
    await dbClient.delete(
      'Notes',
      where: 'id = ?',
      whereArgs: [id],
    );
  }
}