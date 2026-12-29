
import 'dart:typed_data';
import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:cloud_functions/cloud_functions.dart';

import '../model/clothing_item.dart';
import '../viewmodel/clothing_viewmodel.dart';
import '../repo/image_repo_impl.dart';

class AddClothingScreen extends StatefulWidget {
  final ClothingViewModel viewModel;
  final String? category;

  const AddClothingScreen({
    super.key,
    required this.viewModel,
    this.category,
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
  bool isAnalyzing = false;

  String selectedCategory = 'T-Shirts';

  final categories = [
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

    if (widget.category != null &&
        categories.contains(widget.category)) {
      selectedCategory = widget.category!;
    }
  }

  // SELECT IMAGE
  Future<void> pickImage(ImageSource source) async {
    try {
      final image = await picker.pickImage(
        source: source,
        imageQuality: 75,
        maxWidth: 1024,
        maxHeight: 1024,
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

  // IDENTIFY CLOTHING USING GROQ AI
  Future<void> analyzeClothing() async {
    if (selectedImage == null || imageBytes == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Please select a clothing photo first'),
        ),
      );
      return;
    }

    setState(() {
      isAnalyzing = true;
    });

    try {
      String mimeType =
          selectedImage!.mimeType ?? 'image/jpeg';

      if (![
        'image/jpeg',
        'image/png',
        'image/webp',
      ].contains(mimeType)) {
        throw Exception(
          'Please select a JPG, PNG or WEBP image.',
        );
      }

      final base64Image = base64Encode(imageBytes!);

      final imageData =
          'data:$mimeType;base64,$base64Image';

      if (imageData.length > 4000000) {
        throw Exception(
          'Image is too large. Please select another photo.',
        );
      }

      final callable = FirebaseFunctions.instance
          .httpsCallable('analyzeClothing');

      final result = await callable.call({
        'image': imageData,
      });

      final data = Map<String, dynamic>.from(result.data);

      if (!mounted) return;

      setState(() {
        nameController.text =
            data['name']?.toString() ?? '';

        colorController.text =
            data['color']?.toString() ?? '';

        final category =
        data['category']?.toString();

        if (category != null &&
            categories.contains(category)) {
          selectedCategory = category;
        }
      });

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('AI clothing analysis completed!'),
        ),
      );
    } on FirebaseFunctionsException catch (e) {
      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            'AI analysis failed: ${e.message}',
          ),
          backgroundColor: Colors.red,
        ),
      );
    } catch (e) {
      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('AI analysis failed: $e'),
          backgroundColor: Colors.red,
        ),
      );
    } finally {
      if (mounted) {
        setState(() {
          isAnalyzing = false;
        });
      }
    }
  }

  // SAVE CLOTHING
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
      // Upload image to Cloudinary
      final imageUrl = await imageRepo.uploadImage(
        selectedImage!.path,
      );

      if (!mounted) return;

      // Create clothing item
      final clothing = ClothingItem(
        id: DateTime.now()
            .microsecondsSinceEpoch
            .toString(),
        name: nameController.text.trim(),
        category: selectedCategory,
        color: colorController.text.trim(),
        brand: brandController.text.trim(),
        imagePath: imageUrl,
      );

      // Save clothing to Firestore
      await widget.viewModel.addClothing(clothing);

      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Clothing saved successfully!'),
        ),
      );

      Navigator.pop(context);
    } catch (e) {
      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Save failed: $e'),
          backgroundColor: Colors.red,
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
        title: const Text(
          'Add Clothing',
          style: TextStyle(
            fontWeight: FontWeight.bold,
          ),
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
              style: TextStyle(
                color: Colors.grey,
              ),
            ),

            const SizedBox(height: 25),

            // Clothing image preview
            Container(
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
                    'Camera or Gallery',
                    style: TextStyle(
                      color: Colors.grey,
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 12),

            // Camera and Gallery buttons
            Row(
              children: [
                Expanded(
                  child: OutlinedButton.icon(
                    onPressed: isUploading || isAnalyzing
                        ? null
                        : () => pickImage(
                      ImageSource.camera,
                    ),
                    icon: const Icon(
                      Icons.camera_alt_outlined,
                    ),
                    label: const Text('Camera'),
                    style: OutlinedButton.styleFrom(
                      foregroundColor: Colors.black,
                      padding: const EdgeInsets.symmetric(
                        vertical: 14,
                      ),
                    ),
                  ),
                ),

                const SizedBox(width: 12),

                Expanded(
                  child: OutlinedButton.icon(
                    onPressed: isUploading || isAnalyzing
                        ? null
                        : () => pickImage(
                      ImageSource.gallery,
                    ),
                    icon: const Icon(
                      Icons.photo_library_outlined,
                    ),
                    label: const Text('Gallery'),
                    style: OutlinedButton.styleFrom(
                      foregroundColor: Colors.black,
                      padding: const EdgeInsets.symmetric(
                        vertical: 14,
                      ),
                    ),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 15),

            // AI Identification Button
            SizedBox(
              width: double.infinity,
              height: 52,
              child: ElevatedButton.icon(
                onPressed: selectedImage == null ||
                    isUploading ||
                    isAnalyzing
                    ? null
                    : analyzeClothing,
                icon: isAnalyzing
                    ? const SizedBox(
                  width: 20,
                  height: 20,
                  child: CircularProgressIndicator(
                    strokeWidth: 2,
                    color: Colors.white,
                  ),
                )
                    : const Icon(Icons.auto_awesome),
                label: Text(
                  isAnalyzing
                      ? 'Analyzing Clothing...'
                      : 'Identify Clothing with AI',
                ),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.brown,
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14),
                  ),
                ),
              ),
            ),

            const SizedBox(height: 25),

            // Clothing Name
            const Text('Clothing Name'),

            const SizedBox(height: 8),

            TextField(
              controller: nameController,
              decoration: _inputDecoration(
                'e.g. Black Oversized T-Shirt',
              ),
            ),

            const SizedBox(height: 18),

            // Category
            const Text('Category'),

            const SizedBox(height: 8),

            DropdownButtonFormField<String>(
              value: selectedCategory,
              isExpanded: true,
              decoration: _inputDecoration(
                'Select category',
              ),
              items: categories.map((category) {
                return DropdownMenuItem<String>(
                  value: category,
                  child: Text(category),
                );
              }).toList(),
              onChanged: isUploading || isAnalyzing
                  ? null
                  : (value) {
                if (value != null) {
                  setState(() {
                    selectedCategory = value;
                  });
                }
              },
            ),

            const SizedBox(height: 18),

            // Color
            const Text('Color'),

            const SizedBox(height: 8),

            TextField(
              controller: colorController,
              decoration: _inputDecoration(
                'e.g. Black',
              ),
            ),

            const SizedBox(height: 18),

            // Brand
            const Text('Brand'),

            const SizedBox(height: 8),

            TextField(
              controller: brandController,
              decoration: _inputDecoration(
                'e.g. Nike',
              ),
            ),

            const SizedBox(height: 30),

            // Save Clothing Button
            SizedBox(
              width: double.infinity,
              height: 55,
              child: ElevatedButton(
                onPressed: isUploading || isAnalyzing
                    ? null
                    : saveClothing,
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.black,
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14),
                  ),
                ),
                child: isUploading
                    ? const CircularProgressIndicator(
                  color: Colors.white,
                )
                    : const Text(
                  'Save Clothing',
                  style: TextStyle(
                    fontSize: 16,
                  ),
                ),
              ),
            ),

            const SizedBox(height: 20),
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
