import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
import '../../models/item_model.dart';

class DatabaseHelper {
  static final DatabaseHelper instance = DatabaseHelper._init();
  static Database? _database;

  DatabaseHelper._init();

  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDB('travel_check.db');
    return _database!;
  }

  Future<Database> _initDB(String filePath) async {
    final dbPath = await getDatabasesPath();
    final path = join(dbPath, filePath);

    return await openDatabase(path, version: 1, onCreate: _createDB);
  }

  Future _createDB(Database db, int version) async {
    // 1. ตารางหมวดหมู่ (เพื่อเก็บคะแนนเงื่อนไข 2 ตาราง)
    await db.execute('''
    CREATE TABLE categories (
      id INTEGER PRIMARY KEY AUTOINCREMENT,
      name TEXT NOT NULL
    )
    ''');

    // เพิ่มข้อมูลหมวดหมู่เริ่มต้นไว้ให้เลย จะได้ไม่ต้องไปเขียน UI เพิ่มหมวดหมู่ให้เสียเวลา
    List<String> defaultCategories = [
      'เสื้อผ้า',
      'ของใช้ส่วนตัว',
      'เอกสาร',
      'ยา',
      'อื่นๆ',
    ];
    for (String cat in defaultCategories) {
      await db.insert('categories', {'name': cat});
    }

    // 2. ตารางข้อมูลสิ่งของหลัก
    await db.execute('''
    CREATE TABLE items (
      id INTEGER PRIMARY KEY AUTOINCREMENT,
      name TEXT NOT NULL,
      category TEXT NOT NULL,
      quantity INTEGER NOT NULL,
      isPacked INTEGER NOT NULL,
      note TEXT
    )
    ''');
  }

  // --- CRUD Operations สำหรับ Items ---

  // เพิ่มข้อมูล
  Future<int> insertItem(TravelItem item) async {
    final db = await instance.database;
    return await db.insert('items', item.toMap());
  }

  // ดึงข้อมูลทั้งหมด
  Future<List<TravelItem>> getAllItems() async {
    final db = await instance.database;
    final result = await db.query('items', orderBy: 'id DESC');
    return result.map((map) => TravelItem.fromMap(map)).toList();
  }

  // แก้ไขข้อมูล
  Future<int> updateItem(TravelItem item) async {
    final db = await instance.database;
    return await db.update(
      'items',
      item.toMap(),
      where: 'id = ?',
      whereArgs: [item.id],
    );
  }

  // ลบข้อมูล
  Future<int> deleteItem(int id) async {
    final db = await instance.database;
    return await db.delete('items', where: 'id = ?', whereArgs: [id]);
  }

  // ดึงข้อมูลหมวดหมู่มาทำ Dropdown
  Future<List<String>> getCategories() async {
    final db = await instance.database;
    final result = await db.query('categories');
    return result.map((map) => map['name'] as String).toList();
  }
}
