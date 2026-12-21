import '../model/clothing_item.dart';

abstract class ClothingRepo {
  Future<void> addClothing(ClothingItem model);

  Future<void> editClothing(String id, ClothingItem model);

  Future<void> deleteClothing(String id);

  Future<ClothingItem> getClothingByID(String id);

  Future<List<ClothingItem>> getAllClothing();
}