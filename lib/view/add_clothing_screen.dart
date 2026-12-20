import 'dart:typed_data';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import '../model/clothing_item.dart';
import '../viewmodel/clothing_viewmodel.dart';
import '../repo/image_repo_impl.dart';

class AddClothingScreen extends StatefulWidget {
  final ClothingViewModel viewModel;

  const AddClothingScreen({
    super.key,
    required this.viewModel,
  });

  @override
  State<AddClothingScreen> createState() =>
      _AddClothingScreenState();
}

class _AddClothingScreenState
    extends State<AddClothingScreen> {
  final nameController = TextEditingController();
  final colorController = TextEditingController();
  final brandController = TextEditingController();

  final ImagePicker picker = ImagePicker();
  final ImageRepoImpl imageRepo = ImageRepoImpl();

  Uint8List? imageBytes;
  XFile? selectedImage;

  bool isUploading = false;
  String selectedCategory = 'T-Shirt';

  final categories = [
    'T-Shirt',
    'Shirt',
    'Hoodie',
    'Sweater',
    'Pants',
    'Jeans',
    'Shorts',
    'Shoes',
    'Other',
  ];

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
        SnackBar(content: Text('Image selection failed: $e')),
      );
    }
  }

  void showImageOptions() {
    showModalBottomSheet(
      context: context,
      builder: (context) {
        return SafeArea(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              ListTile(
                leading: const Icon(Icons.camera_alt),
                title: const Text('Take Photo'),
                onTap: () {
                  Navigator.pop(context);
                  pickImage(ImageSource.camera);
                },
              ),
              ListTile(
                leading: const Icon(Icons.photo_library),
                title: const Text('Choose from Gallery'),
                onTap: () {
                  Navigator.pop(context);
                  pickImage(ImageSource.gallery);
                },
              ),
            ],
          ),
        );
      },
    );
  }

  Future<void> saveClothing() async {
    if (nameController.text.trim().isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Please enter clothing name'),
        ),
      );
      return;
    }

    if (selectedImage == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Please select a photo'),
        ),
      );
      return;
    }

    setState(() {
      isUploading = true;
    });

    try {
      final imageUrl = await imageRepo.uploadImage(
        selectedImage!.path,
      );

      if (!mounted) return;

      final clothing = ClothingItem(
        id: DateTime.now().microsecondsSinceEpoch.toString(),
        name: nameController.text.trim(),
        category: selectedCategory,
        color: colorController.text.trim(),
        brand: brandController.text.trim(),
        imagePath: imageUrl,
      );

      widget.viewModel.addClothing(clothing);

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Clothing saved successfully!'),
        ),
      );

      Navigator.pop(context);
    } catch (e) {
      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Upload failed: $e')),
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
        title: const Text(
          'Add Clothing',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        backgroundColor: const Color(0xFFF8F5F0),
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Add a new piece',
              style: TextStyle(
                fontSize: 25,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 8),
            const Text(
              'Add your clothes to your digital wardrobe.',
              style: TextStyle(color: Colors.grey),
            ),
            const SizedBox(height: 25),

            GestureDetector(
              onTap: isUploading ? null : showImageOptions,
              child: Container(
                height: 190,
                width: double.infinity,
                clipBehavior: Clip.antiAlias,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(18),
                  border: Border.all(
                    color: Colors.grey.shade300,
                  ),
                ),
                child: imageBytes != null
                    ? Image.memory(
                  imageBytes!,
                  fit: BoxFit.contain,
                )
                    : const Column(
                  mainAxisAlignment:
                  MainAxisAlignment.center,
                  children: [
                    Icon(
                      Icons.add_a_photo_outlined,
                      size: 45,
                      color: Colors.brown,
                    ),
                    SizedBox(height: 12),
                    Text(
                      'Add Clothing Photo',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(height: 5),
                    Text(
                      'Gallery or Camera',
                      style: TextStyle(
                        color: Colors.grey,
                      ),
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 25),
            const Text('Clothing Name'),
            const SizedBox(height: 8),
            TextField(
              controller: nameController,
              decoration: _inputDecoration(
                'e.g. Black Oversized T-Shirt',
              ),
            ),

            const SizedBox(height: 18),
            const Text('Category'),
            const SizedBox(height: 8),
            DropdownButtonFormField<String>(
              value: selectedCategory,
              decoration: _inputDecoration('Select category'),
              items: categories.map((category) {
                return DropdownMenuItem(
                  value: category,
                  child: Text(category),
                );
              }).toList(),
              onChanged: (value) {
                if (value != null) {
                  setState(() {
                    selectedCategory = value;
                  });
                }
              },
            ),

            const SizedBox(height: 18),
            const Text('Color'),
            const SizedBox(height: 8),
            TextField(
              controller: colorController,
              decoration: _inputDecoration('e.g. Black'),
            ),

            const SizedBox(height: 18),
            const Text('Brand'),
            const SizedBox(height: 8),
            TextField(
              controller: brandController,
              decoration: _inputDecoration('e.g. Nike'),
            ),

            const SizedBox(height: 30),
            SizedBox(
              width: double.infinity,
              height: 55,
              child: ElevatedButton(
                onPressed: isUploading ? null : saveClothing,
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.black,
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14),
                  ),
                ),
                child: isUploading
                    ? const CircularProgressIndicator()
                    : const Text(
                  'Save Clothing',
                  style: TextStyle(fontSize: 16),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  InputDecoration _inputDecoration(String hint) {
    return InputDecoration(
      hintText: hint,
      filled: true,
      fillColor: Colors.white,
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide.none,
      ),
    );
  }
}