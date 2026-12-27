import 'package:flutter/material.dart';
import '../model/clothing_item.dart';
import '../viewmodel/clothing_viewmodel.dart';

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

  void updateClothing() {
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

    ClothingItem updatedItem = ClothingItem(
      id: widget.item.id,
      name: nameController.text.trim(),
      category: selectedCategory,
      color: colorController.text.trim(),
      brand: brandController.text.trim(),
      imagePath: widget.item.imagePath,
    );

    widget.viewModel.updateClothing(updatedItem);

    Navigator.pop(context);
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
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,

          children: [

            ClipRRect(
              borderRadius: BorderRadius.circular(15),

              child: Image.network(
                widget.item.imagePath,
                height: 220,
                width: double.infinity,
                fit: BoxFit.cover,
              ),
            ),

            const SizedBox(height: 25),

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

            DropdownButtonFormField<String>(
              value: selectedCategory,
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

              onChanged: (value) {
                setState(() {
                  selectedCategory = value!;
                });
              },
            ),

            const SizedBox(height: 15),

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

            SizedBox(
              width: double.infinity,
              height: 50,

              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.black,
                  foregroundColor: Colors.white,
                ),

                onPressed: updateClothing,

                child: const Text('Update Clothing'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}