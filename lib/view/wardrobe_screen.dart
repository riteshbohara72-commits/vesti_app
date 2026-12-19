import 'package:flutter/material.dart';

class WardrobeScreen extends StatelessWidget {
  const WardrobeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('My Wardrobe'),
        centerTitle: true,
      ),
      body: const Center(
        child: Text(
          'Your wardrobe is empty',
          style: TextStyle(fontSize: 18),
        ),
      ),
    );
  }
}