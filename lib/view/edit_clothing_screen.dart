import 'dart:typed_data';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import '../model/clothing_item.dart';
import '../viewmodel/clothing_viewmodel.dart';
import '../repo/image_repo_impl.dart';

class EditClothingScreen extends StatefulWidget {
  final ClothingItem item;
  final ClothingViewModel viewModel;

  const EditClothingScreen({
    super.key,
    required this.item,
    required this.viewModel,
  });

  @override
  State<EditClothingScreen> createState() =>
      _EditClothingScreenState();
}

class _EditClothingScreenState
    extends State<EditClothingScreen> {
  late TextEditingController nameController;
  late TextEditingController colorController;
  late TextEditingController brandController;

  late String selectedCategory;

  final ImagePicker picker = ImagePicker();
  final ImageRepoImpl imageRepo = ImageRepoImpl();

  Uint8List? imageBytes;
  XFile? selectedImage;

  bool isUploading = false;

  final List<String> categories = [
    'T-Shirts',
    'Shirts',
    'Pants',
    'Jackets',
    'Hoodies',
    'Pullovers',
    'Shorts',
    'Skirts',
    'Dresses & One-Piece',
    'Sets & Co-ords',
    'Footwear',
    'Accessories',
    'Activewear',
  ];

  @override
  void initState() {
    super.initState();

    nameController = TextEditingController(
      text: widget.item.name,
    );

    colorController = TextEditingController(
      text: widget.item.color,
    );

    brandController = TextEditingController(
      text: widget.item.brand,
    );

    selectedCategory = widget.item.category;
  }

  // Pick a new clothing photo
  Future<void> pickImage(ImageSource source) async {
    try {
      final image = await picker.pickImage(
        source: source,
        imageQuality: 80,
      );

      if (image != null) {
        final bytes = await image.readAsBytes();

        if (!mounted) return;

        setState(() {
          selectedImage = image;
          imageBytes = bytes;
        });
      }
    } catch (e) {
      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Image selection failed: $e'),
        ),
      );
    }
  }

  // Update clothing details
  Future<void> updateClothing() async {
    if (nameController.text.trim().isEmpty ||
        colorController.text.trim().isEmpty ||
        brandController.text.trim().isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Please fill all fields'),
        ),
      );

      return;
    }

    setState(() {
      isUploading = true;
    });

    try {
      String imageUrl = widget.item.imagePath;

      // Upload only if a new photo is selected
      if (selectedImage != null) {
        imageUrl = await imageRepo.uploadImage(
          selectedImage!.path,
        );
      }

      if (!mounted) return;

      ClothingItem updatedItem = ClothingItem(
        id: widget.item.id,
        name: nameController.text.trim(),
        category: selectedCategory,
        color: colorController.text.trim(),
        brand: brandController.text.trim(),
        imagePath: imageUrl,
      );

      widget.viewModel.updateClothing(updatedItem);

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Clothing updated successfully!'),
        ),
      );

      Navigator.pop(context);
    } catch (e) {
      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Update failed: $e'),
        ),
      );
    } finally {
      if (mounted) {
        setState(() {
          isUploading = false;
        });
      }
    }
  }

  @override
  void dispose() {
    nameController.dispose();
    colorController.dispose();
    brandController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F5F0),

      appBar: AppBar(
        backgroundColor: const Color(0xFFF8F5F0),
        title: const Text('Edit Clothing'),
        elevation: 0,
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,

          children: [
            // Clothing image preview
            ClipRRect(
              borderRadius: BorderRadius.circular(15),

              child: imageBytes != null
                  ? Image.memory(
                imageBytes!,
                height: 220,
                width: double.infinity,
                fit: BoxFit.cover,
              )
                  : Image.network(
                widget.item.imagePath,
                height: 220,
                width: double.infinity,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) {
                  return const SizedBox(
                    height: 220,
                    child: Center(
                      child: Icon(
                        Icons.broken_image,
                        size: 50,
                      ),
                    ),
                  );
                },
              ),
            ),

            const SizedBox(height: 12),

            // Camera and Gallery buttons
            Row(
              children: [
                Expanded(
                  child: OutlinedButton.icon(
                    onPressed: isUploading
                        ? null
                        : () => pickImage(
                      ImageSource.camera,
                    ),
                    icon: const Icon(
                      Icons.camera_alt_outlined,
                    ),
                    label: const Text('Camera'),
                  ),
                ),

                const SizedBox(width: 12),

                Expanded(
                  child: OutlinedButton.icon(
                    onPressed: isUploading
                        ? null
                        : () => pickImage(
                      ImageSource.gallery,
                    ),
                    icon: const Icon(
                      Icons.photo_library_outlined,
                    ),
                    label: const Text('Gallery'),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 25),

            // Clothing Name
            TextField(
              controller: nameController,
              decoration: const InputDecoration(
                labelText: 'Clothing Name',
                border: OutlineInputBorder(),
                filled: true,
                fillColor: Colors.white,
              ),
            ),

            const SizedBox(height: 15),

            // Category
            DropdownButtonFormField<String>(
              value: selectedCategory,
              isExpanded: true,
              decoration: const InputDecoration(
                labelText: 'Category',
                border: OutlineInputBorder(),
                filled: true,
                fillColor: Colors.white,
              ),

              items: categories.map((category) {
                return DropdownMenuItem<String>(
                  value: category,
                  child: Text(category),
                );
              }).toList(),

              onChanged: isUploading
                  ? null
                  : (value) {
                if (value != null) {
                  setState(() {
                    selectedCategory = value;
                  });
                }
              },
            ),

            const SizedBox(height: 15),

            // Color
            TextField(
              controller: colorController,
              decoration: const InputDecoration(
                labelText: 'Color',
                border: OutlineInputBorder(),
                filled: true,
                fillColor: Colors.white,
              ),
            ),

            const SizedBox(height: 15),

            // Brand
            TextField(
              controller: brandController,
              decoration: const InputDecoration(
                labelText: 'Brand',
                border: OutlineInputBorder(),
                filled: true,
                fillColor: Colors.white,
              ),
            ),

            const SizedBox(height: 25),

            // Update Clothing Button
            SizedBox(
              width: double.infinity,
              height: 50,

              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.black,
                  foregroundColor: Colors.white,
                ),

                onPressed: isUploading
                    ? null
                    : updateClothing,

                child: isUploading
                    ? const CircularProgressIndicator(
                  color: Colors.white,
                )
                    : const Text('Update Clothing'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}