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

  final Color background = const Color(0xFFFCEBDD);
  final Color card = const Color(0xFFFDF0E4);
  final Color dark = const Color(0xFF342A23);
  final Color gold = const Color(0xFFE0A263);

  int selectedIndex = 0;

  // OPEN WARDROBE
  void openWardrobe() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => WardrobeScreen(viewModel: clothingViewModel),
      ),
    );
  }

  // ADD CLOTHING
  void addClothing() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => AddClothingScreen(viewModel: clothingViewModel),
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

  // Text placed using the mockup's pixel positions
  Widget heroText(String text, double left, double top, double size,
      {Color color = Colors.white,
        double spacing = 0,
        FontWeight weight = FontWeight.normal,
        String? font}) {
    return Positioned(
      left: left,
      top: top,
      child: Text(
        text,
        textScaler: TextScaler.noScaling,
        style: TextStyle(
          fontFamily: font,
          fontSize: size,
          height: 1.3,
          color: color,
          letterSpacing: spacing,
          fontWeight: weight,
        ),
      ),
    );
  }

  // HERO SECTION (853 x 820 on the mockup)
  Widget heroSection() {
    return AspectRatio(
      aspectRatio: 853 / 820,
      child: FittedBox(
        child: SizedBox(
          width: 853,
          height: 820,
          child: Stack(
            children: [
              Positioned.fill(
                child: Image.asset(
                  'assets/images/home_hero.png',
                  fit: BoxFit.cover,
                  alignment: Alignment.topCenter,
                  errorBuilder: (context, error, stackTrace) => Container(
                    color: const Color(0xFFB89F8A),
                    alignment: Alignment.center,
                    child: const Text('home_hero.png not found',
                        style: TextStyle(fontSize: 28)),
                  ),
                ),
              ),

              // Soft shade so the white text stays readable
              Positioned.fill(
                child: DecoratedBox(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.bottomLeft,
                      end: Alignment.center,
                      colors: [
                        Colors.black.withValues(alpha: 0.55),
                        Colors.transparent,
                      ],
                    ),
                  ),
                ),
              ),

              heroText('VESTI', 45, 115, 82,
                  color: dark,
                  spacing: 3,
                  weight: FontWeight.bold,
                  font: 'serif'),
              heroText('DIGITAL WARDROBE', 50, 202, 19,
                  color: dark, spacing: 4, weight: FontWeight.w600),
              Positioned(
                left: 50,
                top: 240,
                child: Container(width: 87, height: 2, color: dark),
              ),
              Positioned(
                left: 744,
                top: 97,
                child: CircleAvatar(
                  radius: 41,
                  backgroundColor: dark,
                  child: const Icon(Icons.person_outline,
                      color: Colors.white, size: 46),
                ),
              ),

              heroText('Your Style.', 45, 446, 50,
                  color: const Color(0xFFFCEBDD), font: 'serif'),
              Positioned(
                left: 45,
                top: 512,
                child: Text.rich(
                  TextSpan(children: [
                    const TextSpan(
                        text: 'Your ',
                        style: TextStyle(color: Color(0xFFFCEBDD))),
                    TextSpan(
                        text: 'Collection.', style: TextStyle(color: gold)),
                  ]),
                  textScaler: TextScaler.noScaling,
                  style: const TextStyle(
                      fontFamily: 'serif', fontSize: 50, height: 1.3),
                ),
              ),
              heroText('Organize your wardrobe\nand build your signature look.',
                  46, 594, 23),

              Positioned(
                left: 41,
                top: 678,
                width: 286,
                height: 60,
                child: OutlinedButton(
                  onPressed: openWardrobe,
                  style: OutlinedButton.styleFrom(
                    foregroundColor: gold,
                    padding: EdgeInsets.zero,
                    side: BorderSide(color: gold, width: 2.5),
                  ),
                  child: const Text(
                    'Explore Wardrobe  →',
                    textScaler: TextScaler.noScaling,
                    style: TextStyle(fontSize: 24),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // STATISTICS CARD
  Widget statisticsCard() {
    final divider =
    Container(height: 34, width: 1, color: const Color(0xFFD9C8B8));

    return Container(
      padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 8),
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
          Expanded(child: statisticItem('0', 'Items', Icons.checkroom)),
          divider,
          Expanded(child: statisticItem('0', 'Favorites', Icons.favorite)),
          divider,
          Expanded(child: statisticItem('Your Style', 'Minimalist', Icons.star)),
        ],
      ),
    );
  }

  Widget statisticItem(String value, String label, IconData icon) {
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
                Text(value,
                    style: TextStyle(
                        fontFamily: 'serif',
                        color: dark,
                        fontSize: 15,
                        fontWeight: FontWeight.bold)),
                Text(label, style: TextStyle(color: dark, fontSize: 11)),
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
      onTap: openWardrobe,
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
                child: const Icon(Icons.checkroom_outlined, size: 38),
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
            TextButton(
              onPressed: openWardrobe,
              style: TextButton.styleFrom(foregroundColor: dark),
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
              Expanded(child: categoryCard('T-Shirts', 'tshirt.jpg')),
              const SizedBox(width: 8),
              Expanded(child: categoryCard('Pants', 'pants.jpg')),
              const SizedBox(width: 8),
              Expanded(child: categoryCard('Jackets', 'jackets.jpg')),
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
                  child: categoryCard('Footwear', 'footwear.jpg')),
              const SizedBox(width: 8),
              Expanded(
                  flex: 424,
                  child: categoryCard('Accessories', 'accessories.jpg')),
            ],
          ),
        ),
      ],
    );
  }

  // INSPIRATION BANNER
  Widget inspirationBanner() {
    return ClipRRect(
      borderRadius: BorderRadius.circular(16),
      child: AspectRatio(
        aspectRatio: 801 / 202,
        child: FittedBox(
          child: SizedBox(
            width: 801,
            height: 202,
            child: Stack(
              children: [
                Positioned.fill(
                  child: Image.asset(
                    'assets/images/inspiration.jpg',
                    fit: BoxFit.cover,
                    alignment: Alignment.centerRight,
                    errorBuilder: (context, error, stackTrace) =>
                        Container(color: const Color(0xFF80695A)),
                  ),
                ),
                Positioned.fill(
                  child: DecoratedBox(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: [
                          Colors.black.withValues(alpha: 0.55),
                          Colors.transparent,
                        ],
                      ),
                    ),
                  ),
                ),
                heroText('FASHION INSPO  ——', 38, 12, 21,
                    color: gold, spacing: 2),
                heroText('Dress Better.', 38, 42, 38, font: 'serif'),
                heroText('Feel Better.', 38, 88, 38, font: 'serif'),
                Positioned(
                  left: 38,
                  top: 148,
                  width: 195,
                  height: 42,
                  child: OutlinedButton(
                    onPressed: openWardrobe,
                    style: OutlinedButton.styleFrom(
                      foregroundColor: gold,
                      padding: EdgeInsets.zero,
                      side: BorderSide(color: gold, width: 2),
                    ),
                    child: const Text(
                      'Explore Looks  →',
                      textScaler: TextScaler.noScaling,
                      style: TextStyle(fontSize: 20),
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

  // BOTTOM NAVIGATION
  Widget bottomNavigation() {
    return Container(
      decoration: BoxDecoration(
        color: card,
        borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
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

  Widget bottomNavItem(IconData icon, String label, int index) {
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
          // Hero with the statistics card overlapping its bottom edge
          Stack(
            children: [
              Padding(
                padding: const EdgeInsets.only(bottom: 22),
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