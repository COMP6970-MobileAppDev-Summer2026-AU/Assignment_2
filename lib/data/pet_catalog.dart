// =============================================================================
// data/pet_catalog.dart
// 5 categories × 5 products = 25 total items
// =============================================================================

import '../models/pet_item.dart';

// ── Categories ────────────────────────────────────────────────────────────────

final List<PetCategory> petCategories = [
  const PetCategory(
    id: 'dogs',
    name: 'Dogs',
    emoji: '🐕',
    description: 'Everything your dog needs',
    imagePath: 'assets/images/dog.jpg',
  ),
  const PetCategory(
    id: 'cats',
    name: 'Cats',
    emoji: '🐱',
    description: 'Spoil your feline friend',
    imagePath: 'assets/images/cat.jpg',
  ),
  const PetCategory(
    id: 'birds',
    name: 'Birds',
    emoji: '🐦',
    description: 'For your feathered companions',
    imagePath: 'assets/images/bird.jpg',
  ),
  const PetCategory(
    id: 'fish',
    name: 'Fish',
    emoji: '🐠',
    description: 'Aquatic supplies & tanks',
    imagePath: 'assets/images/fish.jpg',
  ),
  const PetCategory(
    id: 'small_pets',
    name: 'Small Pets',
    emoji: '🐹',
    description: 'Hamsters, rabbits & more',
    // No image — uses emoji only (no dark background issue)
  ),
];

// ── Products ──────────────────────────────────────────────────────────────────

final List<PetItem> petCatalog = [
  // ── Dogs ──────────────────────────────────────────────────────────────────
  PetItem(
    id: 'dog_1',
    categoryId: 'dogs',
    name: 'Premium Dog Food',
    description: 'Grain-free, 5 lbs bag',
    price: 24.99,
    imagePath: 'assets/images/dog.jpg',
  ),
  PetItem(
    id: 'dog_2',
    categoryId: 'dogs',
    name: 'Chew Toy Set',
    description: 'Durable rubber, 3-pack',
    price: 14.99,
  ),
  PetItem(
    id: 'dog_3',
    categoryId: 'dogs',
    name: 'Dog Shampoo & Conditioner',
    description: 'Oatmeal & aloe, 16 oz',
    price: 11.49,
    imagePath: 'assets/images/shampo.jpg',
  ),
  PetItem(
    id: 'dog_4',
    categoryId: 'dogs',
    name: 'Adjustable Dog Collar',
    description: 'Reflective nylon, S-L sizes',
    price: 9.99,
  ),
  PetItem(
    id: 'dog_5',
    categoryId: 'dogs',
    name: 'Orthopedic Dog Bed',
    description: 'Memory foam, washable cover',
    price: 49.99,
  ),

  // ── Cats ──────────────────────────────────────────────────────────────────
  PetItem(
    id: 'cat_1',
    categoryId: 'cats',
    name: 'Cat Treats Variety Pack',
    description: 'Crunchy & soft mix, 3 flavors',
    price: 12.49,
    imagePath: 'assets/images/cat.jpg',
  ),
  PetItem(
    id: 'cat_2',
    categoryId: 'cats',
    name: 'Premium Cat Litter',
    description: 'Clumping, odor control, 20 lbs',
    price: 19.99,
  ),
  PetItem(
    id: 'cat_3',
    categoryId: 'cats',
    name: 'Cat Tower & Scratcher',
    description: 'Multi-level, 48 inch tall',
    price: 59.99,
  ),
  PetItem(
    id: 'cat_4',
    categoryId: 'cats',
    name: 'Catnip Toy Bundle',
    description: 'Assorted shapes, 6-pack',
    price: 8.99,
  ),
  PetItem(
    id: 'cat_5',
    categoryId: 'cats',
    name: 'Pet Shampoo & Conditioner',
    description: 'Natural oat formula, 16 oz',
    price: 15.49,
    imagePath: 'assets/images/shampo.jpg',
  ),

  // ── Birds ─────────────────────────────────────────────────────────────────
  PetItem(
    id: 'bird_1',
    categoryId: 'birds',
    name: 'Wild Bird Seed Mix',
    description: 'Premium blend, 2 lbs bag',
    price: 8.99,
    imagePath: 'assets/images/bird.jpg',
  ),
  PetItem(
    id: 'bird_2',
    categoryId: 'birds',
    name: 'Deluxe Bird Cage',
    description: 'Stainless steel, 24x18 inch',
    price: 79.99,
  ),
  PetItem(
    id: 'bird_3',
    categoryId: 'birds',
    name: 'Cuttlebone Pack',
    description: 'Natural calcium, 3-pack',
    price: 5.49,
  ),
  PetItem(
    id: 'bird_4',
    categoryId: 'birds',
    name: 'Wooden Bird Perch Set',
    description: 'Natural wood, 3 sizes',
    price: 12.99,
  ),
  PetItem(
    id: 'bird_5',
    categoryId: 'birds',
    name: 'Bird Bath Bowl',
    description: 'Ceramic, easy to clean',
    price: 9.99,
  ),

  // ── Fish ──────────────────────────────────────────────────────────────────
  PetItem(
    id: 'fish_1',
    categoryId: 'fish',
    name: 'Fish Tank Starter Kit',
    description: '10-gallon with filter & LED',
    price: 49.99,
    imagePath: 'assets/images/fish.jpg',
  ),
  PetItem(
    id: 'fish_2',
    categoryId: 'fish',
    name: 'Tropical Fish Food',
    description: 'Flake formula, 1.5 oz',
    price: 6.99,
  ),
  PetItem(
    id: 'fish_3',
    categoryId: 'fish',
    name: 'Aquarium Water Filter',
    description: 'Quiet operation, 30 gal',
    price: 24.99,
  ),
  PetItem(
    id: 'fish_4',
    categoryId: 'fish',
    name: 'Colored Aquarium Gravel',
    description: 'Natural pebbles, 5 lbs',
    price: 8.49,
  ),
  PetItem(
    id: 'fish_5',
    categoryId: 'fish',
    name: 'Fine Mesh Fish Net',
    description: 'Soft nylon, 4-inch frame',
    price: 4.99,
  ),

  // ── Small Pets ────────────────────────────────────────────────────────────
  PetItem(
    id: 'small_1',
    categoryId: 'small_pets',
    name: 'Silent Hamster Wheel',
    description: 'Ball-bearing, 8-inch diameter',
    price: 16.99,
  ),
  PetItem(
    id: 'small_2',
    categoryId: 'small_pets',
    name: 'Small Pet Bedding',
    description: 'Paper-based, odor control',
    price: 11.99,
  ),
  PetItem(
    id: 'small_3',
    categoryId: 'small_pets',
    name: 'Vitamin C Drops',
    description: 'For guinea pigs, 4 oz',
    price: 7.49,
  ),
  PetItem(
    id: 'small_4',
    categoryId: 'small_pets',
    name: 'Hideout Cave',
    description: 'Ceramic, cool & cozy',
    price: 13.99,
  ),
  PetItem(
    id: 'small_5',
    categoryId: 'small_pets',
    name: 'Wooden Chew Sticks',
    description: 'Natural apple wood, 20-pack',
    price: 6.99,
    // No image — shampoo image was wrong here
  ),
];

// ── Helpers ───────────────────────────────────────────────────────────────────

List<PetItem> getItemsByCategory(String categoryId) =>
    petCatalog.where((item) => item.categoryId == categoryId).toList();

PetCategory getCategoryById(String id) =>
    petCategories.firstWhere((c) => c.id == id);