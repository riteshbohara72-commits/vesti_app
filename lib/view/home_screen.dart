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

                // Brand Header
                Row(
                  mainAxisAlignment:
                  MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'VESTI',
                      style: TextStyle(
                        fontFamily: 'serif',
                        fontSize: 36,
                        fontWeight: FontWeight.bold,
                        letterSpacing: 6,
                        color: dark,
                      ),
                    ),
                    Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: dark,
                        shape: BoxShape.circle,
                      ),
                      child: Icon(
                        Icons.checkroom,
                        color: gold,
                        size: 24,
                      ),
                    ),
                  ],
                ),

                Text(
                  'DIGITAL WARDROBE',
                  style: TextStyle(
                    fontSize: 10,
                    letterSpacing: 3,
                    fontWeight: FontWeight.w600,
                    color: Colors.grey.shade700,
                  ),
                ),

                const SizedBox(height: 30),

                // Premium Collection Card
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