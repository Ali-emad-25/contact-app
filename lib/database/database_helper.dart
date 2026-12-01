import 'package:contact_app/model/info.dart';
import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';

class DatabaseHelper {
  DatabaseHelper._();

  static final DatabaseHelper instance = DatabaseHelper._();

  static Database? _database;

  Future<Database> get database async {
    if (_database != null) return _database!;

    _database = await _initDatabase();
    return _database!;
  }

  Future<Database> _initDatabase() async {
    final databasePath = await getDatabasesPath();
    final path = join(databasePath, 'contacts.db');

    return openDatabase(
      path,
      version: 1,
      onCreate: (db, version) async {
        await db.execute('''
          CREATE TABLE contacts (
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            user_name TEXT NOT NULL,
            user_email TEXT NOT NULL,
            user_phone TEXT NOT NULL,
            profile_image TEXT
          )
        ''');
      },
    );
  }

  Future<List<Info>> getContacts() async {
    final db = await database;

    final result = await db.query('contacts', orderBy: 'id DESC');

    return result.map((map) => Info.fromMap(map)).toList();
  }

  Future<int> insertContact(Info contact) async {
    final db = await database;

    final data = contact.toMap()..remove('id');

    return db.insert('contacts', data);
  }

  Future<int> updateContact(Info contact) async {
    final db = await database;

    return db.update(
      'contacts',
      contact.toMap()..remove('id'),
      where: 'id = ?',
      whereArgs: [contact.id],
    );
  }

  Future<int> deleteContact(int id) async {
    final db = await database;

    return db.delete('contacts', where: 'id = ?', whereArgs: [id]);
  }

  Future<int> deleteAllContacts() async {
    final db = await database;
    return db.delete('contacts');
  }
}
