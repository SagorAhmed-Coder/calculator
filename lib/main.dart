import 'dart:ui';

import 'package:calculator_project/pages/home_page.dart';
import 'package:calculator_project/pages/my_button.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Calculator project with flutter',
      debugShowCheckedModeBanner: false,
      home: HomePage(),
    );
  }
}
