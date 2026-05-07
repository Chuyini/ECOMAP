import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
import 'package:kevin_p_2/models/user.dart';

class DBService {
  static Database? _db;

  static Future<Database> _openDataBase() async {
    return openDatabase(
      join(await getDatabasesPath(), 'users.db'),
      version: 1,
      onCreate: (db, version) async {
        await db.execute('''
          CREATE TABLE users(
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            email TEXT UNIQUE,
            password TEXT
          )
        ''');
      },
    );
  }

  // CREATE
  static Future<int> registerUser(String email, String password) async {
    final db = await _openDataBase();
    return await db.insert('users', {'email': email, 'password': password});
  }

  // READ (Login)
  static Future<Map<String, dynamic>?> loginUser(String email, String password) async {
    final db = await _openDataBase();
    final res = await db.query(
      'users',
      where: 'email = ? AND password = ?',
      whereArgs: [email, password],
    );
    return res.isNotEmpty ? res.first : null;
  }

  static Future<Map<String, dynamic>?> isUser(String email) async {
    final db = await _openDataBase();
    final res = await db.query(
      'users',
      where: 'email = ?',
      whereArgs: [email],
    );
    return res.isNotEmpty ? res.first : null;
  }

  // READ (Get all users)
  static Future<List<User>> getAllUsers() async {
    final db = await _openDataBase();
    final res = await db.query('users');
    return res.map((e) => User.fromMap(e)).toList();
  }

  // UPDATE (Change password)
  static Future<int> updatePassword(int id, String newPassword) async {
    final db = await _openDataBase();
    return await db.update(
      'users',
      {'password': newPassword},
      where: 'id = ?',
      whereArgs: [id],
    );
  }

  // DELETE (Remove user)
  static Future<int> deleteUser(int id) async {
    final db = await _openDataBase();
    return await db.delete(
      'users',
      where: 'id = ?',
      whereArgs: [id],
    );
  }
}
