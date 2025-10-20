import 'package:flutter/material.dart';
import 'pages/home_page.dart';
import 'pages/product_page.dart';
import 'pages/developer_page.dart';
import 'widgets/app_drawer.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Midterm Keosomdeth',
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      // กำหนดเส้นทาง (Routes) สำหรับการนำทาง
      initialRoute: '/',
      routes: {
        '/': (context) => const HomePage(title: 'Home'),
        '/product': (context) => const ProductPage(title: 'Product'),
        '/developer': (context) => const DeveloperPage(title: 'Developer'),
      },
    );
  }
}