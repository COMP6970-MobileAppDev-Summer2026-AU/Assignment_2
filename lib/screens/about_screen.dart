// =============================================================================
// screens/about_screen.dart
// About page — developer details + app information
// =============================================================================

import 'package:flutter/material.dart';
import '../services/app_theme.dart';
import 'grading_screen.dart';

class AboutScreen extends StatelessWidget {
  const AboutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(gradient: AppTheme.skyGradient),
      child: Scaffold(
        backgroundColor: Colors.transparent,
        appBar: AppBar(
          flexibleSpace: Container(
            decoration: const BoxDecoration(
                gradient: AppTheme.appBarGradient),
          ),
          leading: const BackButton(color: Colors.white),
          title: const Text('About',
              style: TextStyle(
                  fontWeight: FontWeight.bold, color: Colors.white)),
        ),
        body: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [
                const SizedBox(height: 12),

                // ── Logo ───────────────────────────────────────────────
                Container(
                  width: 100,
                  height: 100,
                  decoration: BoxDecoration(
                    color: Colors.white.withValues(alpha: 0.9),
                    shape: BoxShape.circle,
                  ),
                  child: ClipOval(
                    child: Image.asset(
                      'assets/images/main_logo.jpg',
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
                const SizedBox(height: 12),
                const Text('Paw & Play',
                    style: TextStyle(
                        fontSize: 28,
                        fontWeight: FontWeight.bold,
                        color: AppTheme.brown)),
                const Text('Pet Supplies Store',
                    style: TextStyle(
                        color: AppTheme.brownLight, fontSize: 15)),

                const SizedBox(height: 24),

                // ── Developer Card ─────────────────────────────────────
                _InfoCard(
                  title: 'Developer',
                  icon: Icons.person_outline,
                  children: [
                    _InfoRow('Name', 'Jahidul Arafat'),
                    _InfoRow('Role',
                        'PhD Student, Dept. of Computer Science & Software Engineering'),
                    _InfoRow('Fellowship',
                        'Presidential and Woltosz Graduate Research Fellow'),
                    _InfoRow('Industry',
                        'Former L3 Senior Solution Architect (MLOps), Oracle (Singapore)'),
                  ],
                ),

                const SizedBox(height: 12),

                // ── App Details Card ───────────────────────────────────
                _InfoCard(
                  title: 'App Details',
                  icon: Icons.info_outline,
                  children: [
                    _InfoRow('App Name', 'Paw & Play Pet Supplies'),
                    _InfoRow('Version', '1.0.0 (Build 1)'),
                    _InfoRow('Platform', 'Flutter / Dart'),
                    _InfoRow('Min SDK', 'Android 5.0+ / iOS 12+'),
                  ],
                ),

                const SizedBox(height: 12),

                // ── Course Info Card ───────────────────────────────────
                _InfoCard(
                  title: 'Course Information',
                  icon: Icons.school_outlined,
                  children: [
                    _InfoRow('Course',
                        'COMP 6970 — Mobile Applications Development'),
                    _InfoRow('Assignment',
                        'Assignment 2 — UI Fundamentals'),
                    _InfoRow('Module', 'M2 — UI Fundamentals'),
                    _InfoRow('Track', 'Flutter / Dart'),
                    _InfoRow('Semester', 'Summer 2026'),
                  ],
                ),

                const SizedBox(height: 12),

                // ── Features Card ──────────────────────────────────────
                _InfoCard(
                  title: 'App Features',
                  icon: Icons.star_outline,
                  children: [
                    _InfoRow('Categories',
                        '5 pet categories (Dogs, Cats, Birds, Fish, Small Pets)'),
                    _InfoRow('Products',
                        '25 items total (5 per category)'),
                    _InfoRow('Cart', 'Cross-category cart with badge'),
                    _InfoRow(
                        'Invoice', 'PDF invoice download after order'),
                    _InfoRow('Limit',
                        'Max 5 items per product per order'),
                    _InfoRow('New UI Element',
                        'Slider for tip selection (0-30%)'),
                    _InfoRow('Background',
                        'Fixed sky gradient — never dark'),
                  ],
                ),

                const SizedBox(height: 24),

                // ── Footer ─────────────────────────────────────────────
                // ── Grading Button ─────────────────────────────────────
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton.icon(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppTheme.brown,
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(vertical: 14),
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(14)),
                    ),
                    onPressed: () => Navigator.push(
                      context,
                      MaterialPageRoute(
                          builder: (_) => const GradingScreen()),
                    ),
                    icon: const Icon(Icons.assignment_turned_in_outlined,
                        size: 20),
                    label: const Text(
                      'View Assignment 2 Grading Criteria',
                      style: TextStyle(
                          fontWeight: FontWeight.bold, fontSize: 14),
                    ),
                  ),
                ),
                const SizedBox(height: 12),

                Container(
                  padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(
                    color: AppTheme.brown.withValues(alpha: 0.85),
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: const Center(
                    child: Text(
                      'Built with Flutter & love for pets 🐾\n'
                          'COMP 6970 — Assignment 2 — Summer 2026',
                      style: TextStyle(
                          color: Colors.white70, fontSize: 12),
                      textAlign: TextAlign.center,
                    ),
                  ),
                ),
                const SizedBox(height: 24),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

// ── Info Card ─────────────────────────────────────────────────────────────────

class _InfoCard extends StatelessWidget {
  final String title;
  final IconData icon;
  final List<Widget> children;

  const _InfoCard({
    required this.title,
    required this.icon,
    required this.children,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(icon, color: AppTheme.brown, size: 20),
                const SizedBox(width: 8),
                Text(title,
                    style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                        color: AppTheme.brown)),
              ],
            ),
            const Divider(height: 20),
            ...children,
          ],
        ),
      ),
    );
  }
}

class _InfoRow extends StatelessWidget {
  final String label;
  final String value;

  const _InfoRow(this.label, this.value);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 5),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 100,
            child: Text(label,
                style: const TextStyle(
                    color: Colors.grey, fontSize: 13)),
          ),
          Expanded(
            child: Text(value,
                style: const TextStyle(
                    fontWeight: FontWeight.w500, fontSize: 13)),
          ),
        ],
      ),
    );
  }
}