// =============================================================================
// screens/cart_screen.dart
// Cart review — tip slider, member discount, order summary
// Place Order → payment card → confirmation → PDF invoice
// =============================================================================

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/payment_card.dart';
import '../models/user_session.dart';
import '../services/app_theme.dart';
import '../services/cart_provider.dart';
import '../services/pdf_service.dart';
import '../widgets/shared_widgets.dart';
import '../widgets/payment_card_widget.dart';

class CartScreen extends StatefulWidget {
  const CartScreen({super.key});

  @override
  State<CartScreen> createState() => _CartScreenState();
}

class _CartScreenState extends State<CartScreen> {
  // Current payment card — prefilled with dummy card
  PaymentCard _paymentCard = PaymentCard.dummy;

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
            // User avatar in cart AppBar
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

                // ── Payment Card Section ───────────────────────────
                const Text('Payment',
                    style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: AppTheme.brown)),
                const SizedBox(height: 12),
                Card(
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: PaymentCardWidget(
                      initialCard: _paymentCard,
                      onCardChanged: (card) {
                        setState(() => _paymentCard = card);
                      },
                    ),
                  ),
                ),

                const SizedBox(height: 20),

                // ── Place Order Button ─────────────────────────────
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
                    onPressed: () =>
                        _placeOrder(context, cart, _paymentCard),
                    child: const Row(
                      mainAxisAlignment:
                      MainAxisAlignment.center,
                      children: [
                        Icon(Icons.pets, size: 20),
                        SizedBox(width: 10),
                        Text('Place Order & Get Invoice',
                            style: TextStyle(
                                fontSize: 16,
                                fontWeight:
                                FontWeight.bold)),
                      ],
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

  void _placeOrder(BuildContext context, CartProvider cart,
      PaymentCard card) {
    final orderNumber =
    DateTime.now().millisecondsSinceEpoch.toString().substring(7);
    final orderDate = DateTime.now();
    final dateStr =
        '${orderDate.day}/${orderDate.month}/${orderDate.year}  '
        '${orderDate.hour.toString().padLeft(2, '0')}:'
        '${orderDate.minute.toString().padLeft(2, '0')}';
    final purchasedItems = cart.cartItems;

    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(24)),
        titlePadding: const EdgeInsets.fromLTRB(20, 20, 20, 0),
        contentPadding: const EdgeInsets.fromLTRB(20, 12, 20, 0),
        // ── Title ───────────────────────────────────────────────────
        title: Column(
          children: [
            // User avatar
            ClipOval(
              child: Image.asset(
                UserSession.current.avatarPath,
                width: 70,
                height: 70,
                fit: BoxFit.cover,
              ),
            ),
            const SizedBox(height: 8),
            // Username badge
            Container(
              padding: const EdgeInsets.symmetric(
                  horizontal: 14, vertical: 4),
              decoration: BoxDecoration(
                color: AppTheme.cream,
                borderRadius: BorderRadius.circular(20),
              ),
              child: Text(
                UserSession.current.username,
                style: const TextStyle(
                  color: AppTheme.brown,
                  fontWeight: FontWeight.bold,
                  fontSize: 13,
                  letterSpacing: 1.5,
                ),
              ),
            ),
            const SizedBox(height: 8),
            const Icon(Icons.check_circle_rounded,
                color: Colors.green, size: 44),
            const SizedBox(height: 8),
            const Text('Thank You!',
                style: TextStyle(
                    fontWeight: FontWeight.bold, fontSize: 22)),
            const SizedBox(height: 4),
            Text('Order #$orderNumber',
                style: const TextStyle(
                    color: Colors.grey, fontSize: 13)),
            Text(dateStr,
                style: const TextStyle(
                    color: Colors.grey, fontSize: 12)),
          ],
        ),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 12),

              // ── Thank you message ──────────────────────────────────
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: Colors.green.shade50,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: Colors.green.shade200),
                ),
                child: const Text(
                  'We truly appreciate your purchase at Paw & Play! '
                      'Your furry friends are lucky to have such a caring owner. '
                      'We hope they enjoy every item!',
                  style: TextStyle(fontSize: 13, color: Colors.black87),
                  textAlign: TextAlign.center,
                ),
              ),

              const SizedBox(height: 14),

              // ── Purchase Summary ───────────────────────────────────
              const Text('Purchase Summary',
                  style: TextStyle(
                      fontWeight: FontWeight.bold, fontSize: 14)),
              const SizedBox(height: 8),
              Container(
                decoration: BoxDecoration(
                  color: AppTheme.cream,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Column(
                  children: [
                    ...purchasedItems.map((item) => Padding(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 14, vertical: 8),
                      child: Row(
                        children: [
                          Container(
                            width: 32,
                            height: 32,
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius:
                              BorderRadius.circular(8),
                            ),
                            child: item.imagePath != null
                                ? ClipRRect(
                              borderRadius:
                              BorderRadius.circular(8),
                              child: Image.asset(
                                item.imagePath!,
                                fit: BoxFit.cover,
                              ),
                            )
                                : const Icon(Icons.pets,
                                color: AppTheme.brownLight,
                                size: 18),
                          ),
                          const SizedBox(width: 10),
                          Expanded(
                            child: Text(
                              '${item.name}  ×${item.quantity}',
                              style: const TextStyle(
                                  fontSize: 12),
                            ),
                          ),
                          Text(
                            '\$${item.subtotal.toStringAsFixed(2)}',
                            style: const TextStyle(
                                fontWeight: FontWeight.w600,
                                fontSize: 12),
                          ),
                        ],
                      ),
                    )),
                    const Divider(height: 1),
                    Padding(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 14, vertical: 10),
                      child: Row(
                        mainAxisAlignment:
                        MainAxisAlignment.spaceBetween,
                        children: [
                          const Text('Total Paid',
                              style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 14)),
                          Text(
                            '\$${cart.total.toStringAsFixed(2)}',
                            style: const TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 16,
                                color: AppTheme.brownLight),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 14),

              // ── Payment Info ───────────────────────────────────────
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: AppTheme.cream,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 10, vertical: 6),
                      decoration: BoxDecoration(
                        gradient: const LinearGradient(
                          colors: [
                            Color(0xFF6B3F1A),
                            Color(0xFFE07B39)
                          ],
                        ),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Text(
                        card.cardType,
                        style: const TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                            fontSize: 11,
                            letterSpacing: 1),
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(card.cardHolder,
                              style: const TextStyle(
                                  fontWeight: FontWeight.w600,
                                  fontSize: 12)),
                          Text(
                            '**** **** **** ${card.lastFour}',
                            style: const TextStyle(
                                color: Colors.grey, fontSize: 12),
                          ),
                        ],
                      ),
                    ),
                    const Icon(Icons.check_circle,
                        color: Colors.green, size: 18),
                  ],
                ),
              ),

              const SizedBox(height: 14),

              // ── Rating Request ─────────────────────────────────────
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Colors.amber.shade50,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: Colors.amber.shade200),
                ),
                child: Column(
                  children: [
                    const Text('Enjoying Paw & Play?',
                        style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 13)),
                    const SizedBox(height: 6),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: List.generate(
                        5,
                            (i) => const Icon(Icons.star_rounded,
                            color: Colors.amber, size: 28),
                      ),
                    ),
                    const SizedBox(height: 4),
                    const Text(
                      'Please leave us a rating & review!\nYour feedback helps us serve you better.',
                      style: TextStyle(
                          fontSize: 11, color: Colors.black54),
                      textAlign: TextAlign.center,
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 14),

              // ── Contact / Support ──────────────────────────────────
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: AppTheme.brown.withValues(alpha: 0.07),
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(
                      color: AppTheme.brown.withValues(alpha: 0.2)),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Row(
                      children: [
                        Icon(Icons.support_agent,
                            color: AppTheme.brown, size: 16),
                        SizedBox(width: 6),
                        Text('Need Help?',
                            style: TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 13,
                                color: AppTheme.brown)),
                      ],
                    ),
                    const SizedBox(height: 6),
                    const Text(
                      'If you have any issues with your order,\n'
                          'please reach out to:',
                      style: TextStyle(
                          fontSize: 12, color: Colors.black54),
                    ),
                    const SizedBox(height: 6),
                    const Text('Jahidul Arafat',
                        style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 13,
                            color: AppTheme.brown)),
                    const Text('Owner, Paw & Play Pet Supplies',
                        style: TextStyle(
                            fontSize: 11, color: Colors.black54)),
                    const SizedBox(height: 4),
                    Row(
                      children: [
                        const Icon(Icons.phone,
                            size: 14, color: AppTheme.brownLight),
                        const SizedBox(width: 6),
                        const Text('+1 334.733.3544',
                            style: TextStyle(
                                fontSize: 13,
                                fontWeight: FontWeight.w600,
                                color: AppTheme.brownLight)),
                      ],
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 8),
            ],
          ),
        ),

        // ── Actions ──────────────────────────────────────────────────
        actionsAlignment: MainAxisAlignment.center,
        actionsPadding:
        const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        actions: [
          // Close without invoice
          OutlinedButton(
            style: OutlinedButton.styleFrom(
              side: const BorderSide(color: AppTheme.brown),
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12)),
            ),
            onPressed: () {
              Navigator.pop(ctx);
              cart.clearCart();
              Navigator.popUntil(context, (r) => r.isFirst);
            },
            child: const Text('Close',
                style: TextStyle(color: AppTheme.brown)),
          ),
          const SizedBox(width: 8),
          // Download Invoice
          ElevatedButton.icon(
            style: ElevatedButton.styleFrom(
              backgroundColor: AppTheme.brown,
              foregroundColor: Colors.white,
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12)),
            ),
            onPressed: () async {
              Navigator.pop(ctx);
              // Capture navigator before async gap
              final navigator = Navigator.of(context);
              await PdfService.generateAndShowInvoice(
                context: context,
                cart: cart,
                orderNumber: orderNumber,
                orderDate: orderDate,
                card: card,
              );
              cart.clearCart();
              navigator.popUntil((r) => r.isFirst);
            },
            icon: const Icon(Icons.picture_as_pdf, size: 18),
            label: const Text('Get Invoice'),
          ),
        ],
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
          const Text('Browse categories and add items to get started',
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