import 'package:flutter/material.dart';
import '../viewmodel/clothing_viewmodel.dart';
import 'add_clothing_screen.dart';
import 'edit_clothing_screen.dart';

class WardrobeScreen extends StatelessWidget {
  final ClothingViewModel viewModel;
  final String? category;

  const WardrobeScreen({
    super.key,
    required this.viewModel,
    this.category,
  });

  // Delete confirmation dialog
  void showDeleteDialog(
      BuildContext context, String id, String name) {
    showDialog(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          title: const Text('Delete Clothing'),
          content: Text(
            'Are you sure you want to delete $name?',
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(dialogContext);
              },
              child: const Text('Cancel'),
            ),
            TextButton(
              onPressed: () {
                viewModel.deleteClothing(id);
                Navigator.pop(dialogContext);

                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('Clothing deleted'),
                  ),
                );
              },
              child: const Text(
                'Delete',
                style: TextStyle(color: Colors.red),
              ),
            ),
          ],
        );
      },
    );
  }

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
                category: category,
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
                      child: Stack(
                        fit: StackFit.expand,
                        children: [
                          Image.network(
                            item.imagePath,
                            width: double.infinity,
                            fit: BoxFit.cover,
                            errorBuilder:
                                (context, error, stackTrace) {
                              return const Center(
                                child: Icon(Icons.broken_image),
                              );
                            },
                          ),

                          // Edit icon
                          Positioned(
                            top: 8,
                            left: 8,
                            child: CircleAvatar(
                              backgroundColor: Colors.white,
                              child: IconButton(
                                icon: const Icon(
                                  Icons.edit_outlined,
                                  color: Colors.blue,
                                ),
                                onPressed: () {
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (context) =>
                                          EditClothingScreen(
                                            item: item,
                                            viewModel: viewModel,
                                          ),
                                    ),
                                  );
                                },
                              ),
                            ),
                          ),

                          // Delete icon
                          Positioned(
                            top: 8,
                            right: 8,
                            child: CircleAvatar(
                              backgroundColor: Colors.white,
                              child: IconButton(
                                icon: const Icon(
                                  Icons.delete_outline,
                                  color: Colors.red,
                                ),
                                onPressed: () {
                                  showDeleteDialog(
                                    context,
                                    item.id,
                                    item.name,
                                  );
                                },
                              ),
                            ),
                          ),
                        ],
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