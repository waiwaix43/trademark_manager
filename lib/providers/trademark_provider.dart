// providers/trademark_provider.dart
import 'package:flutter/material.dart';
//port 'package:uuid/uuid.dart';
import '../models/trademark.dart';
import '../helpers/db_helper.dart';

class TrademarkProvider extends ChangeNotifier {
  final List<Trademark> _items = [];
  bool _initialized = false;

  List<Trademark> get items => [..._items];

Future<void> init() async {
    if (_initialized) return;
    
    // 1. โหลดข้อมูลทั้งหมดจาก DB
    final loaded = await DBHelper.loadAll(); //
    
    // 2. เพิ่มข้อมูลที่โหลดได้เข้าไปใน _items (ถ้าไม่มี มันก็จะไม่เพิ่มอะไร)
    _items.addAll(loaded); //
    
    // 3. ตั้งค่าว่า init เสร็จแล้ว และแจ้งเตือน
    _initialized = true; //
    notifyListeners(); //
  }

  Trademark? findById(String id) {
  try {
    return _items.firstWhere((e) => e.id == id);
  } catch (e) {
    return null;
  }
}

  Future<void> add(Trademark tm) async {
    _items.add(tm);
    await DBHelper.saveAll(_items);
    notifyListeners();
  }

  Future<void> update(String id, Trademark newData) async {
    final idx = _items.indexWhere((e) => e.id == id);
    if (idx >= 0) {
      _items[idx] = newData;
      await DBHelper.saveAll(_items);
      notifyListeners();
    }
  }

  Future<void> remove(String id) async {
    _items.removeWhere((e) => e.id == id);
    await DBHelper.saveAll(_items);
    notifyListeners();
  }

  // ค้นหาแบบง่าย
  List<Trademark> search(String q) {
    final low = q.toLowerCase();
    return _items.where((t) =>
      t.name.toLowerCase().contains(low) ||
      t.owner.toLowerCase().contains(low) ||
      t.trademarkClass.toLowerCase().contains(low)
    ).toList();
  }
}
