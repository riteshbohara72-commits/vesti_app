import 'package:flutter/material.dart';
import 'view/home_screen.dart';

void main() {
  runApp(const VestiApp());
}

class VestiApp extends StatelessWidget {
  const VestiApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Vesti',
      debugShowCheckedModeBanner: false,
      home: const HomeScreen(),
    );
  }
}