class Item {
  final String? id;
  final String name;
  final int quantity;
  final double price;

  Item({
    this.id,
    required this.name,
    required this.quantity,
    required this.price,
  });

  // 🔄 Convert Item → Firestore Map
  Map<String, dynamic> toMap() {
    return {
      'name': name,
      'quantity': quantity,
      'price': price,
    };
  }

  // 🔄 Convert Firestore → Item (FIXED)
  factory Item.fromMap(String id, Map<String, dynamic> map) {
    return Item(
      id: id,
      name: map['name'] ?? '',
      quantity: (map['quantity'] as num).toInt(),   // ✅ FIX
      price: (map['price'] as num).toDouble(),      // ✅ FIX
    );
  }
}