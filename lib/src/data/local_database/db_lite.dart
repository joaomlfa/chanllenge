// ignore_for_file: depend_on_referenced_packages, constant_identifier_names

import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';

class DbLite {
  static const String _dbName = 'short_url.db';
  DbLite._();
  static final DbLite instance = DbLite._();

  static Database? _database;

  Future<Database> get database async {
    if (_database != null) return _database!;

    _database = await _initDatabase();
    return _database!;
  }

  Future<Database> _initDatabase() async {
    return await openDatabase(
      join(await getDatabasesPath(), _dbName),
      version: 1,
      onCreate: _onCreate,
    );
  }

  void _onCreate(Database db, int version) async {
    await db.execute(shortened);
  }

  static const String shortened = '''
    CREATE TABLE shortened (
        alias TEXT PRIMARY KEY,
        original_url TEXT,
        shortened_url TEXT,
        shortened_date TEXT

    )
    ''';
}
