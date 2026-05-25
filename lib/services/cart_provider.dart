// =============================================================================
// services/cart_provider.dart
// Shared cart state using ChangeNotifier — accessible across all screens
// =============================================================================

import 'package:flutter/material.dart';
import '../models/pet_item.dart';

class CartProvider extends ChangeNotifier {
  final List<PetItem> _items = [];
  double _tipPercent = 10.0;
  bool _memberDiscount = false;

  // ── Getters ─────────────────────────────────────────────────────────────────
  List<PetItem> get items => _items;
  double get tipPercent => _tipPercent;
  bool get memberDiscount => _memberDiscount;

  int get totalItemCount =>
      _items.fold(0, (sum, item) => sum + item.quantity);

  double get subtotal =>
      _items.fold(0.0, (sum, item) => sum + item.subtotal);

  double get tipAmount => subtotal * (_tipPercent / 100);
  double get discount => _memberDiscount ? subtotal * 0.1 : 0.0;
  double get total => subtotal + tipAmount - discount;

  List<PetItem> get cartItems =>
      _items.where((item) => item.quantity > 0).toList();

  // ── Actions ──────────────────────────────────────────────────────────────────

  // Returns true if added successfully, false if max quantity reached
  bool addItem(PetItem item) {
    final existing = _findItem(item.id);
    if (existing == null) {
      _items.add(item.copyWith(quantity: 1));
      notifyListeners();
      return true;
    }
    if (existing.quantity >= PetItem.maxQuantity) {
      return false; // Max reached
    }
    existing.quantity++;
    notifyListeners();
    return true;
  }

  void removeItem(String itemId) {
    final existing = _findItem(itemId);
    if (existing == null) return;
    if (existing.quantity > 0) {
      existing.quantity--;
      notifyListeners();
    }
  }

  int getQuantity(String itemId) {
    final existing = _findItem(itemId);
    return existing?.quantity ?? 0;
  }

  void setTipPercent(double value) {
    _tipPercent = value;
    notifyListeners();
  }

  void setMemberDiscount(bool value) {
    _memberDiscount = value;
    notifyListeners();
  }

  void clearCart() {
    for (var item in _items) {
      item.quantity = 0;
    }
    _tipPercent = 10.0;
    _memberDiscount = false;
    notifyListeners();
  }

  PetItem? _findItem(String id) {
    try {
      return _items.firstWhere((i) => i.id == id);
    } catch (_) {
      return null;
    }
  }
}
