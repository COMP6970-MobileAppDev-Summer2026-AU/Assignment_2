// =============================================================================
// models/pet_item.dart
// Defines PetItem and PetCategory data models
// =============================================================================

class PetItem {
  final String id;
  final String name;
  final String description;
  final double price;
  final String? imagePath;
  final String categoryId;
  int quantity;

  PetItem({
    required this.id,
    required this.name,
    required this.description,
    required this.price,
    required this.categoryId,
    this.imagePath,
    this.quantity = 0,
  });

  // Max allowed quantity per item per order
  static const int maxQuantity = 5;

  double get subtotal => price * quantity;

  PetItem copyWith({int? quantity}) => PetItem(
        id: id,
        name: name,
        description: description,
        price: price,
        categoryId: categoryId,
        imagePath: imagePath,
        quantity: quantity ?? this.quantity,
      );
}

class PetCategory {
  final String id;
  final String name;
  final String emoji;
  final String description;
  final String? imagePath;

  const PetCategory({
    required this.id,
    required this.name,
    required this.emoji,
    required this.description,
    this.imagePath,
  });
}
