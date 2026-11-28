import 'dart:io';

import 'package:path_provider/path_provider.dart';
import 'package:qr_scan/models/scan_models.dart';
import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';

class DbProvider {

  static Database? _database;
  static DbProvider db = DbProvider._();

  DbProvider._();

  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await initDB();
    return _database!;
  }

  Future<Database> initDB() async {
    Directory documentsDirectory = await getApplicationDocumentsDirectory();
    final path = join(documentsDirectory.path, "Scans.db");
    print(path);

    return await openDatabase(
      path,
      version: 1,
      onOpen: (db) {},
      onCreate: (Database db, int version) async{
        await db.execute('''
          CREATE TABLE Scans(
          id INTEGER PRIMARY KEY,
          tipus TEXT,
          valor TEXT
          )
        ''');
      }
      );
  }

  insertRawScan(Scan_model nouScan) async {
    final id = nouScan.id;
    final tipus = nouScan.tipus;
    final valor = nouScan.valor;

    final db = await database;

    final res = await db.rawInsert('''
        INSERT INTO Scans(id, tipus, valor)
        VALUES ($id, $tipus, $valor)
''');
    return res;
  }

  Future<int> insertScan(Scan_model nouScan) async{
    final db = await database;

    final res = await db.insert("Scans", nouScan.toMap());
    print(res);
    return res;
  }

  Future<List<Scan_model>> getAllScans() async{
    final db = await database;
    final res = await db.query("Scans");

    return res.isNotEmpty ? res.map((e) => Scan_model.fromMap(e)).toList() : [];
  }

  Future<Scan_model?> getScanById(int id) async{
    final db = await database;
    final res = await db.query("Scans", where: "id = ?", whereArgs: [id]);

    if (res.isNotEmpty) {
      return Scan_model.fromMap(res.first);
    }

    return null;
  }

  Future<List<Scan_model>> getScansByTipus(String tipus) async {
    final db = await database;
    final res = await db.query("Scans", where: "tipus = ?", whereArgs: [tipus]);

    return res.isNotEmpty ? res.map((e) => Scan_model.fromMap(e)).toList() : [];
  } 

  Future<int> updateScan(Scan_model nouScan) async{
    final db = await database;
    final res = await db.update("Scans", nouScan.toMap(), where: "id = ?", whereArgs: [nouScan.id]);

    return res;
  }

  Future<int> deleteAllScans() async {
    final db = await database;
    final res = await db.rawDelete('''
    DELETE FROM Scans
    ''');
    return res;
  }

  Future<int> deleteScan(int id) async{
    final db = await database;
    final res = await db.rawDelete('''
    DELETE FROM Scans WHERE id = $id
''');
    return res;
  }
}