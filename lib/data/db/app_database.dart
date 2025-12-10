import 'dart:async';
import 'package:path/path.dart';
import 'package:path_provider/path_provider.dart';
import 'package:sqflite/sqflite.dart';

class AppDatabase {
  static final AppDatabase _instance = AppDatabase._internal();
  factory AppDatabase() => _instance;
  AppDatabase._internal();

  Database? _db;

  Future<Database> get database async {
    if (_db != null) return _db!;
    final dir = await getApplicationDocumentsDirectory();
    final path = join(dir.path, 'payguine.db');
    _db = await openDatabase(
      path,
      version: 1,
      onCreate: (db, version) async {
        await db.execute('''
        CREATE TABLE sales (
          id TEXT PRIMARY KEY,
          merchant_id TEXT,
          amount INTEGER,
          customer TEXT,
          status TEXT,
          created_at TEXT,
          synced INTEGER
        );
        ''');
      },
    );
    return _db!;
  }
}
