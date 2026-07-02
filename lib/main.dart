import 'package:flutter/material.dart';
import 'car_builder_screen.dart';

void main() {
  runApp(const CarBuilderApp());
}

class CarBuilderApp extends StatelessWidget {
  const CarBuilderApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Car Builder',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.indigo,
        scaffoldBackgroundColor: const Color(0xFFF4F5F7),
        useMaterial3: true,
      ),
      home: const CarBuilderScreen(),
    );
  }
}
