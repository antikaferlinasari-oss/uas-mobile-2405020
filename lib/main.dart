import 'package:flutter/material.dart';
import 'pages/login_page.dart';

void main() {
  runApp(const SiSuratDesaApp());
}

class SiSuratDesaApp extends StatelessWidget {
  const SiSuratDesaApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'SiSurat Desa',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF1B5E20)),
        useMaterial3: true,
      ),
      home: const LoginPage(),
    );
  }
}