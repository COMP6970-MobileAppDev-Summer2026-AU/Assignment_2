// =============================================================================
// main.dart — App entry point
// Assignment 2 — UI Fundamentals
// Course   : COMP 6910 — Mobile Applications Development
// Developer: Jahidul Arafat
// =============================================================================

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'services/app_theme.dart';
import 'services/cart_provider.dart';
import 'screens/splash_screen.dart';

void main() {
  runApp(const PawAndPlayApp());
}

class PawAndPlayApp extends StatelessWidget {
  const PawAndPlayApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => CartProvider(),
      child: MaterialApp(
        title: 'Paw & Play Pet Supplies',
        debugShowCheckedModeBanner: false,
        theme: AppTheme.theme,
        home: const SplashScreen(),
      ),
    );
  }
}
