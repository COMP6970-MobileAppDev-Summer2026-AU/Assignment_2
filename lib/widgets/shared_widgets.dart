// =============================================================================
// widgets/shared_widgets.dart
// Reusable widgets used across multiple screens
// Fixed: removed ColorFilter.matrix (causes black bg on dark images)
//        now uses ClipRRect + BoxFit.cover for all product images
// =============================================================================

import 'package:flutter/material.dart';
import '../models/pet_item.dart';
import '../services/app_theme.dart';

// ── Cart Badge Icon ───────────────────────────────────────────────────────────

class CartBadge extends StatelessWidget {
  final int count;
  final VoidCallback onTap;

  const CartBadge({super.key, required this.count, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.only(right: 8),
        child: Stack(
          clipBehavior: Clip.none,
          children: [
            const Icon(Icons.shopping_cart_outlined,
                color: Colors.white, size: 26),
            if (count > 0)
              Positioned(
                right: -6,
                top: -6,
                child: Container(
                  padding: const EdgeInsets.all(4),
                  decoration: const BoxDecoration(
                    color: Colors.red,
                    shape: BoxShape.circle,
                  ),
                  constraints:
                  const BoxConstraints(minWidth: 18, minHeight: 18),
                  child: Text(
                    count > 99 ? '99+' : '$count',
                    style: const TextStyle(
                        color: Colors.white,
                        fontSize: 10,
                        fontWeight: FontWeight.bold),
                    textAlign: TextAlign.center,
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}

// ── Product Image Widget ──────────────────────────────────────────────────────
// ✅ Uses BoxFit.cover + ClipRRect — no ColorFilter (avoids black bg)

Widget productImage(String assetPath,
    {double size = 64, double borderRadius = 14}) {
  return ClipRRect(
    borderRadius: BorderRadius.circular(borderRadius),
    child: Image.asset(
      assetPath,
      width: size,
      height: size,
      fit: BoxFit.cover,
    ),
  );
}

// ── Order Item Card ───────────────────────────────────────────────────────────

class OrderItemCard extends StatelessWidget {
  final PetItem item;
  final int quantity;
  final ValueChanged<bool> onAdd;
  final bool showWarning;

  const OrderItemCard({
    super.key,
    required this.item,
    required this.quantity,
    required this.onAdd,
    this.showWarning = false,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Column(
          children: [
            Row(
              children: [
                // ✅ Item image — BoxFit.cover, no ColorFilter
                Container(
                  width: 64,
                  height: 64,
                  decoration: BoxDecoration(
                    color: AppTheme.cream,
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: item.imagePath != null
                      ? ClipRRect(
                    borderRadius: BorderRadius.circular(14),
                    child: Image.asset(
                      item.imagePath!,
                      width: 64,
                      height: 64,
                      fit: BoxFit.cover,
                    ),
                  )
                      : const Icon(Icons.pets,
                      color: AppTheme.brownLight, size: 30),
                ),
                const SizedBox(width: 14),
                // Name + description + price
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(item.name,
                          style: const TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 14)),
                      const SizedBox(height: 2),
                      Text(item.description,
                          style: const TextStyle(
                              color: Colors.grey, fontSize: 12)),
                      const SizedBox(height: 4),
                      Text('\$${item.price.toStringAsFixed(2)}',
                          style: const TextStyle(
                              color: AppTheme.brownLight,
                              fontWeight: FontWeight.bold,
                              fontSize: 15)),
                    ],
                  ),
                ),
                // Quantity stepper
                _QuantityStepper(
                  quantity: quantity,
                  onAdd: () => onAdd(true),
                  onRemove: () => onAdd(false),
                  atMax: quantity >= PetItem.maxQuantity,
                ),
              ],
            ),
            // Max quantity warning
            if (showWarning && quantity >= PetItem.maxQuantity)
              Container(
                margin: const EdgeInsets.only(top: 8),
                padding: const EdgeInsets.symmetric(
                    horizontal: 12, vertical: 6),
                decoration: BoxDecoration(
                  color: Colors.orange.shade50,
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(color: Colors.orange.shade300),
                ),
                child: Row(
                  children: [
                    Icon(Icons.info_outline,
                        color: Colors.orange.shade700, size: 16),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        'Maximum of ${PetItem.maxQuantity} per item reached. '
                            'We\'d love to serve more — please visit us again!',
                        style: TextStyle(
                            color: Colors.orange.shade800,
                            fontSize: 12),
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
}

// ── Quantity Stepper ──────────────────────────────────────────────────────────

class _QuantityStepper extends StatelessWidget {
  final int quantity;
  final VoidCallback onAdd;
  final VoidCallback onRemove;
  final bool atMax;

  const _QuantityStepper({
    required this.quantity,
    required this.onAdd,
    required this.onRemove,
    required this.atMax,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: const Color(0xFFFAF5F0),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey.shade200),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          _StepBtn(
              icon: Icons.remove,
              enabled: quantity > 0,
              onTap: quantity > 0 ? onRemove : null),
          SizedBox(
            width: 32,
            child: Text(
              '$quantity',
              textAlign: TextAlign.center,
              style: const TextStyle(
                  fontSize: 15, fontWeight: FontWeight.bold),
            ),
          ),
          _StepBtn(
              icon: Icons.add,
              enabled: !atMax,
              onTap: atMax ? null : onAdd,
              filled: true),
        ],
      ),
    );
  }
}

class _StepBtn extends StatelessWidget {
  final IconData icon;
  final bool enabled;
  final VoidCallback? onTap;
  final bool filled;

  const _StepBtn({
    required this.icon,
    required this.enabled,
    this.onTap,
    this.filled = false,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 32,
        height: 32,
        decoration: BoxDecoration(
          color: filled && enabled
              ? AppTheme.brown
              : Colors.transparent,
          borderRadius: BorderRadius.circular(10),
        ),
        child: Icon(
          icon,
          size: 16,
          color: filled && enabled
              ? Colors.white
              : enabled
              ? AppTheme.brown
              : Colors.grey.shade300,
        ),
      ),
    );
  }
}

// ── Order Summary Card ────────────────────────────────────────────────────────

class OrderSummaryCard extends StatelessWidget {
  final double subtotal;
  final double tipAmount;
  final double tipPercent;
  final double discount;
  final double total;
  final bool memberDiscount;

  const OrderSummaryCard({
    super.key,
    required this.subtotal,
    required this.tipAmount,
    required this.tipPercent,
    required this.discount,
    required this.total,
    required this.memberDiscount,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Row(
              children: [
                Icon(Icons.receipt_long,
                    color: AppTheme.brown, size: 20),
                SizedBox(width: 8),
                Text('Order Summary',
                    style: TextStyle(
                        fontSize: 17, fontWeight: FontWeight.bold)),
              ],
            ),
            const SizedBox(height: 16),
            _SummaryRow(
                label: 'Subtotal',
                value: '\$${subtotal.toStringAsFixed(2)}'),
            _SummaryRow(
                label: 'Tip (${tipPercent.toInt()}%)',
                value: '\$${tipAmount.toStringAsFixed(2)}'),
            if (memberDiscount)
              _SummaryRow(
                label: 'Member Discount (10%)',
                value: '-\$${discount.toStringAsFixed(2)}',
                color: Colors.green,
              ),
            const Divider(height: 28),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text('Total',
                    style: TextStyle(
                        fontSize: 19, fontWeight: FontWeight.bold)),
                Container(
                  padding: const EdgeInsets.symmetric(
                      horizontal: 16, vertical: 6),
                  decoration: BoxDecoration(
                    color: AppTheme.brown,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(
                    '\$${total.toStringAsFixed(2)}',
                    style: const TextStyle(
                        fontSize: 17,
                        fontWeight: FontWeight.bold,
                        color: Colors.white),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

// ── Summary Row ───────────────────────────────────────────────────────────────

class _SummaryRow extends StatelessWidget {
  final String label;
  final String value;
  final Color? color;

  const _SummaryRow({required this.label, required this.value, this.color});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 5),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label,
              style: TextStyle(
                  color: color ?? Colors.grey[700], fontSize: 14)),
          Text(value,
              style: TextStyle(
                  color: color ?? Colors.black87,
                  fontWeight: FontWeight.w500,
                  fontSize: 14)),
        ],
      ),
    );
  }
}