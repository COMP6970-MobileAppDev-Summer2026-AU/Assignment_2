// =============================================================================
// widgets/payment_card_widget.dart
// Visual credit card widget + editable form
// =============================================================================

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../models/payment_card.dart';
import '../services/app_theme.dart';

class PaymentCardWidget extends StatefulWidget {
  final PaymentCard initialCard;
  final ValueChanged<PaymentCard> onCardChanged;

  const PaymentCardWidget({
    super.key,
    required this.initialCard,
    required this.onCardChanged,
  });

  @override
  State<PaymentCardWidget> createState() => _PaymentCardWidgetState();
}

class _PaymentCardWidgetState extends State<PaymentCardWidget> {
  late TextEditingController _holderCtrl;
  late TextEditingController _numberCtrl;
  late TextEditingController _expiryCtrl;
  late TextEditingController _cvvCtrl;
  bool _showCvv = false;

  @override
  void initState() {
    super.initState();
    _holderCtrl =
        TextEditingController(text: widget.initialCard.cardHolder);
    _numberCtrl =
        TextEditingController(text: widget.initialCard.cardNumber);
    _expiryCtrl =
        TextEditingController(text: widget.initialCard.expiry);
    _cvvCtrl = TextEditingController(text: widget.initialCard.cvv);
  }

  @override
  void dispose() {
    _holderCtrl.dispose();
    _numberCtrl.dispose();
    _expiryCtrl.dispose();
    _cvvCtrl.dispose();
    super.dispose();
  }

  void _notifyChange() {
    widget.onCardChanged(PaymentCard(
      cardHolder: _holderCtrl.text,
      cardNumber: _numberCtrl.text,
      expiry: _expiryCtrl.text,
      cvv: _cvvCtrl.text,
      cardType: _detectCardType(_numberCtrl.text),
    ));
  }

  String _detectCardType(String number) {
    final clean = number.replaceAll(' ', '');
    if (clean.startsWith('4')) return 'Visa';
    if (clean.startsWith('5')) return 'Mastercard';
    if (clean.startsWith('3')) return 'Amex';
    return 'Card';
  }

  String _cardTypeIcon(String type) {
    switch (type) {
      case 'Visa':
        return 'VISA';
      case 'Mastercard':
        return 'MC';
      case 'Amex':
        return 'AMEX';
      default:
        return '💳';
    }
  }

  @override
  Widget build(BuildContext context) {
    final cardType =
        _detectCardType(_numberCtrl.text);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // ── Visual Card ───────────────────────────────────────────────
        Container(
          width: double.infinity,
          height: 180,
          decoration: BoxDecoration(
            gradient: const LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [Color(0xFF6B3F1A), Color(0xFFE07B39)],
            ),
            borderRadius: BorderRadius.circular(20),
            boxShadow: [
              BoxShadow(
                color: AppTheme.brown.withValues(alpha: 0.4),
                blurRadius: 16,
                offset: const Offset(0, 8),
              ),
            ],
          ),
          child: Padding(
            padding: const EdgeInsets.all(22),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Card type + chip
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    // Chip
                    Container(
                      width: 40,
                      height: 28,
                      decoration: BoxDecoration(
                        color: Colors.amber.shade300,
                        borderRadius: BorderRadius.circular(6),
                      ),
                      child: const Icon(Icons.credit_card,
                          size: 16, color: Colors.brown),
                    ),
                    // Card type label
                    Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 10, vertical: 4),
                      decoration: BoxDecoration(
                        color: Colors.white.withValues(alpha: 0.2),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Text(
                        _cardTypeIcon(cardType),
                        style: const TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                          fontSize: 14,
                          letterSpacing: 1.5,
                        ),
                      ),
                    ),
                  ],
                ),

                const Spacer(),

                // Card number
                Text(
                  _numberCtrl.text.isEmpty
                      ? '**** **** **** ****'
                      : _formatCardDisplay(_numberCtrl.text),
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 18,
                    letterSpacing: 3,
                    fontWeight: FontWeight.w500,
                  ),
                ),

                const SizedBox(height: 12),

                // Holder + expiry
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
                          _holderCtrl.text.isEmpty
                              ? 'YOUR NAME'
                              : _holderCtrl.text
                                  .toUpperCase(),
                          style: const TextStyle(
                              color: Colors.white,
                              fontSize: 13,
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
                          _expiryCtrl.text.isEmpty
                              ? 'MM/YY'
                              : _expiryCtrl.text,
                          style: const TextStyle(
                              color: Colors.white,
                              fontSize: 13,
                              fontWeight: FontWeight.w600),
                        ),
                      ],
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),

        const SizedBox(height: 20),

        // ── Card Form ─────────────────────────────────────────────────
        const Text('Card Details',
            style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 15,
                color: AppTheme.brown)),
        const SizedBox(height: 12),

        // Card number
        _CardField(
          controller: _numberCtrl,
          label: 'Card Number',
          hint: '4532 1234 5678 9010',
          icon: Icons.credit_card,
          keyboardType: TextInputType.number,
          inputFormatters: [
            FilteringTextInputFormatter.digitsOnly,
            _CardNumberFormatter(),
          ],
          maxLength: 19,
          onChanged: (_) {
            setState(() {});
            _notifyChange();
          },
        ),

        const SizedBox(height: 10),

        // Card holder
        _CardField(
          controller: _holderCtrl,
          label: 'Card Holder',
          hint: 'Jahidul Arafat',
          icon: Icons.person_outline,
          onChanged: (_) {
            setState(() {});
            _notifyChange();
          },
        ),

        const SizedBox(height: 10),

        // Expiry + CVV side by side
        Row(
          children: [
            Expanded(
              child: _CardField(
                controller: _expiryCtrl,
                label: 'Expiry',
                hint: '12/28',
                icon: Icons.calendar_month_outlined,
                keyboardType: TextInputType.number,
                inputFormatters: [
                  FilteringTextInputFormatter.digitsOnly,
                  _ExpiryFormatter(),
                ],
                maxLength: 5,
                onChanged: (_) {
                  setState(() {});
                  _notifyChange();
                },
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: _CardField(
                controller: _cvvCtrl,
                label: 'CVV',
                hint: '123',
                icon: Icons.lock_outline,
                keyboardType: TextInputType.number,
                obscureText: !_showCvv,
                inputFormatters: [
                  FilteringTextInputFormatter.digitsOnly,
                ],
                maxLength: 3,
                suffix: IconButton(
                  icon: Icon(
                    _showCvv
                        ? Icons.visibility_off
                        : Icons.visibility,
                    size: 18,
                    color: Colors.grey,
                  ),
                  onPressed: () =>
                      setState(() => _showCvv = !_showCvv),
                ),
                onChanged: (_) => _notifyChange(),
              ),
            ),
          ],
        ),
      ],
    );
  }

  String _formatCardDisplay(String input) {
    final clean = input.replaceAll(' ', '');
    final buffer = StringBuffer();
    for (int i = 0; i < clean.length && i < 16; i++) {
      if (i > 0 && i % 4 == 0) buffer.write(' ');
      buffer.write(clean[i]);
    }
    // Pad remaining with *
    final written = clean.length < 16 ? clean.length : 16;
    for (int i = written; i < 16; i++) {
      if (i > 0 && i % 4 == 0) buffer.write(' ');
      buffer.write('*');
    }
    return buffer.toString();
  }
}

// ── Card Field ────────────────────────────────────────────────────────────────

class _CardField extends StatelessWidget {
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

  const _CardField({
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
        suffixIcon: suffix,
        counterText: '',
        filled: true,
        fillColor: AppTheme.cream,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide.none,
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide:
              const BorderSide(color: AppTheme.brownLight, width: 1.5),
        ),
        contentPadding: const EdgeInsets.symmetric(
            horizontal: 14, vertical: 12),
      ),
    );
  }
}

// ── Card Number Formatter ─────────────────────────────────────────────────────

class _CardNumberFormatter extends TextInputFormatter {
  @override
  TextEditingValue formatEditUpdate(
      TextEditingValue oldValue, TextEditingValue newValue) {
    final text = newValue.text.replaceAll(' ', '');
    final buffer = StringBuffer();
    for (int i = 0; i < text.length && i < 16; i++) {
      if (i > 0 && i % 4 == 0) buffer.write(' ');
      buffer.write(text[i]);
    }
    final formatted = buffer.toString();
    return TextEditingValue(
      text: formatted,
      selection:
          TextSelection.collapsed(offset: formatted.length),
    );
  }
}

// ── Expiry Formatter ──────────────────────────────────────────────────────────

class _ExpiryFormatter extends TextInputFormatter {
  @override
  TextEditingValue formatEditUpdate(
      TextEditingValue oldValue, TextEditingValue newValue) {
    var text = newValue.text.replaceAll('/', '');
    if (text.length > 4) text = text.substring(0, 4);
    final buffer = StringBuffer();
    for (int i = 0; i < text.length; i++) {
      if (i == 2) buffer.write('/');
      buffer.write(text[i]);
    }
    final formatted = buffer.toString();
    return TextEditingValue(
      text: formatted,
      selection:
          TextSelection.collapsed(offset: formatted.length),
    );
  }
}
