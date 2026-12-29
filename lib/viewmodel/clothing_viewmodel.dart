import 'package:flutter/material.dart';
import '../model/clothing_item.dart';
import '../repo/clothing_repo.dart';
import '../repo/clothing_repo_impl.dart';

class ClothingViewModel extends ChangeNotifier {
  final ClothingRepo _repository = ClothingRepoImpl();

  List<ClothingItem> _clothingItems = [];

  List<ClothingItem> get clothingItems => _clothingItems;

  bool isLoading = false;

  // Load clothing from Firestore
  Future<void> loadClothing() async {
    isLoading = true;
    notifyListeners();

    try {
      _clothingItems = await _repository.getAllClothing();
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }

  // Add clothing
  Future<void> addClothing(ClothingItem item) async {
    await _repository.addClothing(item);
    await loadClothing();
  }

  // Delete clothing
  Future<void> deleteClothing(String id) async {
    await _repository.deleteClothing(id);
    await loadClothing();
  }

  // Update clothing
  Future<void> updateClothing(ClothingItem item) async {
    await _repository.editClothing(item.id, item);
    await loadClothing();
  }
}