// models/trademark.dart

class Trademark {
  final String id;
  String name;
  String owner;
  String trademarkClass; // หมวดสินค้า/บริการ
  DateTime registrationDate;
  String status; // ตัวอย่าง: "Pending", "Registered", "Rejected"
  String note;
  String? imageUrl;

  Trademark({
    required this.id,
    required this.name,
    required this.owner,
    required this.trademarkClass,
    required this.registrationDate,
    required this.status,
    this.note = '',
    this.imageUrl,
  });

  factory Trademark.fromJson(Map<String, dynamic> json) => Trademark(
        id: json['id'],
        name: json['name'],
        owner: json['owner'],
        trademarkClass: json['trademarkClass'],
        registrationDate: DateTime.parse(json['registrationDate']),
        status: json['status'],
        note: json['note'] ?? '',
        imageUrl: json['imageUrl'],
      );

  Map<String, dynamic> toJson() => {
        'id': id,
        'name': name,
        'owner': owner,
        'trademarkClass': trademarkClass,
        'registrationDate': registrationDate.toIso8601String(),
        'status': status,
        'note': note,
        'imageUrl': imageUrl,
      };
}
