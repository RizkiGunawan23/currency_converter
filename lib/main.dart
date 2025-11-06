import 'package:currency_converter/currency_converter_material_page.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    // Prefer MaterialApp saja untuk aplikasi Flutter
    return const MaterialApp(
      title: 'Flutter Demo',
      // Biasanya home berisi Scaffold.
      home: CurrencyConverterMaterialPage(),
    );
  }
}
