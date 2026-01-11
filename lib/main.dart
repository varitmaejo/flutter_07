import 'package:bmi_cal/pages/bmi_calculator_page.dart';
import 'package:bmi_cal/pages/home_page.dart';
import 'package:bmi_cal/pages/main_menu_page.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: HomePage() ,
    );
  }
}
