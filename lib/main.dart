import 'package:flutter/material.dart';
import 'views/main_navigation.dart';

void main() => runApp(const HardwareDeliveryApp());

class HardwareDeliveryApp extends StatelessWidget {
  const HardwareDeliveryApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Hardware Delivery Service',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.orange,
        visualDensity: VisualDensity.adaptivePlatformDensity,
        appBarTheme: const AppBarTheme(
          backgroundColor: Colors.orange,
          foregroundColor: Colors.white,
          elevation: 2,
        ),
      ),
      home: const MainNavigation(),
    );
  }
}
