import 'package:flutter/material.dart';
import 'package:flutter/gestures.dart';
import '../viewmodel/clothing_viewmodel.dart';
import 'wardrobe_screen.dart';

class AllCategoriesScreen extends StatelessWidget {
  final ClothingViewModel viewModel;

  const AllCategoriesScreen({
    super.key,
    required this.viewModel,
  });

  final Color background = const Color(0xFFFCEBDD);
  final Color card = const Color(0xFFFDF0E4);
  final Color dark = const Color(0xFF342A23);

  @override
  Widget build(BuildContext context) {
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

    return Scaffold(
      backgroundColor: background,
      appBar: AppBar(
        backgroundColor: background,
        foregroundColor: dark,
        elevation: 0,
        title: Text(
          'All Categories',
          style: TextStyle(
            fontFamily: 'serif',
            fontWeight: FontWeight.bold,
            color: dark,
          ),
        ),
      ),
      body: ScrollConfiguration(
        behavior: ScrollConfiguration.of(context).copyWith(
          dragDevices: {
            PointerDeviceKind.touch,
            PointerDeviceKind.mouse,
            PointerDeviceKind.trackpad,
          },
        ),
        child: GridView.builder(
          primary: false,
          padding: const EdgeInsets.fromLTRB(16, 16, 16, 30),
          physics: const AlwaysScrollableScrollPhysics(),
          gridDelegate:
          const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            crossAxisSpacing: 12,
            mainAxisSpacing: 12,
            childAspectRatio: 1.2,
          ),
          itemCount: categories.length,
          itemBuilder: (context, index) {
            return InkWell(
              borderRadius: BorderRadius.circular(16),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => WardrobeScreen(
                      viewModel: viewModel,
                      category: categories[index],
                    ),
                  ),
                );
              },
              child: Container(
                decoration: BoxDecoration(
                  color: card,
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Center(
                  child: Text(
                    categories[index],
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontFamily: 'serif',
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: dark,
                    ),
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}