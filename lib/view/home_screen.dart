import 'package:flutter/material.dart';
import 'add_clothing_screen.dart';
import 'wardrobe_screen.dart';
import 'all_categories_screen.dart';
import '../viewmodel/clothing_viewmodel.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final ClothingViewModel clothingViewModel = ClothingViewModel();
  final ScrollController scrollController = ScrollController();

  final Color background = const Color(0xFFFCEBDD);
  final Color card = const Color(0xFFFDF0E4);
  final Color dark = const Color(0xFF342A23);
  final Color gold = const Color(0xFFE0A263);

  int selectedIndex = 0;

  // LOAD CLOTHING FROM FIRESTORE
  @override
  void initState() {
    super.initState();
    loadClothing();
  }

  Future<void> loadClothing() async {
    try {
      await clothingViewModel.loadClothing();
    } catch (e) {
      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Failed to load clothing: $e'),
          backgroundColor: Colors.red,
        ),
      );
    }
  }

  // OPEN WARDROBE
  void openWardrobe() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => WardrobeScreen(
          viewModel: clothingViewModel,
        ),
      ),
    );
  }

  // OPEN SELECTED CATEGORY
  void openCategory(String category) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => WardrobeScreen(
          viewModel: clothingViewModel,
          category: category,
        ),
      ),
    );
  }

  // OPEN ALL CATEGORIES
  void openAllCategories() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => AllCategoriesScreen(
          viewModel: clothingViewModel,
        ),
      ),
    );
  }

  // ADD CLOTHING
  void addClothing() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => AddClothingScreen(
          viewModel: clothingViewModel,
        ),
      ),
    );
  }

  // COMING SOON MESSAGE
  void showComingSoon(String feature) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('$feature is coming soon!'),
        backgroundColor: dark,
      ),
    );
  }

  // HERO SECTION
  Widget heroSection() {
    return AspectRatio(
      aspectRatio: 853 / 770,
      child: LayoutBuilder(
        builder: (context, box) {
          final scale = box.maxWidth / 853;

          return Stack(
            fit: StackFit.expand,
            children: [
              Image.asset(
                'assets/images/hero.jpg',
                fit: BoxFit.cover,
              ),
              Positioned(
                left: 41 * scale,
                top: 678 * scale,
                width: 286 * scale,
                height: 60 * scale,
                child: Material(
                  color: Colors.transparent,
                  child: InkWell(
                    borderRadius: BorderRadius.circular(40),
                    onTap: openWardrobe,
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }

  // STATISTICS CARD
  Widget statisticsCard() {
    final divider = Container(
      height: 34,
      width: 1,
      color: const Color(0xFFD9C8B8),
    );

    return ListenableBuilder(
      listenable: clothingViewModel,
      builder: (context, child) {
        return Container(
          padding: const EdgeInsets.symmetric(
            vertical: 8,
            horizontal: 8,
          ),
          decoration: BoxDecoration(
            color: card,
            borderRadius: BorderRadius.circular(22),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.09),
                blurRadius: 15,
                offset: const Offset(0, 5),
              ),
            ],
          ),
          child: Row(
            children: [
              Expanded(
                child: statisticItem(
                  clothingViewModel.clothingItems.length.toString(),
                  'Items',
                  Icons.checkroom,
                ),
              ),
              divider,
              Expanded(
                child: statisticItem(
                  '0',
                  'Favorites',
                  Icons.favorite,
                ),
              ),
              divider,
              Expanded(
                child: statisticItem(
                  'Your Style',
                  'Minimalist',
                  Icons.star,
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget statisticItem(
      String value,
      String label,
      IconData icon,
      ) {
    return FittedBox(
      fit: BoxFit.scaleDown,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 6),
        child: Row(
          children: [
            Icon(icon, color: dark, size: 26),
            const SizedBox(width: 10),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  value,
                  style: TextStyle(
                    fontFamily: 'serif',
                    color: dark,
                    fontSize: 15,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Text(
                  label,
                  style: TextStyle(
                    fontFamily: 'serif',
                    color: dark,
                    fontSize: 11,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  // CATEGORY CARD
  Widget categoryCard(String title, String image) {
    return GestureDetector(
      onTap: () => openCategory(title),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(14),
        child: Stack(
          fit: StackFit.expand,
          children: [
            Image.asset(
              'assets/images/$image',
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) => Container(
                color: const Color(0xFFB89F8A),
                child: const Icon(
                  Icons.checkroom_outlined,
                  size: 38,
                ),
              ),
            ),
            DecoratedBox(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.center,
                  end: Alignment.bottomCenter,
                  colors: [
                    Colors.transparent,
                    Colors.black.withValues(alpha: 0.55),
                  ],
                ),
              ),
            ),
            Positioned(
              left: 4,
              right: 4,
              bottom: 8,
              child: Text(
                title,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontFamily: 'serif',
                  color: Colors.white,
                  fontSize: 13,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // CATEGORY SECTION
  Widget categoriesSection() {
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              'Categories',
              style: TextStyle(
                fontFamily: 'serif',
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: dark,
              ),
            ),

            // SEE ALL BUTTON
            TextButton(
              onPressed: openAllCategories,
              style: TextButton.styleFrom(
                foregroundColor: dark,
              ),
              child: const Text('See All  →'),
            ),
          ],
        ),
        const SizedBox(height: 4),
        AspectRatio(
          aspectRatio: 801 / 220,
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Expanded(
                child: categoryCard('T-Shirts', 'tshirt.jpg'),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: categoryCard('Pants', 'pants.jpg'),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: categoryCard('Jackets', 'jackets.jpg'),
              ),
            ],
          ),
        ),
        const SizedBox(height: 8),
        AspectRatio(
          aspectRatio: 801 / 207,
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Expanded(
                flex: 363,
                child: categoryCard('Footwear', 'footwear.jpg'),
              ),
              const SizedBox(width: 8),
              Expanded(
                flex: 424,
                child: categoryCard(
                  'Accessories',
                  'accessories.jpg',
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  // INSPIRATION BANNER
  Widget inspirationBanner() {
    return GestureDetector(
      onTap: openWardrobe,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(16),
        child: AspectRatio(
          aspectRatio: 801 / 202,
          child: Image.asset(
            'assets/images/inspiration.jpg',
            fit: BoxFit.cover,
            errorBuilder: (context, error, stackTrace) =>
                Container(color: const Color(0xFF80695A)),
          ),
        ),
      ),
    );
  }

  // BOTTOM NAVIGATION
  Widget bottomNavigation() {
    return Container(
      decoration: BoxDecoration(
        color: card,
        borderRadius: const BorderRadius.vertical(
          top: Radius.circular(24),
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.08),
            blurRadius: 12,
            offset: const Offset(0, -3),
          ),
        ],
      ),
      child: SafeArea(
        top: false,
        child: Row(
          children: [
            bottomNavItem(Icons.home, 'Home', 0),
            bottomNavItem(Icons.checkroom_outlined, 'Wardrobe', 1),
            bottomNavItem(Icons.bar_chart, 'Stats', 2),
            bottomNavItem(Icons.settings_outlined, 'Settings', 3),
          ],
        ),
      ),
    );
  }

  Widget bottomNavItem(
      IconData icon,
      String label,
      int index,
      ) {
    final bool isSelected = selectedIndex == index;

    return Expanded(
      child: InkWell(
        onTap: () {
          if (index == 0) {
            setState(() => selectedIndex = 0);

            if (scrollController.hasClients) {
              scrollController.animateTo(
                0,
                duration: const Duration(milliseconds: 350),
                curve: Curves.easeInOut,
              );
            }
          } else if (index == 1) {
            openWardrobe();
          } else if (index == 2) {
            showComingSoon('Statistics');
          } else {
            showComingSoon('Settings');
          }
        },
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 8),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(icon, size: 25, color: dark),
              const SizedBox(height: 3),
              Text(
                label,
                style: TextStyle(
                  fontSize: 11,
                  color: isSelected ? gold : dark,
                ),
              ),
              const SizedBox(height: 3),
              Container(
                width: 45,
                height: 2,
                color: isSelected ? gold : Colors.transparent,
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  void dispose() {
    scrollController.dispose();
    clothingViewModel.dispose();
    super.dispose();
  }

  // MAIN HOME SCREEN
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: background,
      body: ListView(
        key: const PageStorageKey('vesti_home_scroll'),
        controller: scrollController,
        padding: EdgeInsets.zero,
        children: [
          Stack(
            children: [
              Padding(
                padding: const EdgeInsets.only(bottom: 40),
                child: heroSection(),
              ),
              Positioned(
                left: 12,
                right: 12,
                bottom: 0,
                child: statisticsCard(),
              ),
            ],
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(12, 8, 12, 20),
            child: Column(
              children: [
                categoriesSection(),
                const SizedBox(height: 14),
                inspirationBanner(),
              ],
            ),
          ),
        ],
      ),
      bottomNavigationBar: bottomNavigation(),
    );
  }
}