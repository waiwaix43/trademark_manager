// helpers/db_helper.dart
import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/trademark.dart';

class DBHelper {
  static const String _key = 'trademark_list_v1';

  // อ่านรายการทั้งหมด (return as List<Trademark>)
  static Future<List<Trademark>> loadAll() async {
    final sp = await SharedPreferences.getInstance();
    final raw = sp.getString(_key);
    if (raw == null) return [];
    final List<dynamic> arr = jsonDecode(raw);
    return arr.map((e) => Trademark.fromJson(Map<String, dynamic>.from(e))).toList();
  }

  // บันทึกรายการทั้งหมด (override)
  static Future<void> saveAll(List<Trademark> list) async {
    final sp = await SharedPreferences.getInstance();
    final raw = jsonEncode(list.map((e) => e.toJson()).toList());
    await sp.setString(_key, raw);
  }

  // ล้าง DB (dev)
  static Future<void> clearAll() async {
    final sp = await SharedPreferences.getInstance();
    await sp.remove(_key);
  }
}
