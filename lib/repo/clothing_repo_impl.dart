import 'package:cloud_firestore/cloud_firestore.dart';
import '../model/clothing_item.dart';
import 'clothing_repo.dart';

class ClothingRepoImpl implements ClothingRepo {
  final FirebaseFirestore firestore = FirebaseFirestore.instance;

  @override
  Future<void> addClothing(ClothingItem model) async {
    final doc = firestore.collection('clothing').doc();
    model.id = doc.id;
    await doc.set(model.toMap());
  }

  @override
  Future<void> editClothing(String id, ClothingItem model) async {
    await firestore.collection('clothing').doc(id).update(model.toMap());
  }

  @override
  Future<void> deleteClothing(String id) async {
    await firestore.collection('clothing').doc(id).delete();
  }

  @override
  Future<ClothingItem> getClothingByID(String id) async {
    final doc = await firestore.collection('clothing').doc(id).get();
    return ClothingItem.fromMap(doc.data()!);
  }

  @override
  Future<List<ClothingItem>> getAllClothing() async {
    final snapshot = await firestore.collection('clothing').get();
    return snapshot.docs
        .map((doc) => ClothingItem.fromMap(doc.data()))
        .toList();
  }
}