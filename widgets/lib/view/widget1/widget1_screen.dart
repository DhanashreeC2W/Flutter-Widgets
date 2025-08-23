import 'dart:developer';

import 'package:flutter/material.dart';

/// WIDGET1 SCREEN
/// -----------------------------
/// This screen demonstrates an **AnimatedDefaultTextStyle widget**.
/// - It animates text style changes (size, color, weight) when the state changes.
/// - Used for smooth text transitions without manually handling animations.
/// - Example use: Tap the text → it grows/shrinks with animation.
/// -----------------------------
/// WHERE TO USE?
/// - Animated headlines
/// - Tappable banners
/// - Dynamic labels in a dashboard or notification screen

class Widget1Screen extends StatefulWidget {
  const Widget1Screen({super.key});
  @override
  State createState() => _Widget1Screen();
}

class _Widget1Screen extends State {
  bool isBig = false;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: GestureDetector(
          onTap: () {
            isBig = !isBig;
            setState(() {
              log("in seState");
            });
          },
          child: Padding(
            padding: const EdgeInsets.all(10.0),
            child: AnimatedDefaultTextStyle(
              
              textWidthBasis: TextWidthBasis.longestLine,
              style: TextStyle(
                fontSize: isBig ? 50 : 20,
                color: isBig ? Colors.amber : Colors.brown,
              ),
              duration: const Duration(seconds: 1),
              child: const Text("Tap Me!"),
            ),
          ),
        ),
      ),
    );
  }
}
