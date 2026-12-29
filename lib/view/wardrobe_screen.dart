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
      BuildContext context,
      String id,
      String name,
      ) {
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
        title: Text(
          category ?? 'My Wardrobe',
          style: const TextStyle(
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
        backgroundColor: const Color(0xFFF8F5F0),
        elevation: 0,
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

          // Empty wardrobe
          if (clothes.isEmpty) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(
                    Icons.checkroom_outlined,
                    size: 70,
                    color: Colors.grey,
                  ),

                  const SizedBox(height: 15),

                  Text(
                    category == null
                        ? 'Your wardrobe is empty'
                        : 'No $category added yet',
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w500,
                    ),
                  ),

                  const SizedBox(height: 8),

                  const Text(
                    'Add clothing to get started',
                    style: TextStyle(
                      color: Colors.grey,
                    ),
                  ),
                ],
              ),
            );
          }

          // Clothing Grid
          return GridView.builder(
            padding: const EdgeInsets.fromLTRB(
              16, 16, 16, 90,
            ),

            gridDelegate:
            const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              crossAxisSpacing: 12,
              mainAxisSpacing: 12,
              childAspectRatio: 0.65,
            ),

            itemCount: clothes.length,

            itemBuilder: (context, index) {
              final item = clothes[index];

              return Card(
                color: Colors.white,
                elevation: 2,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
                clipBehavior: Clip.antiAlias,

                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [

                    // Clothing Image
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
                                child: Icon(
                                  Icons.broken_image,
                                  size: 40,
                                ),
                              );
                            },
                          ),

                          // Edit Button
                          Positioned(
                            top: 8,
                            left: 8,
                            child: CircleAvatar(
                              radius: 18,
                              backgroundColor: Colors.white,
                              child: IconButton(
                                padding: EdgeInsets.zero,
                                icon: const Icon(
                                  Icons.edit_outlined,
                                  color: Colors.blue,
                                  size: 19,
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

                          // Delete Button
                          Positioned(
                            top: 8,
                            right: 8,
                            child: CircleAvatar(
                              radius: 18,
                              backgroundColor: Colors.white,
                              child: IconButton(
                                padding: EdgeInsets.zero,
                                icon: const Icon(
                                  Icons.delete_outline,
                                  color: Colors.red,
                                  size: 20,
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

                    // Clothing Details
                    Padding(
                      padding: const EdgeInsets.all(10),
                      child: Column(
                        crossAxisAlignment:
                        CrossAxisAlignment.start,
                        children: [
                          Text(
                            item.name,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 16,
                            ),
                          ),

                          const SizedBox(height: 4),

                          Text(
                            item.category,
                            style: const TextStyle(
                              color: Colors.grey,
                              fontSize: 13,
                            ),
                          ),

                          if (item.color.isNotEmpty)
                            Text(
                              'Color: ${item.color}',
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: const TextStyle(
                                fontSize: 12,
                              ),
                            ),

                          if (item.brand.isNotEmpty)
                            Text(
                              'Brand: ${item.brand}',
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: const TextStyle(
                                fontSize: 12,
                              ),
                            ),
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