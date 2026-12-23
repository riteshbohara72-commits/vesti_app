
import 'package:flutter/material.dart';
import 'add_clothing_screen.dart';
import 'wardrobe_screen.dart';
import '../viewmodel/clothing_viewmodel.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final ClothingViewModel clothingViewModel = ClothingViewModel();

  final Color background = const Color(0xFFF5F1E9);
  final Color dark = const Color(0xFF20201E);
  final Color gold = const Color(0xFFC4A46C);

  // HERO SECTION
  Widget heroSection() {
    return Container(
      height: 650,
      width: double.infinity,
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            Color(0xFFD8C4AD),
            Color(0xFFB49B80),
            Color(0xFF514236),
          ],
        ),
      ),
      child: Stack(
        children: [
          Positioned.fill(
            child: Image.asset(
              'assets/images/hero.jpg',
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) {
                return Container(
                  color: const Color(0xFFB49B80),
                );
              },
            ),
          ),

          // Dark gradient for readable text
          Positioned.fill(
            child: DecoratedBox(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    Colors.transparent,
                    Colors.black.withOpacity(0.55),
                  ],
                ),
              ),
            ),
          ),

          Padding(
            padding: const EdgeInsets.fromLTRB(22, 35, 22, 25),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Header
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'VESTI',
                          style: TextStyle(
                            fontFamily: 'serif',
                            fontSize: 48,
                            fontWeight: FontWeight.bold,
                            letterSpacing: 3,
                            color: dark,
                          ),
                        ),
                        const Text(
                          'D I G I T A L  W A R D R O B E',
                          style: TextStyle(
                            fontSize: 10,
                            fontWeight: FontWeight.w600,
                            color: Colors.black,
                          ),
                        ),
                        const SizedBox(height: 12),
                        Container(
                          height: 2,
                          width: 85,
                          color: dark,
                        ),
                      ],
                    ),
                    CircleAvatar(
                      radius: 29,
                      backgroundColor: dark,
                      child: const Icon(
                        Icons.person_outline,
                        color: Colors.white,
                        size: 32,
                      ),
                    ),
                  ],
                ),

                const Spacer(),

                // Main heading
                RichText(
                  text: TextSpan(
                    style: const TextStyle(
                      fontFamily: 'serif',
                      fontSize: 36,
                      height: 1.15,
                      color: Colors.white,
                    ),
                    children: [
                      const TextSpan(
                        text: 'Your Style.\nYour ',
                      ),
                      TextSpan(
                        text: 'Collection.',
                        style: TextStyle(
                          color: gold,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 18),

                const Text(
                  'Organize your wardrobe\nand build your signature look.',
                  style: TextStyle(
                    fontSize: 16,
                    height: 1.5,
                    color: Colors.white,
                  ),
                ),

                const SizedBox(height: 22),

                OutlinedButton.icon(
                  onPressed: openWardrobe,
                  icon: const Icon(Icons.arrow_forward),
                  label: const Text('Explore Wardrobe'),
                  style: OutlinedButton.styleFrom(
                    foregroundColor: gold,
                    side: BorderSide(
                      color: gold,
                      width: 2,
                    ),
                    padding: const EdgeInsets.symmetric(
                      horizontal: 22,
                      vertical: 15,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(30),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // STATISTICS CARD
  Widget statisticsCard() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 5),
      padding: const EdgeInsets.symmetric(
        vertical: 22,
        horizontal: 12,
      ),
      decoration: BoxDecoration(
        color: const Color(0xFFFFFCF6),
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.08),
            blurRadius: 15,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Row(
        children: [
          Expanded(
            child: statisticItem(
              '0',
              'ITEMS',
              Icons.checkroom_outlined,
            ),
          ),
          Container(
            height: 45,
            width: 1,
            color: const Color(0xFFE0D8C9),
          ),
          Expanded(
            child: statisticItem(
              '0',
              'FAVORITES',
              Icons.favorite_border,
            ),
          ),
          Container(
            height: 45,
            width: 1,
            color: const Color(0xFFE0D8C9),
          ),
          Expanded(
            child: statisticItem(
              'YOUR',
              'STYLE',
              Icons.auto_awesome_outlined,
            ),
          ),
        ],
      ),
    );
  }

  // INDIVIDUAL STATISTIC ITEM
  Widget statisticItem(
      String value,
      String label,
      IconData icon,
      ) {
    return Column(
      children: [
        Icon(
          icon,
          color: gold,
          size: 22,
        ),
        const SizedBox(height: 8),
        Text(
          value,
          style: TextStyle(
            color: dark,
            fontWeight: FontWeight.bold,
            fontSize: 18,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          label,
          style: TextStyle(
            color: Colors.grey.shade600,
            fontSize: 9,
            letterSpacing: 1.2,
            fontWeight: FontWeight.w600,
          ),
        ),
      ],
    );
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

  @override
  void dispose() {
    clothingViewModel.dispose();
    super.dispose();
  }

  // HOME SCREEN
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: background,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(22),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              heroSection(),

              const SizedBox(height: 20),

              statisticsCard(),

              const SizedBox(height: 30),

              // QUICK ACTIONS
              Text(
                'Quick Actions',
                style: TextStyle(
                  fontFamily: 'serif',
                  fontSize: 25,
                  fontWeight: FontWeight.bold,
                  color: dark,
                ),
              ),

              const SizedBox(height: 16),

              Row(
                children: [
                  Expanded(
                    child: actionCard(
                      icon: Icons.add_a_photo_outlined,
                      title: 'Add Clothing',
                      subtitle: 'New piece',
                      onTap: addClothing,
                    ),
                  ),
                  const SizedBox(width: 14),
                  Expanded(
                    child: actionCard(
                      icon: Icons.checkroom_outlined,
                      title: 'My Wardrobe',
                      subtitle: 'View collection',
                      onTap: openWardrobe,
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 30),

              // STYLE QUOTE
              Center(
                child: Text(
                  '“Style is a way of expressing yourself.”',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontFamily: 'serif',
                    fontStyle: FontStyle.italic,
                    fontSize: 16,
                    color: Colors.grey.shade700,
                  ),
                ),
              ),

              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }

  // QUICK ACTION CARD
  Widget actionCard({
    required IconData icon,
    required String title,
    required String subtitle,
    required VoidCallback onTap,
  }) {
    return Material(
      color: const Color(0xFFFFFCF6),
      borderRadius: BorderRadius.circular(20),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(20),
        child: Container(
          padding: const EdgeInsets.all(18),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(20),
            border: Border.all(
              color: const Color(0xFFE0D8C9),
            ),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Icon(
                icon,
                size: 32,
                color: dark,
              ),
              const SizedBox(height: 15),
              Text(
                title,
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: dark,
                ),
              ),
              const SizedBox(height: 5),
              Text(
                subtitle,
                style: TextStyle(
                  fontSize: 12,
                  color: Colors.grey.shade600,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
