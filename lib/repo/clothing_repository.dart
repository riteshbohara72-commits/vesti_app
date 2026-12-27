import '../model/clothing_item.dart';

class ClothingRepository {
  final List<ClothingItem> _clothingItems = [];

  List<ClothingItem> getAllClothing() {
    return List.unmodifiable(_clothingItems);
  }

  void addClothing(ClothingItem item) {
    _clothingItems.add(item);
  }

  void deleteClothing(String id) {
    _clothingItems.removeWhere((item) => item.id == id);
  }

  // Update clothing
  void updateClothing(ClothingItem updatedItem) {
    final index = _clothingItems.indexWhere(
          (item) => item.id == updatedItem.id,
    );

    if (index != -1) {
      _clothingItems[index] = updatedItem;
    }
  }
}