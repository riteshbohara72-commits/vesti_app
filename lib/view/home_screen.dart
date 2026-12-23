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
    final ClothingViewModel clothingViewModel =
    ClothingViewModel();

    final Color background = const Color(0xFFF5F1E9);
    final Color dark = const Color(0xFF20201E);
    final Color gold = const Color(0xFFC4A46C);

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
            // Temporary fashion image placeholder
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
                    mainAxisAlignment:
                    MainAxisAlignment.spaceBetween,
                    children: [
                      Column(
                        crossAxisAlignment:
                        CrossAxisAlignment.start,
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


    @override
    void dispose() {
      clothingViewModel.dispose();
      super.dispose();
    }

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

                const SizedBox(height: 30),
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(25),
                  decoration: BoxDecoration(
                    gradient: const LinearGradient(
                      colors: [
                        Color(0xFF191919),
                        Color(0xFF39352F),
                      ],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                    borderRadius: BorderRadius.circular(24),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.18),
                        blurRadius: 18,
                        offset: const Offset(0, 8),
                      ),
                    ],
                  ),
                  child: Column(
                    crossAxisAlignment:
                    CrossAxisAlignment.start,
                    children: [
                      Icon(
                        Icons.auto_awesome,
                        color: gold,
                        size: 30,
                      ),

                      const SizedBox(height: 20),

                      Text(
                        'Your Style.\nYour Collection.',
                        style: TextStyle(
                          fontFamily: 'serif',
                          color: Colors.white,
                          fontSize: 32,
                          height: 1.15,
                          fontWeight: FontWeight.bold,
                        ),
                      ),

                      const SizedBox(height: 12),

                      Text(
                        'Organize your wardrobe and build your signature style.',
                        style: TextStyle(
                          color: Colors.white70,
                          fontSize: 14,
                          height: 1.5,
                        ),
                      ),

                      const SizedBox(height: 24),

                      ElevatedButton.icon(
                        onPressed: openWardrobe,
                        icon: const Icon(
                          Icons.arrow_forward,
                          size: 18,
                        ),
                        label: const Text('Explore Wardrobe'),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: gold,
                          foregroundColor: dark,
                          padding: const EdgeInsets.symmetric(
                            horizontal: 20,
                            vertical: 15,
                          ),
                          shape: RoundedRectangleBorder(
                            borderRadius:
                            BorderRadius.circular(12),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 30),

                // Quick Actions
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

                // Style Quote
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