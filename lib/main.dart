
import 'package:flutter/material.dart';
import 'package:flutter/foundation.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:cloud_functions/cloud_functions.dart';

import 'firebase_options.dart';
import 'view/home_screen.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );

  // Connect to the local Firebase emulator during development.
  if (kDebugMode) {
    FirebaseFunctions.instance.useFunctionsEmulator(
      '10.0.2.2',
      5001,
    );
  }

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
