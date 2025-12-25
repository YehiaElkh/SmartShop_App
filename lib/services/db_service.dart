import 'package:sqflite_common_ffi/sqflite_ffi.dart';
import 'package:path/path.dart';
import '../models/product.dart';

class DatabaseService {
  static Database? _database;
  static const String tableFavorites = 'favorites';

  Future<Database> get database async {
    if (_database != null) return _database!;

    // Initialiser sqflite_ffi pour Linux/Desktop
    sqfliteFfiInit();
    databaseFactory = databaseFactoryFfi;

    _database = await _initDatabase();
    return _database!;
  }

  Future<Database> _initDatabase() async {
    String path = join(await getDatabasesPath(), 'smartshop.db');
    return await openDatabase(
      path,
      version: 1,
      onCreate: (db, version) async {
        await db.execute('''
          CREATE TABLE $tableFavorites(
            id TEXT PRIMARY KEY,
            name TEXT NOT NULL,
            price TEXT NOT NULL,
            imagePath TEXT NOT NULL,
            description TEXT,
            category TEXT,
            rating REAL
          )
        ''');
      },
    );
  }

  Future<void> addFavorite(Product product) async {
    final db = await database;
    await db.insert(
      tableFavorites,
      product.toMap(),
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
  }

  Future<void> removeFavorite(String id) async {
    final db = await database;
    await db.delete(
      tableFavorites,
      where: 'id = ?',
      whereArgs: [id],
    );
  }

  Future<List<Product>> getFavorites() async {
    final db = await database;
    final List<Map<String, dynamic>> maps = await db.query(tableFavorites);
    return List.generate(maps.length, (i) => Product.fromJson(maps[i]));
  }

  Future<bool> isFavorite(String id) async {
    final db = await database;
    final result = await db.query(
      tableFavorites,
      where: 'id = ?',
      whereArgs: [id],
    );
    return result.isNotEmpty;
  }

  Future<void> clearFavorites() async {
    final db = await database;
    await db.delete(tableFavorites);
  }
}
