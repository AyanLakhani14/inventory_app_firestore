import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/item.dart';

class FirestoreService {
  final CollectionReference itemsRef =
      FirebaseFirestore.instance.collection('items');

  // ➕ CREATE
  Future<void> addItem(Item item) async {
    await itemsRef.add(item.toMap());
  }

  // 📖 READ (REAL-TIME STREAM)
  Stream<List<Item>> streamItems() {
    return itemsRef.snapshots().map(
      (snapshot) => snapshot.docs.map((doc) {
        return Item.fromMap(
          doc.id,
          doc.data() as Map<String, dynamic>,
        );
      }).toList(),
    );
  }

  // ✏️ UPDATE
  Future<void> updateItem(Item item) async {
    if (item.id == null) return;
    await itemsRef.doc(item.id).update(item.toMap());
  }

  // ❌ DELETE
  Future<void> deleteItem(String id) async {
    await itemsRef.doc(id).delete();
  }
}