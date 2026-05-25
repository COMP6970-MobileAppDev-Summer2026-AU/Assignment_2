// =============================================================================
// screens/cart_screen.dart
// Cart review — tip slider, member discount, order summary
// Place Order → navigates to CheckoutScreen (Stripe-style)
// =============================================================================

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/user_session.dart';
import '../services/app_theme.dart';
import '../services/cart_provider.dart';
import '../widgets/shared_widgets.dart';
import 'checkout_screen.dart';

class CartScreen extends StatelessWidget {
  const CartScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final cart = context.watch<CartProvider>();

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
              const Icon(Icons.shopping_cart, color: Colors.white),
              const SizedBox(width: 8),
              const Text('Your Cart',
                  style: TextStyle(
                      fontWeight: FontWeight.bold, fontSize: 17)),
              const SizedBox(width: 8),
              if (cart.totalItemCount > 0)
                Container(
                  padding: const EdgeInsets.symmetric(
                      horizontal: 8, vertical: 2),
                  decoration: BoxDecoration(
                    color: Colors.white.withValues(alpha: 0.25),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Text('${cart.totalItemCount} items',
                      style: const TextStyle(
                          fontSize: 12, color: Colors.white)),
                ),
            ],
          ),
          actions: [
            Padding(
              padding: const EdgeInsets.only(right: 12),
              child: Row(
                children: [
                  Text(
                    UserSession.current.username,
                    style: const TextStyle(
                        color: Colors.white70,
                        fontSize: 12,
                        fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(width: 6),
                  ClipOval(
                    child: Image.asset(
                      UserSession.current.avatarPath,
                      width: 30,
                      height: 30,
                      fit: BoxFit.cover,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
        body: cart.cartItems.isEmpty
            ? _EmptyCart()
            : SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // ── Loyalty Banner (Conditional UI) ────────────────
                if (cart.subtotal > 50)
                  AnimatedContainer(
                    duration: const Duration(milliseconds: 400),
                    margin: const EdgeInsets.only(bottom: 16),
                    padding: const EdgeInsets.all(14),
                    decoration: BoxDecoration(
                      color: Colors.green.shade50,
                      borderRadius: BorderRadius.circular(14),
                      border: Border.all(
                          color: Colors.green.shade300),
                    ),
                    child: Row(
                      children: [
                        Icon(Icons.star_rounded,
                            color: Colors.green.shade600,
                            size: 22),
                        const SizedBox(width: 10),
                        const Expanded(
                          child: Text(
                            'You qualify for a loyalty discount! '
                                'Enable Member Discount below.',
                            style: TextStyle(
                                color: Colors.green,
                                fontWeight: FontWeight.w600,
                                fontSize: 13),
                          ),
                        ),
                      ],
                    ),
                  ),

                // ── Cart Items ─────────────────────────────────────
                const Text('Your Items',
                    style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: AppTheme.brown)),
                const SizedBox(height: 12),
                ...cart.cartItems.map((item) => OrderItemCard(
                  item: item,
                  quantity: item.quantity,
                  onAdd: (isAdd) {
                    if (isAdd) {
                      cart.addItem(item);
                    } else {
                      cart.removeItem(item.id);
                    }
                  },
                )),

                const SizedBox(height: 24),

                // ── Tip Slider (NEW UI ELEMENT) ────────────────────
                // [NEW UI ELEMENT] Slider — not covered in Module 2
                Card(
                  child: Padding(
                    padding: const EdgeInsets.all(18),
                    child: Column(
                      crossAxisAlignment:
                      CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            const Icon(
                                Icons.volunteer_activism,
                                color: AppTheme.brownLight,
                                size: 20),
                            const SizedBox(width: 8),
                            const Text('Add a Tip',
                                style: TextStyle(
                                    fontSize: 16,
                                    fontWeight:
                                    FontWeight.bold)),
                            const Spacer(),
                            Container(
                              padding:
                              const EdgeInsets.symmetric(
                                  horizontal: 12,
                                  vertical: 4),
                              decoration: BoxDecoration(
                                color: AppTheme.cream,
                                borderRadius:
                                BorderRadius.circular(20),
                              ),
                              child: Text(
                                '${cart.tipPercent.toInt()}%  •  '
                                    '\$${cart.tipAmount.toStringAsFixed(2)}',
                                style: const TextStyle(
                                    fontWeight: FontWeight.bold,
                                    color: AppTheme.brownLight,
                                    fontSize: 13),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 8),
                        SliderTheme(
                          data: SliderTheme.of(context)
                              .copyWith(
                            activeTrackColor:
                            AppTheme.brownLight,
                            inactiveTrackColor:
                            const Color(0xFFFFE0CC),
                            thumbColor: AppTheme.brown,
                            overlayColor:
                            const Color(0x226B3F1A),
                            trackHeight: 4,
                          ),
                          child: Slider(
                            value: cart.tipPercent,
                            min: 0,
                            max: 30,
                            divisions: 6,
                            label:
                            '${cart.tipPercent.toInt()}%',
                            onChanged: cart.setTipPercent,
                          ),
                        ),
                        const Row(
                          mainAxisAlignment:
                          MainAxisAlignment.spaceBetween,
                          children: [
                            Text('0%',
                                style: TextStyle(
                                    color: Colors.grey,
                                    fontSize: 12)),
                            Text('15%',
                                style: TextStyle(
                                    color: Colors.grey,
                                    fontSize: 12)),
                            Text('30%',
                                style: TextStyle(
                                    color: Colors.grey,
                                    fontSize: 12)),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),

                const SizedBox(height: 12),

                // ── Member Discount Toggle ─────────────────────────
                Card(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 18, vertical: 12),
                    child: Row(
                      children: [
                        Container(
                          width: 42,
                          height: 42,
                          decoration: BoxDecoration(
                            color: AppTheme.cream,
                            borderRadius:
                            BorderRadius.circular(10),
                          ),
                          child: const Icon(
                              Icons.card_membership,
                              color: AppTheme.brownLight,
                              size: 22),
                        ),
                        const SizedBox(width: 14),
                        const Expanded(
                          child: Column(
                            crossAxisAlignment:
                            CrossAxisAlignment.start,
                            children: [
                              Text('Member Discount',
                                  style: TextStyle(
                                      fontSize: 15,
                                      fontWeight:
                                      FontWeight.bold)),
                              Text(
                                  'Save 10% on your entire order',
                                  style: TextStyle(
                                      color: Colors.grey,
                                      fontSize: 12)),
                            ],
                          ),
                        ),
                        Switch(
                          value: cart.memberDiscount,
                          activeThumbColor: Colors.white,
                          activeTrackColor:
                          AppTheme.brownLight,
                          onChanged: cart.setMemberDiscount,
                        ),
                      ],
                    ),
                  ),
                ),

                const SizedBox(height: 24),

                // ── Order Summary ──────────────────────────────────
                OrderSummaryCard(
                  subtotal: cart.subtotal,
                  tipAmount: cart.tipAmount,
                  tipPercent: cart.tipPercent,
                  discount: cart.discount,
                  total: cart.total,
                  memberDiscount: cart.memberDiscount,
                ),

                const SizedBox(height: 20),

                // ── Checkout Button ────────────────────────────────
                SizedBox(
                  width: double.infinity,
                  height: 56,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppTheme.brown,
                      foregroundColor: Colors.white,
                      shape: RoundedRectangleBorder(
                          borderRadius:
                          BorderRadius.circular(16)),
                      elevation: 3,
                    ),
                    onPressed: () => Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => const CheckoutScreen(),
                      ),
                    ),
                    child: const Row(
                      mainAxisAlignment:
                      MainAxisAlignment.center,
                      children: [
                        Icon(Icons.lock, size: 18),
                        SizedBox(width: 10),
                        Text('Proceed to Checkout',
                            style: TextStyle(
                                fontSize: 16,
                                fontWeight:
                                FontWeight.bold)),
                      ],
                    ),
                  ),
                ),

                const SizedBox(height: 10),
                // Stripe trust badge
                Center(
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Icon(Icons.security,
                          size: 14, color: Colors.grey),
                      const SizedBox(width: 4),
                      Text(
                        'Secured by Stripe',
                        style: TextStyle(
                            color: Colors.grey.shade500,
                            fontSize: 12),
                      ),
                    ],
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

// ── Empty Cart Widget ─────────────────────────────────────────────────────────

class _EmptyCart extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Icon(Icons.shopping_cart_outlined,
              size: 80, color: Colors.grey),
          const SizedBox(height: 16),
          const Text('Your cart is empty',
              style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: AppTheme.brown)),
          const SizedBox(height: 8),
          const Text(
              'Browse categories and add items to get started',
              style: TextStyle(color: Colors.grey),
              textAlign: TextAlign.center),
          const SizedBox(height: 24),
          ElevatedButton.icon(
            style: ElevatedButton.styleFrom(
              backgroundColor: AppTheme.brown,
              foregroundColor: Colors.white,
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12)),
            ),
            onPressed: () => Navigator.pop(context),
            icon: const Icon(Icons.storefront),
            label: const Text('Browse Categories'),
          ),
        ],
      ),
    );
  }
}