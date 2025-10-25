// helpers/validators.dart
class Validators {
  static String? notEmpty(String? v, [String fieldName = 'Field']) {
    if (v == null || v.trim().isEmpty) return '$fieldName ต้องไม่ว่าง';
    return null;
  }

  static String? validateDate(String? v) {
    if (v == null || v.trim().isEmpty) return 'กรุณาเลือกวันที่';
    try {
      DateTime.parse(v);
    } catch (e) {
      return 'วันที่ไม่ถูกต้อง';
    }
    return null;
  }
}
