import 'package:flutter/material.dart';

import 'screens/product_list_screen.dart';

void main() {
  // Điểm bắt đầu của ứng dụng Flutter.
  runApp(const FootballShopApp());
}

// Cấu hình giao diện chung và màn hình đầu tiên của ứng dụng.
class FootballShopApp extends StatelessWidget {
  const FootballShopApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Sân Cỏ Store',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        scaffoldBackgroundColor: const Color(0xFFF7F8F5),
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF176B45),
          primary: const Color(0xFF176B45),
          surface: Colors.white,
        ),
        fontFamily: 'Roboto',
      ),
      home: const ProductListScreen(),
    );
  }
}
