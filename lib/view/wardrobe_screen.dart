import 'package:flutter/material.dart';
import '../viewmodel/clothing_viewmodel.dart';
import 'add_clothing_screen.dart';

class WardrobeScreen extends StatelessWidget {
  final ClothingViewModel viewModel;
  final String? category;

  const WardrobeScreen({
    super.key,
    required this.viewModel,
    this.category,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F5F0),

      appBar: AppBar(
        title: Text(category ?? 'My Wardrobe'),
        centerTitle: true,
        backgroundColor: const Color(0xFFF8F5F0),
      ),

      // Add Clothing Button
      floatingActionButton: FloatingActionButton.extended(
        backgroundColor: Colors.black,
        foregroundColor: Colors.white,
        icon: const Icon(Icons.add),
        label: const Text('Add Clothing'),
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => AddClothingScreen(
                viewModel: viewModel,
              ),
            ),
          );
        },
      ),

      body: ListenableBuilder(
        listenable: viewModel,
        builder: (context, child) {
          final clothes = category == null
              ? viewModel.clothingItems
              : viewModel.clothingItems.where((item) {
            return item.category.trim().toLowerCase() ==
                category!.trim().toLowerCase();
          }).toList();

          if (clothes.isEmpty) {
            return Center(
              child: Text(
                category == null
                    ? 'Your wardrobe is empty'
                    : 'No $category added yet',
                style: const TextStyle(fontSize: 18),
              ),
            );
          }

          return GridView.builder(
            padding: const EdgeInsets.fromLTRB(
              16, 16, 16, 90,
            ),
            gridDelegate:
            const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              crossAxisSpacing: 12,
              mainAxisSpacing: 12,
              childAspectRatio: 0.75,
            ),
            itemCount: clothes.length,
            itemBuilder: (context, index) {
              final item = clothes[index];

              return Card(
                clipBehavior: Clip.antiAlias,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      child: Image.network(
                        item.imagePath,
                        width: double.infinity,
                        fit: BoxFit.cover,
                        errorBuilder: (context, error, stackTrace) {
                          return const Center(
                            child: Icon(Icons.broken_image),
                          );
                        },
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.all(10),
                      child: Column(
                        crossAxisAlignment:
                        CrossAxisAlignment.start,
                        children: [
                          Text(
                            item.name,
                            style: const TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 16,
                            ),
                          ),
                          Text(item.category),
                        ],
                      ),
                    ),
                  ],
                ),
              );
            },
          );
        },
      ),
    );
  }
}