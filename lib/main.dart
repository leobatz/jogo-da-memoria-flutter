import 'package:flutter/material.dart';
import 'screens/memory_game_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Jogo da Memória',
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      home: const MemoryGameScreen(),
    );
  }
}

