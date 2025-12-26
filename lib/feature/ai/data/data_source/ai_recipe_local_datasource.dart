import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';

abstract class AIRecipeLocalDataSource {
  Future<void> saveDraft({
    required String title,
    required List<String> ingredients,
    required List<String> steps,
  });

  Future<List<Map<String, dynamic>>> getDrafts();

  Future<void> deleteDraft(int id) async {}
}

class AIRecipeLocalDataSourceImpl implements AIRecipeLocalDataSource {
  static Database? _db;

  Future<Database> get database async {
    if (_db != null) return _db!;
    _db = await _initDb();
    return _db!;
  }

  Future<Database> _initDb() async {
    final path = join(await getDatabasesPath(), 'ai_recipes.db');

    return openDatabase(
      path,
      version: 1,
      onCreate: (db, _) async {
        await db.execute('''
          CREATE TABLE recipe_drafts (
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            title TEXT,
            ingredients TEXT,
            steps TEXT,
            created_at TEXT
          )
        ''');
      },
    );
  }

  @override
  Future<void> saveDraft({
    required String title,
    required List<String> ingredients,
    required List<String> steps,
  }) async {
    final db = await database;

    await db.insert('recipe_drafts', {
      'title': title,
      'ingredients': ingredients.join('|'),
      'steps': steps.join('|'),
      'created_at': DateTime.now().toIso8601String(),
    });
  }

  @override
  Future<List<Map<String, dynamic>>> getDrafts() async {
    final db = await database;
    return db.query('recipe_drafts', orderBy: 'created_at DESC');
  }

  @override
  Future<void> deleteDraft(int id) async {
    final db = await database;
    await db.delete('recipe_drafts', where: 'id = ?', whereArgs: [id]);
  }
}
