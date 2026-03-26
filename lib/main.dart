import 'package:flutter/material.dart';
import 'screens/home_page.dart'; 

void main() {
  runApp(const BeanBrewApp());
}

class BeanBrewApp extends StatelessWidget {
  const BeanBrewApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: HomePage(), 
    );
  }
}