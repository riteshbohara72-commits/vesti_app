import 'package:flutter/material.dart';
import '../model/clothing_item.dart';
import '../repo/clothing_repository.dart';

class ClothingViewModel extends ChangeNotifier {
  final ClothingRepository _repository = ClothingRepository();

  List<ClothingItem> get clothingItems =>
      _repository.getAllClothing();

  void addClothing(ClothingItem item) {
    _repository.addClothing(item);
    notifyListeners();
  }

  void deleteClothing(String id) {
    _repository.deleteClothing(id);
    notifyListeners();
  }

  // Update clothing
  void updateClothing(ClothingItem item) {
    _repository.updateClothing(item);
    notifyListeners();
  }
}