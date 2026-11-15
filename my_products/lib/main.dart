import 'package:flutter/material.dart';
import 'package:my_products/homePage.dart';
import 'package:my_products/detailPage.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Daftar Makanan',
      debugShowCheckedModeBanner: false,
      home: HomePage(),
    );
  }
}
