// =============================================================================
// screens/product_screen.dart
// Shows 5 products for the selected category
// Cart badge top-right, back button to categories
// Max 5 items per product with polite warning
// =============================================================================

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../data/pet_catalog.dart';
import '../services/app_theme.dart';
import '../services/cart_provider.dart';
import '../widgets/shared_widgets.dart';
import 'cart_screen.dart';
import 'product_detail_screen.dart';

class ProductScreen extends StatefulWidget {
  final String categoryId;
  const ProductScreen({super.key, required this.categoryId});

  @override
  State<ProductScreen> createState() => _ProductScreenState();
}

class _ProductScreenState extends State<ProductScreen> {
  // Track which items are showing the max-warning
  final Set<String> _warnedItems = {};

  @override
  Widget build(BuildContext context) {
    final cart = context.watch<CartProvider>();
    final category = getCategoryById(widget.categoryId);
    final items = getItemsByCategory(widget.categoryId);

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
          title: Row(
            children: [
              Text(category.emoji,
                  style: const TextStyle(fontSize: 22)),
              const SizedBox(width: 8),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(category.name,
                      style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 17,
                          color: Colors.white)),
                  Text(category.description,
                      style: const TextStyle(
                          fontSize: 11, color: Colors.white60)),
                ],
              ),
            ],
          ),
          actions: [
            CartBadge(
              count: cart.totalItemCount,
              onTap: () => Navigator.push(
                  context,
                  MaterialPageRoute(
                      builder: (_) => const CartScreen())),
            ),
            const SizedBox(width: 4),
          ],
        ),
        body: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // ── Category header ────────────────────────────────────
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color:
                    Colors.white.withValues(alpha: 0.85),
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Row(
                    children: [
                      Text(category.emoji,
                          style: const TextStyle(fontSize: 40)),
                      const SizedBox(width: 14),
                      Expanded(
                        child: Column(
                          crossAxisAlignment:
                          CrossAxisAlignment.start,
                          children: [
                            Text('${category.name} Supplies',
                                style: const TextStyle(
                                    fontWeight: FontWeight.bold,
                                    fontSize: 18,
                                    color: AppTheme.brown)),
                            Text(
                                '${items.length} products available',
                                style: const TextStyle(
                                    color: Colors.grey,
                                    fontSize: 13)),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 16),

                // ── Products ───────────────────────────────────────────
                const Text('Products',
                    style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: AppTheme.brown)),
                const SizedBox(height: 2),
                const Text('Tap any product to view details',
                    style: TextStyle(color: Colors.grey, fontSize: 12)),
                const SizedBox(height: 12),

                ...items.map((item) {
                  final qty = cart.getQuantity(item.id);
                  final atMax = qty >= 5;
                  return GestureDetector(
                    // Tap card body → product detail
                    onTap: () => Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) =>
                            ProductDetailScreen(item: item),
                      ),
                    ),
                    child: OrderItemCard(
                      item: item,
                      quantity: qty,
                      showWarning: _warnedItems.contains(item.id),
                      onAdd: (isAdd) {
                        if (isAdd) {
                          final success = cart.addItem(item);
                          if (!success) {
                            // Show polite max warning
                            setState(() =>
                                _warnedItems.add(item.id));
                            ScaffoldMessenger.of(context)
                                .showSnackBar(
                              SnackBar(
                                content: Text(
                                  'You\'ve reached the maximum of 5 '
                                      '${item.name}. We appreciate your '
                                      'enthusiasm — visit us again!',
                                ),
                                backgroundColor:
                                Colors.orange.shade700,
                                behavior: SnackBarBehavior.floating,
                                shape: RoundedRectangleBorder(
                                    borderRadius:
                                    BorderRadius.circular(12)),
                              ),
                            );
                          }
                        } else {
                          cart.removeItem(item.id);
                          if (!atMax) {
                            setState(
                                    () => _warnedItems.remove(item.id));
                          }
                        }
                      },
                    ),   // OrderItemCard
                  ); // GestureDetector
                }),

                const SizedBox(height: 20),

                // ── View Cart Button ────────────────────────────────────
                if (cart.totalItemCount > 0)
                  SizedBox(
                    width: double.infinity,
                    height: 52,
                    child: ElevatedButton.icon(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppTheme.brown,
                        foregroundColor: Colors.white,
                        shape: RoundedRectangleBorder(
                            borderRadius:
                            BorderRadius.circular(14)),
                      ),
                      onPressed: () => Navigator.push(
                          context,
                          MaterialPageRoute(
                              builder: (_) =>
                              const CartScreen())),
                      icon: const Icon(Icons.shopping_cart),
                      label: Text(
                          'View Cart (${cart.totalItemCount} items)  •  '
                              '\$${cart.subtotal.toStringAsFixed(2)}',
                          style: const TextStyle(
                              fontWeight: FontWeight.bold)),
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
}