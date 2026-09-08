import 'package:flutter/material.dart';

import 'presentation/pages/home_page.dart';

void main() {
  runApp(const SwapApp());
}

class SwapApp extends StatelessWidget {
  const SwapApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Swap',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF2E6B4F)),
        useMaterial3: true,
      ),
      home: const HomePage(),
    );
  }
}
