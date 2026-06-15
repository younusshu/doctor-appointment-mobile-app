import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart'; // ফায়ারবেস প্যাকেজ
import 'home_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized(); // ফ্লাটার ইঞ্জিন রেডি করা
  await Firebase.initializeApp(); // app k firebase er sathe connect korte help kore
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Medical App',
      theme: ThemeData(primarySwatch: Colors.blue, useMaterial3: true),
      home: const HomeScreen(),
    );
  }
}
