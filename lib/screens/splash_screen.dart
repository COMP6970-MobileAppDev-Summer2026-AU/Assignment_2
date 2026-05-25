// =============================================================================
// screens/splash_screen.dart
// First screen — logo, developer info, app details
// Tap anywhere to enter the store
// =============================================================================

import 'package:flutter/material.dart';
import '../services/app_theme.dart';
import 'category_screen.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _animController;
  late Animation<double> _fadeAnim;
  late Animation<double> _scaleAnim;

  @override
  void initState() {
    super.initState();
    _animController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1200),
    );
    _fadeAnim = CurvedAnimation(
        parent: _animController, curve: Curves.easeIn);
    _scaleAnim = Tween<double>(begin: 0.85, end: 1.0).animate(
        CurvedAnimation(parent: _animController, curve: Curves.elasticOut));
    _animController.forward();
  }

  @override
  void dispose() {
    _animController.dispose();
    super.dispose();
  }

  void _enterStore() {
    Navigator.of(context).pushReplacement(
      PageRouteBuilder(
        pageBuilder: (context, animation, secondaryAnimation) =>
        const CategoryScreen(),
        transitionsBuilder: (context, animation, secondaryAnimation, child) =>
            FadeTransition(opacity: animation, child: child),
        transitionDuration: const Duration(milliseconds: 500),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: _enterStore,
      child: Container(
        decoration: const BoxDecoration(gradient: AppTheme.skyGradient),
        child: Scaffold(
          backgroundColor: Colors.transparent,
          body: SafeArea(
            child: FadeTransition(
              opacity: _fadeAnim,
              child: ScaleTransition(
                scale: _scaleAnim,
                child: SingleChildScrollView(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 28, vertical: 24),
                    child: Column(
                      children: [
                        const SizedBox(height: 32),

                        // ── Logo ────────────────────────────────────────────
                        Container(
                          width: 140,
                          height: 140,
                          decoration: BoxDecoration(
                            color: Colors.white
                                .withValues(alpha: 0.85),
                            shape: BoxShape.circle,
                            boxShadow: [
                              BoxShadow(
                                color: AppTheme.brown
                                    .withValues(alpha: 0.3),
                                blurRadius: 24,
                                spreadRadius: 4,
                              ),
                            ],
                          ),
                          child: ClipOval(
                            child: ColorFiltered(
                              colorFilter:
                              const ColorFilter.matrix(<double>[
                                1, 0, 0, 0, 0,
                                0, 1, 0, 0, 0,
                                0, 0, 1, 0, 0,
                                -1, -1, -1, 1, 255,
                              ]),
                              child: Image.asset(
                                'assets/images/main_logo.jpg',
                                fit: BoxFit.contain,
                              ),
                            ),
                          ),
                        ),

                        const SizedBox(height: 20),

                        // ── App Name ─────────────────────────────────────────
                        const Text(
                          'Paw & Play',
                          style: TextStyle(
                            fontSize: 36,
                            fontWeight: FontWeight.bold,
                            color: AppTheme.brown,
                            letterSpacing: 1.2,
                          ),
                        ),
                        const Text(
                          'Pet Supplies Store',
                          style: TextStyle(
                            fontSize: 16,
                            color: AppTheme.brownLight,
                            letterSpacing: 0.5,
                          ),
                        ),

                        const SizedBox(height: 32),

                        // ── Developer Card ────────────────────────────────────
                        Container(
                          width: double.infinity,
                          padding: const EdgeInsets.all(20),
                          decoration: BoxDecoration(
                            color: Colors.white.withValues(alpha: 0.88),
                            borderRadius: BorderRadius.circular(20),
                            border: Border.all(
                                color: AppTheme.brownLight
                                    .withValues(alpha: 0.4),
                                width: 1.5),
                          ),
                          child: Column(
                            children: [
                              const Icon(Icons.person_outline,
                                  color: AppTheme.brown, size: 28),
                              const SizedBox(height: 8),
                              const Text(
                                'Developed by',
                                style: TextStyle(
                                    color: Colors.grey, fontSize: 13),
                              ),
                              const Text(
                                'Jahidul Arafat',
                                style: TextStyle(
                                  fontSize: 22,
                                  fontWeight: FontWeight.bold,
                                  color: AppTheme.brown,
                                ),
                              ),
                              const SizedBox(height: 6),
                              _infoRow(Icons.school_outlined,
                                  'PhD Student, Dept. of Computer Science & Software Engineering'),
                              _infoRow(Icons.star_outline,
                                  'Presidential and Woltosz Graduate Research Fellow'),
                              _infoRow(Icons.work_outline,
                                  'Former L3 Senior Solution Architect (MLOps), Oracle (Singapore)'),
                            ],
                          ),
                        ),

                        const SizedBox(height: 16),

                        // ── App Info Card ─────────────────────────────────────
                        Container(
                          width: double.infinity,
                          padding: const EdgeInsets.all(16),
                          decoration: BoxDecoration(
                            color: AppTheme.brown
                                .withValues(alpha: 0.88),
                            borderRadius: BorderRadius.circular(16),
                          ),
                          child: Column(
                            children: [
                              const Text(
                                'About This App',
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 16,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              const SizedBox(height: 8),
                              _appInfoRow('Course',
                                  'COMP 6970 — Mobile App Development'),
                              _appInfoRow('Assignment', 'Assignment 2 — UI Fundamentals'),
                              _appInfoRow('Track', 'Flutter / Dart'),
                              _appInfoRow('Version', '1.0.0'),
                              _appInfoRow('Categories', '5 Pet Categories'),
                              _appInfoRow('Products', '25 Items Total'),
                            ],
                          ),
                        ),

                        const SizedBox(height: 36),

                        // ── Enter Button ──────────────────────────────────────
                        Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 40, vertical: 14),
                          decoration: BoxDecoration(
                            color: AppTheme.brownLight,
                            borderRadius: BorderRadius.circular(30),
                            boxShadow: [
                              BoxShadow(
                                color: AppTheme.brownLight
                                    .withValues(alpha: 0.4),
                                blurRadius: 12,
                                spreadRadius: 2,
                              ),
                            ],
                          ),
                          child: const Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Icon(Icons.storefront, color: Colors.white),
                              SizedBox(width: 10),
                              Text(
                                'Enter the Store',
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 17,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ],
                          ),
                        ),

                        const SizedBox(height: 16),
                        const Text(
                          'Tap anywhere to continue',
                          style: TextStyle(
                              color: Colors.grey, fontSize: 12),
                        ),
                        const SizedBox(height: 24),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _infoRow(IconData icon, String text) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 3),
      child: Row(
        children: [
          Icon(icon, size: 15, color: AppTheme.brownLight),
          const SizedBox(width: 8),
          Expanded(
            child: Text(text,
                style:
                const TextStyle(fontSize: 12, color: Colors.black87)),
          ),
        ],
      ),
    );
  }

  Widget _appInfoRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 3),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label,
              style: const TextStyle(
                  color: Colors.white60, fontSize: 12)),
          Text(value,
              style: const TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.w500,
                  fontSize: 12)),
        ],
      ),
    );
  }
}