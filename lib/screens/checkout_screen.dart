// =============================================================================
// screens/checkout_screen.dart
// Stripe-style professional checkout flow
// Step 1: Order Review → Step 2: Payment → Step 3: Confirmation
// =============================================================================

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';
import '../models/payment_card.dart';
import '../models/user_session.dart';
import '../services/app_theme.dart';
import '../services/cart_provider.dart';
import '../services/pdf_service.dart';
import '../widgets/shared_widgets.dart';

class CheckoutScreen extends StatefulWidget {
  const CheckoutScreen({super.key});

  @override
  State<CheckoutScreen> createState() => _CheckoutScreenState();
}

class _CheckoutScreenState extends State<CheckoutScreen> {
  int _currentStep = 0; // 0=Review, 1=Payment, 2=Confirm
  PaymentCard _paymentCard = PaymentCard.dummy;
  bool _isProcessing = false;
  String? _orderNumber;
  DateTime? _orderDate;

  final _cardNumberCtrl =
      TextEditingController(text: '4532 1234 5678 9010');
  final _holderCtrl =
      TextEditingController(text: 'Jahidul Arafat');
  final _expiryCtrl = TextEditingController(text: '12/28');
  final _cvvCtrl    = TextEditingController(text: '123');
  bool _showCvv = false;

  @override
  void dispose() {
    _cardNumberCtrl.dispose();
    _holderCtrl.dispose();
    _expiryCtrl.dispose();
    _cvvCtrl.dispose();
    super.dispose();
  }

  String _detectType(String number) {
    final n = number.replaceAll(' ', '');
    if (n.startsWith('4')) return 'Visa';
    if (n.startsWith('5')) return 'Mastercard';
    if (n.startsWith('3')) return 'Amex';
    return 'Card';
  }

  void _syncCard() {
    setState(() {
      _paymentCard = PaymentCard(
        cardHolder: _holderCtrl.text,
        cardNumber: _cardNumberCtrl.text,
        expiry: _expiryCtrl.text,
        cvv: _cvvCtrl.text,
        cardType: _detectType(_cardNumberCtrl.text),
      );
    });
  }

  Future<void> _processPayment(CartProvider cart) async {
    setState(() => _isProcessing = true);
    // Simulate Stripe processing delay
    await Future.delayed(const Duration(seconds: 2));
    _orderNumber =
        DateTime.now().millisecondsSinceEpoch.toString().substring(7);
    _orderDate = DateTime.now();
    setState(() {
      _isProcessing = false;
      _currentStep = 2;
    });
  }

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
          leading: _currentStep == 2
              ? const SizedBox.shrink()
              : BackButton(
                  color: Colors.white,
                  onPressed: () {
                    if (_currentStep > 0) {
                      setState(() => _currentStep--);
                    } else {
                      Navigator.pop(context);
                    }
                  },
                ),
          title: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text('Checkout',
                  style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 17,
                      color: Colors.white)),
              Text(
                _currentStep == 0
                    ? 'Step 1 of 3 — Review'
                    : _currentStep == 1
                        ? 'Step 2 of 3 — Payment'
                        : 'Step 3 of 3 — Confirmed',
                style: const TextStyle(
                    fontSize: 11, color: Colors.white60),
              ),
            ],
          ),
          actions: [
            Padding(
              padding: const EdgeInsets.only(right: 12),
              child: Row(
                children: [
                  Text(UserSession.current.username,
                      style: const TextStyle(
                          color: Colors.white70,
                          fontSize: 12,
                          fontWeight: FontWeight.bold)),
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
        body: Column(
          children: [
            // ── Step Indicator ───────────────────────────────────────
            _StepIndicator(currentStep: _currentStep),

            // ── Step Content ─────────────────────────────────────────
            Expanded(
              child: _currentStep == 0
                  ? _buildReviewStep(cart)
                  : _currentStep == 1
                      ? _buildPaymentStep(cart)
                      : _buildConfirmationStep(cart),
            ),
          ],
        ),
      ),
    );
  }

  // ═══════════════════════════════════════════════════════════════════
  // STEP 1: ORDER REVIEW
  // ═══════════════════════════════════════════════════════════════════

  Widget _buildReviewStep(CartProvider cart) {
    return SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // ── User greeting ──────────────────────────────────────
            _UserGreetingCard(),
            const SizedBox(height: 16),

            // ── Items ──────────────────────────────────────────────
            const Text('Order Items',
                style: TextStyle(
                    fontSize: 17,
                    fontWeight: FontWeight.bold,
                    color: AppTheme.brown)),
            const SizedBox(height: 10),
            ...cart.cartItems.map((item) => Card(
                  margin: const EdgeInsets.only(bottom: 10),
                  child: Padding(
                    padding: const EdgeInsets.all(12),
                    child: Row(
                      children: [
                        Container(
                          width: 52,
                          height: 52,
                          decoration: BoxDecoration(
                            color: AppTheme.cream,
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: item.imagePath != null
                              ? ClipRRect(
                                  borderRadius:
                                      BorderRadius.circular(10),
                                  child: Image.asset(item.imagePath!,
                                      fit: BoxFit.cover))
                              : const Icon(Icons.pets,
                                  color: AppTheme.brownLight,
                                  size: 26),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment:
                                CrossAxisAlignment.start,
                            children: [
                              Text(item.name,
                                  style: const TextStyle(
                                      fontWeight: FontWeight.bold,
                                      fontSize: 13)),
                              Text(item.description,
                                  style: const TextStyle(
                                      color: Colors.grey,
                                      fontSize: 11)),
                            ],
                          ),
                        ),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.end,
                          children: [
                            Text('×${item.quantity}',
                                style: const TextStyle(
                                    color: Colors.grey,
                                    fontSize: 12)),
                            Text(
                                '\$${item.subtotal.toStringAsFixed(2)}',
                                style: const TextStyle(
                                    fontWeight: FontWeight.bold,
                                    color: AppTheme.brownLight,
                                    fontSize: 14)),
                          ],
                        ),
                      ],
                    ),
                  ),
                )),

            const SizedBox(height: 16),

            // ── Order Totals ────────────────────────────────────────
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  children: [
                    _TotalRow('Subtotal',
                        '\$${cart.subtotal.toStringAsFixed(2)}'),
                    _TotalRow(
                        'Tip (${cart.tipPercent.toInt()}%)',
                        '\$${cart.tipAmount.toStringAsFixed(2)}'),
                    if (cart.memberDiscount)
                      _TotalRow(
                          'Member Discount',
                          '-\$${cart.discount.toStringAsFixed(2)}',
                          color: Colors.green),
                    const Divider(height: 20),
                    Row(
                      mainAxisAlignment:
                          MainAxisAlignment.spaceBetween,
                      children: [
                        const Text('Total',
                            style: TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 17)),
                        Text(
                          '\$${cart.total.toStringAsFixed(2)}',
                          style: const TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 20,
                              color: AppTheme.brownLight),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 20),

            // ── Continue to Payment ─────────────────────────────────
            _PrimaryButton(
              label: 'Continue to Payment',
              icon: Icons.lock_outline,
              onPressed: () => setState(() => _currentStep = 1),
            ),
            const SizedBox(height: 12),
            Center(
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: const [
                  Icon(Icons.security, size: 14, color: Colors.grey),
                  SizedBox(width: 4),
                  Text('Secured by Stripe',
                      style:
                          TextStyle(color: Colors.grey, fontSize: 12)),
                ],
              ),
            ),
            const SizedBox(height: 24),
          ],
        ),
      ),
    );
  }

  // ═══════════════════════════════════════════════════════════════════
  // STEP 2: PAYMENT
  // ═══════════════════════════════════════════════════════════════════

  Widget _buildPaymentStep(CartProvider cart) {
    return SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // ── Stripe-style header ────────────────────────────────
            _StripeHeader(total: cart.total),
            const SizedBox(height: 20),

            // ── Visual Card Preview ────────────────────────────────
            _VisualCard(
              cardNumber: _cardNumberCtrl.text,
              cardHolder: _holderCtrl.text,
              expiry: _expiryCtrl.text,
              cardType: _detectType(_cardNumberCtrl.text),
            ),
            const SizedBox(height: 20),

            // ── Card Form ──────────────────────────────────────────
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text('Card Information',
                        style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 15,
                            color: AppTheme.brown)),
                    const SizedBox(height: 16),

                    // Card number
                    _StripeField(
                      controller: _cardNumberCtrl,
                      label: 'Card number',
                      hint: '1234 1234 1234 1234',
                      icon: Icons.credit_card,
                      keyboardType: TextInputType.number,
                      inputFormatters: [
                        FilteringTextInputFormatter.digitsOnly,
                        _CardNumberFormatter(),
                      ],
                      maxLength: 19,
                      onChanged: (_) => _syncCard(),
                    ),
                    const SizedBox(height: 12),

                    // Expiry + CVV
                    Row(
                      children: [
                        Expanded(
                          child: _StripeField(
                            controller: _expiryCtrl,
                            label: 'Expiry date',
                            hint: 'MM / YY',
                            icon: Icons.date_range_outlined,
                            keyboardType: TextInputType.number,
                            inputFormatters: [
                              FilteringTextInputFormatter.digitsOnly,
                              _ExpiryFormatter(),
                            ],
                            maxLength: 5,
                            onChanged: (_) => _syncCard(),
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: _StripeField(
                            controller: _cvvCtrl,
                            label: 'CVC',
                            hint: '•••',
                            icon: Icons.lock_outline,
                            keyboardType: TextInputType.number,
                            obscureText: !_showCvv,
                            inputFormatters: [
                              FilteringTextInputFormatter.digitsOnly,
                            ],
                            maxLength: 3,
                            suffix: GestureDetector(
                              onTap: () => setState(
                                  () => _showCvv = !_showCvv),
                              child: Icon(
                                _showCvv
                                    ? Icons.visibility_off
                                    : Icons.visibility,
                                size: 18,
                                color: Colors.grey,
                              ),
                            ),
                            onChanged: (_) => _syncCard(),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),

                    // Cardholder name
                    _StripeField(
                      controller: _holderCtrl,
                      label: 'Name on card',
                      hint: 'Full name',
                      icon: Icons.person_outline,
                      onChanged: (_) => _syncCard(),
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 16),

            // ── Accepted Cards ─────────────────────────────────────
            Card(
              child: Padding(
                padding: const EdgeInsets.symmetric(
                    horizontal: 16, vertical: 12),
                child: Row(
                  children: [
                    const Icon(Icons.security,
                        color: Colors.grey, size: 18),
                    const SizedBox(width: 8),
                    const Text('Accepted cards',
                        style: TextStyle(
                            color: Colors.grey, fontSize: 12)),
                    const Spacer(),
                    ...[
                      ('VISA', const Color(0xFF1A1F71)),
                      ('MC', const Color(0xFFEB001B)),
                      ('AMEX', const Color(0xFF007BC1)),
                    ].map((c) => Container(
                          margin: const EdgeInsets.only(left: 6),
                          padding: const EdgeInsets.symmetric(
                              horizontal: 8, vertical: 3),
                          decoration: BoxDecoration(
                            color: c.$2,
                            borderRadius: BorderRadius.circular(4),
                          ),
                          child: Text(c.$1,
                              style: const TextStyle(
                                  color: Colors.white,
                                  fontSize: 10,
                                  fontWeight: FontWeight.bold,
                                  letterSpacing: 0.5)),
                        )),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 20),

            // ── Pay Button ─────────────────────────────────────────
            _isProcessing
                ? _ProcessingButton(total: cart.total)
                : _PrimaryButton(
                    label:
                        'Pay \$${cart.total.toStringAsFixed(2)}',
                    icon: Icons.lock,
                    onPressed: () => _processPayment(cart),
                  ),

            const SizedBox(height: 12),
            // Stripe branding
            Center(
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Icon(Icons.bolt,
                      size: 14, color: Colors.grey),
                  const SizedBox(width: 4),
                  const Text('Powered by ',
                      style: TextStyle(
                          color: Colors.grey, fontSize: 12)),
                  Text('stripe',
                      style: TextStyle(
                          color: Colors.grey.shade600,
                          fontSize: 14,
                          fontWeight: FontWeight.bold,
                          letterSpacing: 1)),
                ],
              ),
            ),
            const SizedBox(height: 24),
          ],
        ),
      ),
    );
  }

  // ═══════════════════════════════════════════════════════════════════
  // STEP 3: CONFIRMATION
  // ═══════════════════════════════════════════════════════════════════

  Widget _buildConfirmationStep(CartProvider cart) {
    final dateStr = _orderDate != null
        ? '${_orderDate!.day}/${_orderDate!.month}/${_orderDate!.year}  '
            '${_orderDate!.hour.toString().padLeft(2, '0')}:'
            '${_orderDate!.minute.toString().padLeft(2, '0')}'
        : '';

    return SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            const SizedBox(height: 8),

            // ── Success Header ─────────────────────────────────────
            Card(
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Column(
                  children: [
                    ClipOval(
                      child: Image.asset(
                        UserSession.current.avatarPath,
                        width: 70,
                        height: 70,
                        fit: BoxFit.cover,
                      ),
                    ),
                    const SizedBox(height: 10),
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
                            letterSpacing: 1.5),
                      ),
                    ),
                    const SizedBox(height: 16),
                    Container(
                      width: 64,
                      height: 64,
                      decoration: const BoxDecoration(
                        color: Colors.green,
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(Icons.check,
                          color: Colors.white, size: 36),
                    ),
                    const SizedBox(height: 12),
                    const Text('Payment Successful!',
                        style: TextStyle(
                            fontSize: 22,
                            fontWeight: FontWeight.bold,
                            color: AppTheme.brown)),
                    const SizedBox(height: 4),
                    Text('Order #$_orderNumber',
                        style: const TextStyle(
                            color: Colors.grey, fontSize: 13)),
                    Text(dateStr,
                        style: const TextStyle(
                            color: Colors.grey, fontSize: 12)),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 12),

            // ── Thank you message ──────────────────────────────────
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  children: [
                    const Icon(Icons.favorite,
                        color: Colors.red, size: 28),
                    const SizedBox(height: 8),
                    const Text(
                      'We truly appreciate your purchase at Paw & Play! '
                      'Your furry friends are lucky to have such a caring owner.',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                          fontSize: 13, color: Colors.black87),
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 12),

            // ── Purchase Summary ───────────────────────────────────
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text('Purchase Summary',
                        style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 15,
                            color: AppTheme.brown)),
                    const SizedBox(height: 12),
                    ...cart.cartItems.map((item) => Padding(
                          padding:
                              const EdgeInsets.symmetric(vertical: 5),
                          child: Row(
                            children: [
                              Container(
                                width: 32,
                                height: 32,
                                decoration: BoxDecoration(
                                  color: AppTheme.cream,
                                  borderRadius:
                                      BorderRadius.circular(8),
                                ),
                                child: item.imagePath != null
                                    ? ClipRRect(
                                        borderRadius:
                                            BorderRadius.circular(8),
                                        child: Image.asset(
                                            item.imagePath!,
                                            fit: BoxFit.cover))
                                    : const Icon(Icons.pets,
                                        color: AppTheme.brownLight,
                                        size: 18),
                              ),
                              const SizedBox(width: 10),
                              Expanded(
                                child: Text(
                                    '${item.name} ×${item.quantity}',
                                    style: const TextStyle(
                                        fontSize: 12)),
                              ),
                              Text(
                                  '\$${item.subtotal.toStringAsFixed(2)}',
                                  style: const TextStyle(
                                      fontWeight: FontWeight.w600,
                                      fontSize: 12)),
                            ],
                          ),
                        )),
                    const Divider(),
                    _TotalRow('Subtotal',
                        '\$${cart.subtotal.toStringAsFixed(2)}'),
                    _TotalRow(
                        'Tip (${cart.tipPercent.toInt()}%)',
                        '\$${cart.tipAmount.toStringAsFixed(2)}'),
                    if (cart.memberDiscount)
                      _TotalRow(
                          'Member Discount (10%)',
                          '-\$${cart.discount.toStringAsFixed(2)}',
                          color: Colors.green),
                    const Divider(),
                    Row(
                      mainAxisAlignment:
                          MainAxisAlignment.spaceBetween,
                      children: [
                        const Text('Total Paid',
                            style: TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 16)),
                        Text(
                            '\$${cart.total.toStringAsFixed(2)}',
                            style: const TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 18,
                                color: AppTheme.brownLight)),
                      ],
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 12),

            // ── Payment Card Used ──────────────────────────────────
            Card(
              child: Padding(
                padding: const EdgeInsets.all(14),
                child: Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 10, vertical: 5),
                      decoration: BoxDecoration(
                        gradient: const LinearGradient(colors: [
                          Color(0xFF6B3F1A),
                          Color(0xFFE07B39)
                        ]),
                        borderRadius: BorderRadius.circular(6),
                      ),
                      child: Text(_paymentCard.cardType,
                          style: const TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                              fontSize: 11,
                              letterSpacing: 1)),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(_paymentCard.cardHolder,
                              style: const TextStyle(
                                  fontWeight: FontWeight.w600,
                                  fontSize: 13)),
                          Text(
                              '**** **** **** ${_paymentCard.lastFour}',
                              style: const TextStyle(
                                  color: Colors.grey, fontSize: 12)),
                        ],
                      ),
                    ),
                    const Icon(Icons.check_circle,
                        color: Colors.green, size: 22),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 12),

            // ── Rating ─────────────────────────────────────────────
            Card(
              child: Padding(
                padding: const EdgeInsets.all(14),
                child: Column(
                  children: [
                    const Text('Enjoying Paw & Play?',
                        style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 14)),
                    const SizedBox(height: 8),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: List.generate(
                          5,
                          (_) => const Icon(Icons.star_rounded,
                              color: Colors.amber, size: 30)),
                    ),
                    const SizedBox(height: 6),
                    const Text(
                      'Please leave us a rating & review!\nYour feedback helps us serve you better.',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                          fontSize: 12, color: Colors.black54),
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 12),

            // ── Support ────────────────────────────────────────────
            Card(
              child: Padding(
                padding: const EdgeInsets.all(14),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Row(
                      children: [
                        Icon(Icons.support_agent,
                            color: AppTheme.brown, size: 18),
                        SizedBox(width: 8),
                        Text('Need Help?',
                            style: TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 14,
                                color: AppTheme.brown)),
                      ],
                    ),
                    const SizedBox(height: 8),
                    const Text(
                        'If you have any issues with your order,\nplease reach out to:',
                        style: TextStyle(
                            fontSize: 12, color: Colors.black54)),
                    const SizedBox(height: 6),
                    const Text('Jahidul Arafat',
                        style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 14,
                            color: AppTheme.brown)),
                    const Text('Owner, Paw & Play Pet Supplies',
                        style: TextStyle(
                            fontSize: 11, color: Colors.black54)),
                    const SizedBox(height: 4),
                    Row(
                      children: const [
                        Icon(Icons.phone,
                            size: 15, color: AppTheme.brownLight),
                        SizedBox(width: 6),
                        Text('+1 334.733.3544',
                            style: TextStyle(
                                fontSize: 14,
                                fontWeight: FontWeight.w600,
                                color: AppTheme.brownLight)),
                      ],
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 20),

            // ── Actions ────────────────────────────────────────────
            Row(
              children: [
                Expanded(
                  child: OutlinedButton.icon(
                    style: OutlinedButton.styleFrom(
                      side: const BorderSide(color: AppTheme.brown),
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12)),
                      padding: const EdgeInsets.symmetric(vertical: 14),
                    ),
                    onPressed: () {
                      cart.clearCart();
                      Navigator.popUntil(context, (r) => r.isFirst);
                    },
                    icon: const Icon(Icons.home_outlined,
                        color: AppTheme.brown, size: 18),
                    label: const Text('Home',
                        style: TextStyle(color: AppTheme.brown)),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  flex: 2,
                  child: ElevatedButton.icon(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppTheme.brown,
                      foregroundColor: Colors.white,
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12)),
                      padding: const EdgeInsets.symmetric(vertical: 14),
                    ),
                    onPressed: () async {
                      await PdfService.generateAndShowInvoice(
                        context: context,
                        cart: cart,
                        orderNumber: _orderNumber ?? '000000',
                        orderDate: _orderDate ?? DateTime.now(),
                        card: _paymentCard,
                      );
                      cart.clearCart();
                      if (context.mounted) {
                        Navigator.popUntil(context, (r) => r.isFirst);
                      }
                    },
                    icon: const Icon(Icons.picture_as_pdf, size: 18),
                    label: const Text('Get Invoice',
                        style: TextStyle(fontWeight: FontWeight.bold)),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 32),
          ],
        ),
      ),
    );
  }
}

// =============================================================================
// SUPPORTING WIDGETS
// =============================================================================

// ── Step Indicator ────────────────────────────────────────────────────────────

class _StepIndicator extends StatelessWidget {
  final int currentStep;
  const _StepIndicator({required this.currentStep});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.white.withValues(alpha: 0.85),
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
      child: Row(
        children: [
          _StepDot(index: 0, current: currentStep, label: 'Review'),
          _StepLine(active: currentStep >= 1),
          _StepDot(index: 1, current: currentStep, label: 'Payment'),
          _StepLine(active: currentStep >= 2),
          _StepDot(index: 2, current: currentStep, label: 'Done'),
        ],
      ),
    );
  }
}

class _StepDot extends StatelessWidget {
  final int index;
  final int current;
  final String label;

  const _StepDot(
      {required this.index, required this.current, required this.label});

  @override
  Widget build(BuildContext context) {
    final done    = current > index;
    final active  = current == index;

    return Column(
      children: [
        Container(
          width: 28,
          height: 28,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: done
                ? Colors.green
                : active
                    ? AppTheme.brown
                    : Colors.grey.shade300,
          ),
          child: Center(
            child: done
                ? const Icon(Icons.check, color: Colors.white, size: 16)
                : Text('${index + 1}',
                    style: TextStyle(
                        color: active ? Colors.white : Colors.grey,
                        fontWeight: FontWeight.bold,
                        fontSize: 13)),
          ),
        ),
        const SizedBox(height: 4),
        Text(label,
            style: TextStyle(
                fontSize: 10,
                color: active ? AppTheme.brown : Colors.grey,
                fontWeight:
                    active ? FontWeight.bold : FontWeight.normal)),
      ],
    );
  }
}

class _StepLine extends StatelessWidget {
  final bool active;
  const _StepLine({required this.active});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        height: 2,
        margin: const EdgeInsets.only(bottom: 18),
        color: active ? AppTheme.brownLight : Colors.grey.shade300,
      ),
    );
  }
}

// ── User Greeting Card ────────────────────────────────────────────────────────

class _UserGreetingCard extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Row(
          children: [
            ClipOval(
              child: Image.asset(
                UserSession.current.avatarPath,
                width: 48,
                height: 48,
                fit: BoxFit.cover,
              ),
            ),
            const SizedBox(width: 12),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Hi, ${UserSession.current.username}!',
                    style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 15,
                        color: AppTheme.brown)),
                Text(UserSession.current.displayName,
                    style: const TextStyle(
                        color: Colors.grey, fontSize: 12)),
              ],
            ),
            const Spacer(),
            Container(
              padding: const EdgeInsets.symmetric(
                  horizontal: 10, vertical: 4),
              decoration: BoxDecoration(
                color: Colors.green.shade50,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: Colors.green.shade200),
              ),
              child: Text('Verified',
                  style: TextStyle(
                      color: Colors.green.shade700,
                      fontSize: 11,
                      fontWeight: FontWeight.bold)),
            ),
          ],
        ),
      ),
    );
  }
}

// ── Stripe Header ─────────────────────────────────────────────────────────────

class _StripeHeader extends StatelessWidget {
  final double total;
  const _StripeHeader({required this.total});

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          children: [
            Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                color: const Color(0xFF635BFF),
                borderRadius: BorderRadius.circular(8),
              ),
              child: const Center(
                child: Text('S',
                    style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                        fontSize: 20)),
              ),
            ),
            const SizedBox(width: 12),
            const Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Paw & Play Pet Supplies',
                    style: TextStyle(
                        fontWeight: FontWeight.bold, fontSize: 14)),
                Text('Secure payment via Stripe',
                    style:
                        TextStyle(color: Colors.grey, fontSize: 12)),
              ],
            ),
            const Spacer(),
            Text(
              '\$${total.toStringAsFixed(2)}',
              style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 18,
                  color: AppTheme.brown),
            ),
          ],
        ),
      ),
    );
  }
}

// ── Visual Card ───────────────────────────────────────────────────────────────

class _VisualCard extends StatelessWidget {
  final String cardNumber;
  final String cardHolder;
  final String expiry;
  final String cardType;

  const _VisualCard({
    required this.cardNumber,
    required this.cardHolder,
    required this.expiry,
    required this.cardType,
  });

  String _formatDisplay(String input) {
    final clean = input.replaceAll(' ', '');
    final buf   = StringBuffer();
    for (int i = 0; i < 16; i++) {
      if (i > 0 && i % 4 == 0) buf.write(' ');
      buf.write(i < clean.length ? clean[i] : '*');
    }
    return buf.toString();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: 175,
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Color(0xFF6B3F1A), Color(0xFFE07B39)],
        ),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Padding(
        padding: const EdgeInsets.all(22),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Container(
                  width: 38,
                  height: 26,
                  decoration: BoxDecoration(
                    color: Colors.amber.shade300,
                    borderRadius: BorderRadius.circular(4),
                  ),
                  child: const Icon(Icons.credit_card,
                      size: 14, color: Colors.brown),
                ),
                Container(
                  padding: const EdgeInsets.symmetric(
                      horizontal: 10, vertical: 3),
                  decoration: BoxDecoration(
                    color: Colors.white.withValues(alpha: 0.2),
                    borderRadius: BorderRadius.circular(6),
                  ),
                  child: Text(cardType,
                      style: const TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                          fontSize: 13,
                          letterSpacing: 1.5)),
                ),
              ],
            ),
            const Spacer(),
            Text(
              _formatDisplay(cardNumber),
              style: const TextStyle(
                  color: Colors.white,
                  fontSize: 17,
                  letterSpacing: 3,
                  fontWeight: FontWeight.w500),
            ),
            const SizedBox(height: 12),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text('CARD HOLDER',
                        style: TextStyle(
                            color: Colors.white60,
                            fontSize: 9,
                            letterSpacing: 1)),
                    Text(
                      cardHolder.isEmpty
                          ? 'YOUR NAME'
                          : cardHolder.toUpperCase(),
                      style: const TextStyle(
                          color: Colors.white,
                          fontSize: 12,
                          fontWeight: FontWeight.w600),
                    ),
                  ],
                ),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    const Text('EXPIRES',
                        style: TextStyle(
                            color: Colors.white60,
                            fontSize: 9,
                            letterSpacing: 1)),
                    Text(
                      expiry.isEmpty ? 'MM/YY' : expiry,
                      style: const TextStyle(
                          color: Colors.white,
                          fontSize: 12,
                          fontWeight: FontWeight.w600),
                    ),
                  ],
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

// ── Stripe Field ──────────────────────────────────────────────────────────────

class _StripeField extends StatelessWidget {
  final TextEditingController controller;
  final String label;
  final String hint;
  final IconData icon;
  final TextInputType? keyboardType;
  final List<TextInputFormatter>? inputFormatters;
  final int? maxLength;
  final bool obscureText;
  final Widget? suffix;
  final ValueChanged<String>? onChanged;

  const _StripeField({
    required this.controller,
    required this.label,
    required this.hint,
    required this.icon,
    this.keyboardType,
    this.inputFormatters,
    this.maxLength,
    this.obscureText = false,
    this.suffix,
    this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller,
      keyboardType: keyboardType,
      inputFormatters: inputFormatters,
      maxLength: maxLength,
      obscureText: obscureText,
      onChanged: onChanged,
      decoration: InputDecoration(
        labelText: label,
        hintText: hint,
        prefixIcon: Icon(icon, color: AppTheme.brownLight, size: 20),
        suffixIcon: suffix != null
            ? Padding(
                padding: const EdgeInsets.only(right: 12),
                child: suffix)
            : null,
        counterText: '',
        filled: true,
        fillColor: const Color(0xFFFAF5F0),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: const BorderSide(color: Color(0xFFE0D5CC)),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: const BorderSide(color: Color(0xFFE0D5CC)),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide:
              const BorderSide(color: AppTheme.brownLight, width: 2),
        ),
        contentPadding: const EdgeInsets.symmetric(
            horizontal: 14, vertical: 14),
      ),
    );
  }
}

// ── Primary Button ────────────────────────────────────────────────────────────

class _PrimaryButton extends StatelessWidget {
  final String label;
  final IconData icon;
  final VoidCallback onPressed;

  const _PrimaryButton({
    required this.label,
    required this.icon,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: 54,
      child: ElevatedButton.icon(
        style: ElevatedButton.styleFrom(
          backgroundColor: AppTheme.brown,
          foregroundColor: Colors.white,
          shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(14)),
          elevation: 2,
        ),
        onPressed: onPressed,
        icon: Icon(icon, size: 18),
        label: Text(label,
            style: const TextStyle(
                fontSize: 16, fontWeight: FontWeight.bold)),
      ),
    );
  }
}

// ── Processing Button ─────────────────────────────────────────────────────────

class _ProcessingButton extends StatelessWidget {
  final double total;
  const _ProcessingButton({required this.total});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: 54,
      decoration: BoxDecoration(
        color: AppTheme.brown.withValues(alpha: 0.7),
        borderRadius: BorderRadius.circular(14),
      ),
      child: const Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          SizedBox(
            width: 20,
            height: 20,
            child: CircularProgressIndicator(
                color: Colors.white, strokeWidth: 2),
          ),
          SizedBox(width: 12),
          Text('Processing payment...',
              style: TextStyle(
                  color: Colors.white,
                  fontSize: 16,
                  fontWeight: FontWeight.bold)),
        ],
      ),
    );
  }
}

// ── Total Row ─────────────────────────────────────────────────────────────────

class _TotalRow extends StatelessWidget {
  final String label;
  final String value;
  final Color? color;

  const _TotalRow(this.label, this.value, {this.color});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label,
              style: TextStyle(
                  color: color ?? Colors.grey.shade600, fontSize: 13)),
          Text(value,
              style: TextStyle(
                  color: color ?? Colors.black87,
                  fontWeight: FontWeight.w500,
                  fontSize: 13)),
        ],
      ),
    );
  }
}

// ── Card Number Formatter ─────────────────────────────────────────────────────

class _CardNumberFormatter extends TextInputFormatter {
  @override
  TextEditingValue formatEditUpdate(
      TextEditingValue o, TextEditingValue n) {
    final text = n.text.replaceAll(' ', '');
    final buf  = StringBuffer();
    for (int i = 0; i < text.length && i < 16; i++) {
      if (i > 0 && i % 4 == 0) buf.write(' ');
      buf.write(text[i]);
    }
    final f = buf.toString();
    return TextEditingValue(
        text: f, selection: TextSelection.collapsed(offset: f.length));
  }
}

// ── Expiry Formatter ──────────────────────────────────────────────────────────

class _ExpiryFormatter extends TextInputFormatter {
  @override
  TextEditingValue formatEditUpdate(
      TextEditingValue o, TextEditingValue n) {
    var text = n.text.replaceAll('/', '');
    if (text.length > 4) text = text.substring(0, 4);
    final buf = StringBuffer();
    for (int i = 0; i < text.length; i++) {
      if (i == 2) buf.write('/');
      buf.write(text[i]);
    }
    final f = buf.toString();
    return TextEditingValue(
        text: f, selection: TextSelection.collapsed(offset: f.length));
  }
}
