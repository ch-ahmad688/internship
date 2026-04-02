import 'dart:io';
import 'package:internship/Portfolio/Models.dart';
import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';
import 'package:path_provider/path_provider.dart';

class DbHelper {
  static Database? _db;

  Future<Database> get db async {
    if (_db != null) {
      return _db!;
    }
    _db = await initDataBase();
    return _db!;
  }

  initDataBase() async {
    Directory documentDirectory = await getApplicationDocumentsDirectory();
    String path = join(documentDirectory.path, 'Models.db');
    var db = await openDatabase(path, version: 1, onCreate: _onCreate);
    return db;
  }

  Future<void> _onCreate(Database db, int version) async {
    await db.execute('''
      CREATE TABLE models(
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        name TEXT,
        email TEXT,
        bio TEXT,
        profileimage TEXT
      )
    ''');
  }

  Future<Models> insert(Models models) async {
    var dbClient = await db;
    int id = await dbClient.insert('models', models.toMap());
    return models;
  }

  Future<List<Models>> getModels() async {
    var dbClient = await db;
    List<Map<String, dynamic>> maps = await dbClient.query('models');
    return List.generate(maps.length, (i) {
      return Models.fromMap(maps[i]);
    });
  }

  Future<int> update(Models models) async {
    var dbClient = await db;
    return await dbClient.update(
      'models',
      models.toMap(),
      where: 'id = ?',
      whereArgs: [models.id],
    );
  }

  Future<int> delete(int id) async {
    var dbClient = await db;
    return await dbClient.delete(
      'models',
      where: 'id = ?',
      whereArgs: [id],
    );
  }
}