class TravelItem {
  int? id;
  String name;
  String category;
  int quantity;
  int isPacked; // 0 = ยังไม่จัด, 1 = จัดแล้ว
  String note;

  TravelItem({
    this.id,
    required this.name,
    required this.category,
    required this.quantity,
    required this.isPacked,
    required this.note,
  });

  // แปลง Object เป็น Map เพื่อบันทึกลง SQLite
  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'category': category,
      'quantity': quantity,
      'isPacked': isPacked,
      'note': note,
    };
  }

  // แปลง Map จาก SQLite กลับมาเป็น Object
  factory TravelItem.fromMap(Map<String, dynamic> map) {
    return TravelItem(
      id: map['id'],
      name: map['name'],
      category: map['category'],
      quantity: map['quantity'],
      isPacked: map['isPacked'],
      note: map['note'],
    );
  }
}
