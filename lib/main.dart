import 'package:flutter/material.dart';
import 'greenpoint.dart';

void main() {
  runApp(const GreenPointApp());
}

class GreenPointApp extends StatelessWidget {
  const GreenPointApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'GreenPoint',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        scaffoldBackgroundColor: const Color(0xFFF6F8F7),
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF1C6B4A)),
      ),
      home: const GreenPointHomePage(),
    );
  }
}
