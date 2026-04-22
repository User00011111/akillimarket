import 'package:flutter/material.dart';
import 'hosgeldiniz.dart'; // sadece hoşgeldin sayfası açılıyor.

void main() {
  runApp(const AkilliMarketApp());
}

class AkilliMarketApp extends StatelessWidget {
  const AkilliMarketApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Akıllı Market',
      theme: ThemeData(primarySwatch: Colors.green),
      home: const HosgeldinizPage(), 
    );
  }
}
