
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
  final ScrollController scrollController = ScrollController();

  final Color background = const Color(0xFFF5F1E9);
  final Color dark = const Color(0xFF20201E);
  final Color gold = const Color(0xFFC4A46C);

  int selectedIndex = 0;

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

  void showComingSoon(String feature) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('$feature is coming soon!'),
        backgroundColor: dark,
      ),
    );
  }

  // HERO SECTION
  Widget heroSection(double screenHeight) {
    final double heroHeight =
    (screenHeight * 0.48).clamp(370.0, 430.0);

    return SizedBox(
      height: heroHeight,
      width: double.infinity,
      child: Stack(
        fit: StackFit.expand,
        children: [
          Container(
            color: const Color(0xFFD8C4AD),
            child: Image.asset(
              'assets/images/hero.jpg',
              fit: BoxFit.contain,
              alignment: Alignment.center,
              errorBuilder: (context, error, stackTrace) {
                return Container(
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
                );
              },
            ),
          ),

          Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  Colors.black.withValues(alpha: 0.08),
                  Colors.transparent,
                  Colors.black.withValues(alpha: 0.65),
                ],
              ),
            ),
          ),

          Padding(
            padding: const EdgeInsets.fromLTRB(22, 28, 22, 24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // HEADER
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
                            fontSize: 42,
                            fontWeight: FontWeight.bold,
                            letterSpacing: 3,
                            color: dark,
                          ),
                        ),
                        const Text(
                          'D I G I T A L  W A R D R O B E',
                          style: TextStyle(
                            fontSize: 9,
                            fontWeight: FontWeight.w600,
                            color: Colors.black,
                          ),
                        ),
                        const SizedBox(height: 9),
                        Container(
                          height: 2,
                          width: 75,
                          color: dark,
                        ),
                      ],
                    ),
                    CircleAvatar(
                      radius: 25,
                      backgroundColor: dark,
                      child: const Icon(
                        Icons.person_outline,
                        color: Colors.white,
                        size: 29,
                      ),
                    ),
                  ],
                ),

                const Spacer(),

                // HERO TEXT
                RichText(
                  text: TextSpan(
                    style: const TextStyle(
                      fontFamily: 'serif',
                      fontSize: 35,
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

                const SizedBox(height: 12),

                const Text(
                  'Organize your wardrobe\nand build your signature look.',
                  style: TextStyle(
                    fontSize: 14,
                    height: 1.5,
                    color: Colors.white,
                  ),
                ),

                const SizedBox(height: 16),

                OutlinedButton.icon(
                  onPressed: openWardrobe,
                  icon: const Icon(
                    Icons.arrow_forward,
                    size: 17,
                  ),
                  label: const Text('Explore Wardrobe'),
                  style: OutlinedButton.styleFrom(
                    foregroundColor: gold,
                    side: BorderSide(
                      color: gold,
                      width: 1.5,
                    ),
                    padding: const EdgeInsets.symmetric(
                      horizontal: 20,
                      vertical: 12,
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
        vertical: 19,
        horizontal: 8,
      ),
      decoration: BoxDecoration(
        color: const Color(0xFFFFFCF6),
        borderRadius: BorderRadius.circular(19),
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
              '0',
              'ITEMS',
              Icons.checkroom_outlined,
            ),
          ),
          Container(
            height: 42,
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
            height: 42,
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
          size: 21,
        ),
        const SizedBox(height: 7),
        Text(
          value,
          style: TextStyle(
            color: dark,
            fontWeight: FontWeight.bold,
            fontSize: 17,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          label,
          style: TextStyle(
            color: Colors.grey.shade600,
            fontSize: 9,
            letterSpacing: 1,
            fontWeight: FontWeight.w600,
          ),
        ),
      ],
    );
  }

  // SECTION HEADING
  Widget sectionHeading(
      String title,
      String subtitle,
      ) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: TextStyle(
            fontFamily: 'serif',
            fontSize: 25,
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
    );
  }

  // CATEGORY CARD
  Widget categoryCard(
      String title,
      String image,
      ) {
    return Expanded(
      child: GestureDetector(
        onTap: openWardrobe,
        child: ClipRRect(
          borderRadius: BorderRadius.circular(16),
          child: AspectRatio(
            aspectRatio: 0.88,
            child: Stack(
              fit: StackFit.expand,
              children: [
                Image.asset(
                  'assets/images/$image',
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) {
                    return Container(
                      color: const Color(0xFFD8C4AD),
                      child: Icon(
                        Icons.checkroom_outlined,
                        size: 38,
                        color: dark.withValues(alpha: 0.55),
                      ),
                    );
                  },
                ),
                Container(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      colors: [
                        Colors.transparent,
                        Colors.black.withValues(alpha: 0.65),
                      ],
                    ),
                  ),
                ),
                Positioned(
                  left: 10,
                  right: 5,
                  bottom: 12,
                  child: Text(
                    title,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  // CATEGORY SECTION
  Widget categoriesSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        sectionHeading(
          'Explore Categories',
          'Find your pieces and organize your style.',
        ),

        const SizedBox(height: 18),

        // FIRST ROW: THREE CATEGORIES
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            categoryCard('T-Shirts', 'tshirt.jpg'),
            const SizedBox(width: 10),
            categoryCard('Pants', 'pants.jpg'),
            const SizedBox(width: 10),
            categoryCard('Jackets', 'jackets.jpg'),
          ],
        ),

        const SizedBox(height: 12),

        // SECOND ROW: TWO WIDER CATEGORIES
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            categoryCard('Footwear', 'footwear.jpg'),
            const SizedBox(width: 10),
            categoryCard('Accessories', 'accessories.jpg'),
          ],
        ),
      ],
    );
  }

  // INSPIRATION BANNER
  Widget inspirationBanner() {
    return ClipRRect(
      borderRadius: BorderRadius.circular(20),
      child: SizedBox(
        height: 190,
        width: double.infinity,
        child: Stack(
          fit: StackFit.expand,
          children: [
            Image.asset(
              'assets/images/inspiration.jpg',
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) {
                return Container(
                  decoration: const BoxDecoration(
                    gradient: LinearGradient(
                      colors: [
                        Color(0xFFB49B80),
                        Color(0xFF514236),
                      ],
                    ),
                  ),
                );
              },
            ),
            Container(
              color: Colors.black.withValues(alpha: 0.35),
            ),
            Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Text(
                    'Dress Better.',
                    style: TextStyle(
                      fontFamily: 'serif',
                      fontSize: 29,
                      color: Colors.white,
                    ),
                  ),
                  Text(
                    'Feel Better.',
                    style: TextStyle(
                      fontFamily: 'serif',
                      fontSize: 31,
                      fontWeight: FontWeight.bold,
                      color: gold,
                    ),
                  ),
                  const SizedBox(height: 10),
                  const Text(
                    'Your wardrobe. Your identity.',
                    style: TextStyle(
                      fontSize: 12,
                      color: Colors.white,
                      letterSpacing: 1,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  // BOTTOM NAVIGATION
  Widget bottomNavigation() {
    return Container(
      decoration: BoxDecoration(
        color: const Color(0xFFFFFCF6),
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
            bottomNavItem(
              Icons.home_outlined,
              'Home',
              0,
            ),
            bottomNavItem(
              Icons.checkroom_outlined,
              'Wardrobe',
              1,
            ),
            bottomNavItem(
              Icons.bar_chart_outlined,
              'Stats',
              2,
            ),
            bottomNavItem(
              Icons.settings_outlined,
              'Settings',
              3,
            ),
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
          setState(() {
            selectedIndex = index;
          });

          if (index == 0) {
            scrollController.animateTo(
              0,
              duration: const Duration(milliseconds: 350),
              curve: Curves.easeInOut,
            );
          } else if (index == 1) {
            openWardrobe();
          } else if (index == 2) {
            showComingSoon('Statistics');
          } else if (index == 3) {
            showComingSoon('Settings');
          }
        },
        child: Padding(
          padding: const EdgeInsets.symmetric(
            vertical: 10,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                icon,
                size: 23,
                color: isSelected ? gold : Colors.grey.shade600,
              ),
              const SizedBox(height: 4),
              Text(
                label,
                style: TextStyle(
                  fontSize: 10,
                  fontWeight: isSelected
                      ? FontWeight.bold
                      : FontWeight.normal,
                  color: isSelected ? dark : Colors.grey.shade600,
                ),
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
    final double screenHeight =
        MediaQuery.of(context).size.height;

    return Scaffold(
      backgroundColor: background,
      body: SafeArea(
        bottom: false,
        child: SingleChildScrollView(
          controller: scrollController,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              heroSection(screenHeight),

              // OVERLAPPING STATISTICS CARD
              Transform.translate(
                offset: const Offset(0, -28),
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 17,
                  ),
                  child: statisticsCard(),
                ),
              ),

              Padding(
                padding: const EdgeInsets.fromLTRB(
                  20,
                  0,
                  20,
                  25,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    categoriesSection(),

                    const SizedBox(height: 30),

                    inspirationBanner(),

                    const SizedBox(height: 25),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
      bottomNavigationBar: bottomNavigation(),
    );
  }
}
