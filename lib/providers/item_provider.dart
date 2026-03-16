import 'package:flutter/material.dart';
import '../models/item_model.dart';
import '../services/database/database_helper.dart';

class ItemProvider with ChangeNotifier {
  List<TravelItem> _items = [];
  List<TravelItem> _filteredItems = [];
  List<String> _categories = [];
  bool _isLoading = true;

  List<TravelItem> get items => _filteredItems;
  List<String> get categories => _categories;
  bool get isLoading => _isLoading;

  // ส่วนคำนวณสถิติสำหรับหน้า Dashboard
  int get totalItems => _items.length;
  int get packedItems => _items.where((item) => item.isPacked == 1).length;
  int get unpackedItems => _items.where((item) => item.isPacked == 0).length;

  ItemProvider() {
    _initData();
  }

  Future<void> _initData() async {
    await fetchCategories();
    await fetchItems();
    await _insertInitialDataIfNeeded(); // เพิ่มข้อมูลตัวอย่าง 10 รายการ
  }

  Future<void> fetchCategories() async {
    _categories = await DatabaseHelper.instance.getCategories();
    _categories.insert(
      0,
      'ทั้งหมด',
    ); // เพิ่มตัวเลือก "ทั้งหมด" สำหรับใช้ใน Dropdown กรองข้อมูล
    notifyListeners();
  }

  Future<void> fetchItems() async {
    _isLoading = true;
    notifyListeners();

    _items = await DatabaseHelper.instance.getAllItems();
    _filteredItems = List.from(_items); // เริ่มต้นให้แสดงข้อมูลทั้งหมด

    _isLoading = false;
    notifyListeners();
  }

  // ฟังก์ชันเพิ่มข้อมูลตัวอย่างอัตโนมัติ 10 รายการ (เพื่อให้ตรงตามเงื่อนไขข้อสอบ)
  Future<void> _insertInitialDataIfNeeded() async {
    if (_items.isEmpty) {
      final dummyData = [
        TravelItem(
          name: 'เสื้อยืด',
          category: 'เสื้อผ้า',
          quantity: 5,
          isPacked: 1,
          note: 'ม้วนประหยัดพื้นที่',
        ),
        TravelItem(
          name: 'กางเกงยีนส์',
          category: 'เสื้อผ้า',
          quantity: 2,
          isPacked: 0,
          note: '',
        ),
        TravelItem(
          name: 'แปรงสีฟัน',
          category: 'ของใช้ส่วนตัว',
          quantity: 1,
          isPacked: 1,
          note: '',
        ),
        TravelItem(
          name: 'ยาสีฟัน',
          category: 'ของใช้ส่วนตัว',
          quantity: 1,
          isPacked: 0,
          note: 'หลอดเล็กไม่เกิน 100ml',
        ),
        TravelItem(
          name: 'พาสปอร์ต',
          category: 'เอกสาร',
          quantity: 1,
          isPacked: 1,
          note: 'สำคัญมาก ห้ามลืม!',
        ),
        TravelItem(
          name: 'ตั๋วเครื่องบิน',
          category: 'เอกสาร',
          quantity: 1,
          isPacked: 0,
          note: 'ปริ้นท์เผื่อไว้ด้วย',
        ),
        TravelItem(
          name: 'พาราเซตามอล',
          category: 'ยา',
          quantity: 1,
          isPacked: 1,
          note: 'แผงเล็ก 10 เม็ด',
        ),
        TravelItem(
          name: 'ยาแก้แพ้',
          category: 'ยา',
          quantity: 1,
          isPacked: 0,
          note: 'กินแล้วง่วง',
        ),
        TravelItem(
          name: 'พาวเวอร์แบงค์',
          category: 'อื่นๆ',
          quantity: 1,
          isPacked: 1,
          note: 'ความจุไม่เกิน 30000 mAh',
        ),
        TravelItem(
          name: 'แว่นกันแดด',
          category: 'อื่นๆ',
          quantity: 1,
          isPacked: 0,
          note: 'พร้อมกล่องใส่',
        ),
      ];
      for (var item in dummyData) {
        await DatabaseHelper.instance.insertItem(item);
      }
      await fetchItems(); // ดึงข้อมูลใหม่มาแสดง
    }
  }

  // --- ฟังก์ชัน CRUD ---
  Future<void> addItem(TravelItem item) async {
    await DatabaseHelper.instance.insertItem(item);
    await fetchItems();
  }

  Future<void> updateItem(TravelItem item) async {
    await DatabaseHelper.instance.updateItem(item);
    await fetchItems();
  }

  Future<void> deleteItem(int id) async {
    await DatabaseHelper.instance.deleteItem(id);
    await fetchItems();
  }

  // --- ฟังก์ชันค้นหาและกรองข้อมูล ---
  void searchAndFilter(String query, String category, int status) {
    _filteredItems = _items.where((item) {
      final matchQuery = item.name.toLowerCase().contains(query.toLowerCase());
      final matchCategory = category == 'ทั้งหมด' || item.category == category;
      final matchStatus =
          status == -1 || item.isPacked == status; // -1 คือดูทั้งหมด
      return matchQuery && matchCategory && matchStatus;
    }).toList();
    notifyListeners();
  }
}
