import 'package:flutter/material.dart';
import 'package:widgets/view/widget1/widget1_screen.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      home: Widget1Screen(),
    );
  }
}
