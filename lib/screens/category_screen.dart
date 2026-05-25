// =============================================================================
// screens/category_screen.dart
// Shows 5 pet categories. Cart badge top-right.
// Fixed: dark image background, GridView scroll issue
// =============================================================================

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../data/pet_catalog.dart';
import '../models/pet_item.dart';
import '../models/user_session.dart';
import '../services/app_theme.dart';
import '../services/cart_provider.dart';
import '../widgets/shared_widgets.dart';
import 'product_screen.dart';
import 'cart_screen.dart';
import 'about_screen.dart';

class CategoryScreen extends StatelessWidget {
  const CategoryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final cart = context.watch<CartProvider>();

    return Container(
      decoration: const BoxDecoration(gradient: AppTheme.skyGradient),
      child: Scaffold(
        backgroundColor: Colors.transparent,
        appBar: _buildAppBar(context, cart),
        body: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // ── Header Banner ─────────────────────────────────────────
                _HeaderBanner(),
                const SizedBox(height: 20),

                // ── Section title ─────────────────────────────────────────
                const Text('Shop by Category',
                    style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: AppTheme.brown)),
                const SizedBox(height: 4),
                const Text('25 products across 5 categories',
                    style: TextStyle(color: Colors.grey, fontSize: 13)),
                const SizedBox(height: 14),

                // ── Categories — use Column instead of GridView ───────────
                // Fixes: GridView inside SingleChildScrollView black bg issue
                Row(
                  children: [
                    Expanded(
                      child: _CategoryCard(
                        category: petCategories[0],
                        onTap: () => _goToProducts(
                            context, petCategories[0].id),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: _CategoryCard(
                        category: petCategories[1],
                        onTap: () => _goToProducts(
                            context, petCategories[1].id),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                Row(
                  children: [
                    Expanded(
                      child: _CategoryCard(
                        category: petCategories[2],
                        onTap: () => _goToProducts(
                            context, petCategories[2].id),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: _CategoryCard(
                        category: petCategories[3],
                        onTap: () => _goToProducts(
                            context, petCategories[3].id),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                // 5th category centered
                Center(
                  child: SizedBox(
                    width: MediaQuery.of(context).size.width / 2 - 22,
                    child: _CategoryCard(
                      category: petCategories[4],
                      onTap: () => _goToProducts(
                          context, petCategories[4].id),
                    ),
                  ),
                ),

                const SizedBox(height: 32),
              ],
            ),
          ),
        ),
      ),
    );
  }

  void _goToProducts(BuildContext context, String categoryId) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => ProductScreen(categoryId: categoryId),
      ),
    );
  }

  PreferredSizeWidget _buildAppBar(
      BuildContext context, CartProvider cart) {
    return AppBar(
      flexibleSpace: Container(
        decoration: const BoxDecoration(
            gradient: AppTheme.appBarGradient),
      ),
      title: Row(
        children: [
          // Store logo
          ClipRRect(
            borderRadius: BorderRadius.circular(8),
            child: Image.asset(
              'assets/images/main_logo.jpg',
              width: 36,
              height: 36,
              fit: BoxFit.cover,
            ),
          ),
          const SizedBox(width: 10),
          const Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Paw & Play',
                  style: TextStyle(
                      fontWeight: FontWeight.bold, fontSize: 17)),
              Text('Pet Supplies',
                  style: TextStyle(
                      fontSize: 11, color: Colors.white60)),
            ],
          ),
        ],
      ),
      actions: [
        // ── User Avatar + Username ──────────────────────────────
        GestureDetector(
          onTap: () => _showUserProfile(context),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 4),
            child: Row(
              children: [
                // Username badge
                Container(
                  padding: const EdgeInsets.symmetric(
                      horizontal: 8, vertical: 3),
                  decoration: BoxDecoration(
                    color: Colors.white.withValues(alpha: 0.2),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Text(
                    UserSession.current.username,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
                      letterSpacing: 0.5,
                    ),
                  ),
                ),
                const SizedBox(width: 6),
                // Avatar
                ClipOval(
                  child: Image.asset(
                    UserSession.current.avatarPath,
                    width: 34,
                    height: 34,
                    fit: BoxFit.cover,
                  ),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(width: 4),
        IconButton(
          icon: const Icon(Icons.info_outline, color: Colors.white),
          onPressed: () => Navigator.push(context,
              MaterialPageRoute(builder: (_) => const AboutScreen())),
        ),
        CartBadge(
          count: cart.totalItemCount,
          onTap: () => Navigator.push(context,
              MaterialPageRoute(builder: (_) => const CartScreen())),
        ),
        const SizedBox(width: 4),
      ],
    );
  }

  // ── User Profile Popup ────────────────────────────────────────────────────
  void _showUserProfile(BuildContext context) {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20)),
        contentPadding: EdgeInsets.zero,
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // Header with gradient
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(24),
              decoration: const BoxDecoration(
                gradient: AppTheme.appBarGradient,
                borderRadius:
                BorderRadius.vertical(top: Radius.circular(20)),
              ),
              child: Column(
                children: [
                  ClipOval(
                    child: Image.asset(
                      UserSession.current.avatarPath,
                      width: 80,
                      height: 80,
                      fit: BoxFit.cover,
                    ),
                  ),
                  const SizedBox(height: 12),
                  Text(
                    UserSession.current.username,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                      letterSpacing: 2,
                    ),
                  ),
                  Text(
                    UserSession.current.displayName,
                    style: const TextStyle(
                        color: Colors.white70, fontSize: 14),
                  ),
                ],
              ),
            ),
            // Details
            Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                children: [
                  _profileRow(
                      Icons.person_outline, 'Username',
                      UserSession.current.username),
                  _profileRow(
                      Icons.badge_outlined, 'Full Name',
                      UserSession.current.displayName),
                  _profileRow(
                      Icons.calendar_month_outlined, 'Member Since',
                      UserSession.current.memberSince),
                  _profileRow(
                      Icons.verified_outlined, 'Status',
                      'Verified Member'),
                  const SizedBox(height: 12),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppTheme.brown,
                        foregroundColor: Colors.white,
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12)),
                      ),
                      onPressed: () => Navigator.pop(context),
                      child: const Text('Close'),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _profileRow(IconData icon, String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        children: [
          Icon(icon, color: AppTheme.brownLight, size: 18),
          const SizedBox(width: 10),
          Text('$label:',
              style: const TextStyle(
                  color: Colors.grey, fontSize: 13)),
          const SizedBox(width: 6),
          Expanded(
            child: Text(value,
                style: const TextStyle(
                    fontWeight: FontWeight.w600, fontSize: 13)),
          ),
        ],
      ),
    );
  }
}

// ── Header Banner ─────────────────────────────────────────────────────────────

class _HeaderBanner extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.85),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
            color: AppTheme.brownLight.withValues(alpha: 0.3)),
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Welcome to Paw & Play!',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: AppTheme.brown,
                  ),
                ),
                const SizedBox(height: 4),
                const Text(
                  'Everything your pet deserves,\ndelivered with love.',
                  style: TextStyle(fontSize: 13, color: Colors.black54),
                ),
                const SizedBox(height: 10),
                Container(
                  padding: const EdgeInsets.symmetric(
                      horizontal: 10, vertical: 4),
                  decoration: BoxDecoration(
                    color: AppTheme.cream,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: const Text('Max 5 items per product',
                      style: TextStyle(
                          color: AppTheme.brownLight,
                          fontSize: 11,
                          fontWeight: FontWeight.w600)),
                ),
              ],
            ),
          ),
          const SizedBox(width: 12),
          // ✅ Fix: ClipOval + BoxFit.cover — no ColorFilter on logo
          ClipOval(
            child: Image.asset(
              'assets/images/main_logo.jpg',
              width: 80,
              height: 80,
              fit: BoxFit.cover,
            ),
          ),
        ],
      ),
    );
  }
}

// ── Category Card ─────────────────────────────────────────────────────────────

class _CategoryCard extends StatelessWidget {
  final PetCategory category;
  final VoidCallback onTap;

  const _CategoryCard({required this.category, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Card(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // ✅ Fix: use ClipRRect + BoxFit.cover instead of ColorFilter
              // ColorFilter.matrix makes dark images turn black
              category.imagePath != null
                  ? ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: Image.asset(
                  category.imagePath!,
                  width: 60,
                  height: 60,
                  fit: BoxFit.cover,
                ),
              )
                  : Text(category.emoji,
                  style: const TextStyle(fontSize: 44)),
              const SizedBox(height: 10),
              Text(
                category.name,
                style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                    color: AppTheme.brown),
              ),
              const SizedBox(height: 2),
              Text(
                '5 products',
                style: TextStyle(
                    fontSize: 11, color: Colors.grey.shade500),
              ),
            ],
          ),
        ),
      ),
    );
  }
}