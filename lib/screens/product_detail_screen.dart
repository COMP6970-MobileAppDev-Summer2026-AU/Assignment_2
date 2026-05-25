// =============================================================================
// screens/product_detail_screen.dart
// Professional product detail page — tap any product to view details
// =============================================================================

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/pet_item.dart';
import '../services/app_theme.dart';
import '../services/cart_provider.dart';
import '../widgets/shared_widgets.dart';
import 'cart_screen.dart';

class ProductDetailScreen extends StatefulWidget {
  final PetItem item;

  const ProductDetailScreen({super.key, required this.item});

  @override
  State<ProductDetailScreen> createState() => _ProductDetailScreenState();
}

class _ProductDetailScreenState extends State<ProductDetailScreen> {
  int _selectedTab = 0; // 0=Overview, 1=Details, 2=Reviews

  // ── Static product enrichment data ─────────────────────────────────────────
  static final Map<String, Map<String, dynamic>> _productData = {
    // Dogs
    'dog_1': {
      'rating': 4.8, 'reviews': 1243, 'badge': 'Best Seller',
      'badgeColor': Color(0xFFFF6B00),
      'highlights': ['Grain-free formula', 'Real chicken as #1 ingredient',
        'No artificial preservatives', 'Supports healthy digestion',
        'Omega-3 & 6 for shiny coat'],
      'details': {'Brand': 'PawNature', 'Weight': '5 lbs', 'Age Group': 'All breeds',
        'Flavor': 'Chicken & Sweet Potato', 'Protein': '32%', 'Fat': '18%'},
      'reviews_list': [
        {'user': 'Sarah M.', 'rating': 5, 'text': 'My golden retriever absolutely loves this! His coat has never been shinier.'},
        {'user': 'Tom K.', 'rating': 5, 'text': 'Great quality food at a fair price. Will definitely reorder.'},
        {'user': 'Lisa R.', 'rating': 4, 'text': 'Good ingredients, my picky eater approves!'},
      ],
    },
    'dog_2': {
      'rating': 4.6, 'reviews': 876, 'badge': 'Top Rated',
      'badgeColor': Color(0xFF4CAF50),
      'highlights': ['Ultra-durable rubber', 'BPA-free materials',
        'Satisfies chewing instinct', 'Easy to clean', 'Set of 3 sizes'],
      'details': {'Brand': 'ChewMaster', 'Material': 'Natural Rubber', 'Pack': '3-pack',
        'Sizes': 'S, M, L', 'Color': 'Assorted', 'For': 'Medium–Large dogs'},
      'reviews_list': [
        {'user': 'Mike D.', 'rating': 5, 'text': 'My lab destroys every toy in days — these have lasted 3 months!'},
        {'user': 'Anna B.', 'rating': 4, 'text': 'Great value for 3 toys. Very durable.'},
        {'user': 'Jake P.', 'rating': 5, 'text': 'Perfect for aggressive chewers.'},
      ],
    },
    'dog_3': {
      'rating': 4.7, 'reviews': 654, 'badge': 'Vet Recommended',
      'badgeColor': Color(0xFF2196F3),
      'highlights': ['Natural oatmeal formula', 'Soothes sensitive skin',
        'pH balanced for dogs', 'Tear-free formula', 'Fresh coconut scent'],
      'details': {'Brand': 'PureCoat', 'Volume': '16 oz', 'Skin Type': 'All skin types',
        'Scent': 'Coconut & Oat', 'pH': 'Balanced', 'Free of': 'Parabens, Sulfates'},
      'reviews_list': [
        {'user': 'Emma W.', 'rating': 5, 'text': 'My dog had dry flaky skin. After 2 washes — completely gone!'},
        {'user': 'Carlos V.', 'rating': 5, 'text': 'Smells amazing and lathers really well.'},
        {'user': 'Priya S.', 'rating': 4, 'text': 'Good shampoo, would buy again.'},
      ],
    },
    'dog_4': {
      'rating': 4.5, 'reviews': 432, 'badge': 'New',
      'badgeColor': Color(0xFF9C27B0),
      'highlights': ['Reflective safety strip', '5 adjustable sizes',
        'Quick-release buckle', 'Soft padded interior', 'Heavy-duty D-ring'],
      'details': {'Brand': 'SafeWalk', 'Material': 'Nylon', 'Sizes': 'XS to XL',
        'Color': 'Black/Red', 'Closure': 'Quick-release', 'Feature': 'Reflective'},
      'reviews_list': [
        {'user': 'Dan F.', 'rating': 5, 'text': 'Very sturdy and the reflective strip is great for evening walks.'},
        {'user': 'Mia L.', 'rating': 4, 'text': 'Fits perfectly, easy to adjust.'},
        {'user': 'Ryan T.', 'rating': 5, 'text': 'Best collar I have bought. Great quality.'},
      ],
    },
    'dog_5': {
      'rating': 4.9, 'reviews': 2108, 'badge': 'Premium',
      'badgeColor': Color(0xFFFF6B00),
      'highlights': ['Orthopedic memory foam', 'Washable cover',
        'Non-slip bottom', 'Water-resistant lining', 'Veterinarian approved'],
      'details': {'Brand': 'ComfortPaw', 'Size': '36" × 24"', 'Fill': 'Memory Foam',
        'Cover': 'Machine washable', 'Base': 'Non-slip rubber', 'Weight Limit': '80 lbs'},
      'reviews_list': [
        {'user': 'Susan H.', 'rating': 5, 'text': 'My senior dog sleeps so much better. His arthritis seems improved!'},
        {'user': 'Kevin B.', 'rating': 5, 'text': 'Excellent quality, my dog claimed it immediately.'},
        {'user': 'Linda C.', 'rating': 5, 'text': 'Worth every penny. Very easy to clean too.'},
      ],
    },
    // Cats
    'cat_1': {
      'rating': 4.7, 'reviews': 987, 'badge': 'Best Seller',
      'badgeColor': Color(0xFFFF6B00),
      'highlights': ['3 irresistible flavors', 'Mix of crunchy & soft',
        'Real meat first ingredient', 'No artificial colors', 'Resealable bag'],
      'details': {'Brand': 'WhiskerYum', 'Pack': '3 flavor variety', 'Type': 'Mixed treats',
        'Weight': '6 oz total', 'Age': 'Adult cats', 'Free of': 'Artificial colors'},
      'reviews_list': [
        {'user': 'Jess M.', 'rating': 5, 'text': 'My cat goes absolutely crazy for these! The variety is great.'},
        {'user': 'Tom A.', 'rating': 4, 'text': 'Good quality treats. Cat approved!'},
        {'user': 'Nina K.', 'rating': 5, 'text': 'My picky cat loves all 3 flavors. Impressive!'},
      ],
    },
    'cat_2': {
      'rating': 4.6, 'reviews': 1543, 'badge': 'Top Rated',
      'badgeColor': Color(0xFF4CAF50),
      'highlights': ['Superior clumping', '99% dust free',
        'Neutralizes odor for 7 days', 'Easy to scoop', 'Low tracking formula'],
      'details': {'Brand': 'CleanPaw', 'Weight': '20 lbs', 'Type': 'Clumping clay',
        'Scent': 'Unscented', 'Cats': 'Up to 3 cats', 'Duration': '4–6 weeks'},
      'reviews_list': [
        {'user': 'Anna R.', 'rating': 5, 'text': 'Best litter I have ever used. Zero odor and easy cleanup.'},
        {'user': 'Mark T.', 'rating': 4, 'text': 'Great clumping, very little dust.'},
        {'user': 'Sara L.', 'rating': 5, 'text': 'My cats approve and so do I!'},
      ],
    },
    'cat_3': {
      'rating': 4.8, 'reviews': 764, 'badge': 'Premium',
      'badgeColor': Color(0xFFFF6B00),
      'highlights': ['5 levels of exploration', 'Sisal scratching posts',
        'Plush perches', 'Hanging toys included', 'Easy assembly'],
      'details': {'Brand': 'KittyKingdom', 'Height': '48 inches', 'Platforms': '5',
        'Material': 'Sisal + Plush', 'Assembly': '30 minutes', 'Weight Limit': '25 lbs/platform'},
      'reviews_list': [
        {'user': 'Lisa B.', 'rating': 5, 'text': 'My cats fight over who gets the top spot. They love it!'},
        {'user': 'Dave P.', 'rating': 5, 'text': 'Sturdy, well-built and looks great in the living room.'},
        {'user': 'Amy W.', 'rating': 4, 'text': 'Cats are obsessed. Assembly took a bit longer but worth it.'},
      ],
    },
    'cat_4': {
      'rating': 4.5, 'reviews': 543, 'badge': 'New',
      'badgeColor': Color(0xFF9C27B0),
      'highlights': ['100% organic catnip', 'Crinkle interior',
        '6 different shapes', 'Non-toxic materials', 'Stimulates natural play'],
      'details': {'Brand': 'PlayCat', 'Pack': '6 toys', 'Fill': 'Organic catnip',
        'Material': 'Cotton + Crinkle', 'Age': 'All ages', 'Safe': 'Non-toxic'},
      'reviews_list': [
        {'user': 'Jen C.', 'rating': 5, 'text': 'My cats go wild for these. Great value for 6 toys.'},
        {'user': 'Rob M.', 'rating': 4, 'text': 'Good quality, my senior cat loves the crinkle sound.'},
        {'user': 'Kim S.', 'rating': 5, 'text': 'These keep my cats entertained for hours!'},
      ],
    },
    'cat_5': {
      'rating': 4.7, 'reviews': 892, 'badge': 'Vet Recommended',
      'badgeColor': Color(0xFF2196F3),
      'highlights': ['Self-cleaning retractable pins', 'Ergonomic non-slip handle',
        'Removes loose fur effectively', 'Gentle on sensitive skin', 'Easy cleanup button'],
      'details': {'Brand': 'GlossyCoat', 'Type': 'Self-cleaning slicker', 'Handle': 'Ergonomic rubber',
        'Pins': 'Retractable stainless', 'For': 'All coat types', 'Cleanup': 'One-button'},
      'reviews_list': [
    {'user': 'Helen T.', 'rating': 5, 'text': 'Amazing brush! My Persians coat has never looked better.'},
  {'user': 'Peter G.', 'rating': 5, 'text': 'The self-cleaning feature is a game changer.'},
  {'user': 'Lily F.', 'rating': 4, 'text': 'Very effective and gentle. Cat barely notices being brushed.'},
  ],
},
};

Map<String, dynamic> get _data =>
    _productData[widget.item.id] ??
        {
          'rating': 4.5, 'reviews': 120, 'badge': 'Popular',
          'badgeColor': AppTheme.brownLight,
          'highlights': ['Quality product', 'Pet approved', 'Great value',
            'Easy to use', 'Trusted brand'],
          'details': {'Brand': 'PawShop', 'Category': 'Pet Supplies',
            'Quality': 'Premium', 'Origin': 'USA'},
          'reviews_list': [
            {'user': 'Happy Owner', 'rating': 5,
              'text': 'My pet loves this product!'},
            {'user': 'Pet Parent', 'rating': 4,
              'text': 'Great product, highly recommended.'},
          ],
        };

@override
Widget build(BuildContext context) {
  final cart   = context.watch<CartProvider>();
  final qty    = cart.getQuantity(widget.item.id);
  final atMax  = qty >= PetItem.maxQuantity;
  final data   = _data;

  return Container(
    decoration: const BoxDecoration(gradient: AppTheme.skyGradient),
    child: Scaffold(
      backgroundColor: Colors.transparent,
      body: CustomScrollView(
        slivers: [
          // ── Sliver AppBar with product image ───────────────────
          SliverAppBar(
            expandedHeight: 280,
            pinned: true,
            flexibleSpace: FlexibleSpaceBar(
              background: Stack(
                fit: StackFit.expand,
                children: [
                  // Gradient background
                  Container(
                    decoration: const BoxDecoration(
                        gradient: AppTheme.appBarGradient),
                  ),
                  // Product image
                  Center(
                    child: widget.item.imagePath != null
                        ? Hero(
                      tag: 'product_${widget.item.id}',
                      child: ClipRRect(
                        borderRadius:
                        BorderRadius.circular(20),
                        child: Image.asset(
                          widget.item.imagePath!,
                          width: 200,
                          height: 200,
                          fit: BoxFit.cover,
                        ),
                      ),
                    )
                        : Container(
                      width: 160,
                      height: 160,
                      decoration: BoxDecoration(
                        color: Colors.white
                            .withValues(alpha: 0.2),
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(Icons.pets,
                          color: Colors.white, size: 80),
                    ),
                  ),
                  // Badge
                  Positioned(
                    top: 80,
                    right: 20,
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 12, vertical: 5),
                      decoration: BoxDecoration(
                        color: data['badgeColor'] as Color,
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Text(
                        data['badge'] as String,
                        style: const TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                            fontSize: 12),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            backgroundColor: AppTheme.brown,
            foregroundColor: Colors.white,
            leading: const BackButton(color: Colors.white),
            actions: [
              // Cart icon with badge
              CartBadge(
                count: cart.totalItemCount,
                onTap: () => Navigator.push(
                  context,
                  MaterialPageRoute(
                      builder: (_) => const CartScreen()),
                ),
              ),
              const SizedBox(width: 4),
            ],
          ),

          // ── Product Info ───────────────────────────────────────
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Name + Price row
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        child: Text(
                          widget.item.name,
                          style: const TextStyle(
                              fontSize: 22,
                              fontWeight: FontWeight.bold,
                              color: AppTheme.brown),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Text(
                        '\$${widget.item.price.toStringAsFixed(2)}',
                        style: const TextStyle(
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                            color: AppTheme.brownLight),
                      ),
                    ],
                  ),
                  const SizedBox(height: 6),
                  Text(
                    widget.item.description,
                    style: const TextStyle(
                        color: Colors.grey, fontSize: 14),
                  ),
                  const SizedBox(height: 10),

                  // Rating row
                  Row(
                    children: [
                      ...List.generate(
                        5,
                            (i) => Icon(
                          i < (data['rating'] as double).floor()
                              ? Icons.star_rounded
                              : Icons.star_outline_rounded,
                          color: Colors.amber,
                          size: 20,
                        ),
                      ),
                      const SizedBox(width: 6),
                      Text(
                        '${data['rating']}',
                        style: const TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 14),
                      ),
                      const SizedBox(width: 4),
                      Text(
                        '(${data['reviews']} reviews)',
                        style: const TextStyle(
                            color: Colors.grey, fontSize: 13),
                      ),
                    ],
                  ),

                  const SizedBox(height: 16),

                  // Add to Cart / Quantity row
                  _AddToCartBar(
                    item: widget.item,
                    quantity: qty,
                    atMax: atMax,
                    cart: cart,
                  ),

                  const SizedBox(height: 20),

                  // Tab bar
                  _TabBar(
                    selectedIndex: _selectedTab,
                    onTabSelected: (i) =>
                        setState(() => _selectedTab = i),
                  ),

                  const SizedBox(height: 16),

                  // Tab content
                  if (_selectedTab == 0)
                    _OverviewTab(
                        highlights: List<String>.from(
                            data['highlights'] as List)),
                  if (_selectedTab == 1)
                    _DetailsTab(
                        details: Map<String, String>.from(
                            data['details'] as Map)),
                  if (_selectedTab == 2)
                    _ReviewsTab(
                        reviews: List<Map<String, dynamic>>.from(
                            data['reviews_list'] as List)),

                  const SizedBox(height: 32),
                ],
              ),
            ),
          ),
        ],
      ),
      // ── Bottom Bar ─────────────────────────────────────────────
      bottomNavigationBar: _BottomAddToCart(
        item: widget.item,
        quantity: qty,
        atMax: atMax,
        cart: cart,
      ),
    ),
  );
}
}

// =============================================================================
// SUPPORTING WIDGETS
// =============================================================================

// ── Add to Cart Bar (inline) ──────────────────────────────────────────────────

class _AddToCartBar extends StatelessWidget {
  final PetItem item;
  final int quantity;
  final bool atMax;
  final CartProvider cart;

  const _AddToCartBar({
    required this.item,
    required this.quantity,
    required this.atMax,
    required this.cart,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.symmetric(
            horizontal: 16, vertical: 12),
        child: Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text('In your cart',
                      style: TextStyle(
                          color: Colors.grey, fontSize: 12)),
                  Text(
                    quantity == 0
                        ? 'Not added yet'
                        : '$quantity item${quantity > 1 ? 's' : ''}  •  '
                        '\$${(item.price * quantity).toStringAsFixed(2)}',
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 14,
                      color: quantity > 0
                          ? AppTheme.brown
                          : Colors.grey,
                    ),
                  ),
                ],
              ),
            ),
            // Stepper
            Container(
              decoration: BoxDecoration(
                color: const Color(0xFFFAF5F0),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: Colors.grey.shade200),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  _MiniBtn(
                    icon: Icons.remove,
                    enabled: quantity > 0,
                    onTap: quantity > 0
                        ? () => cart.removeItem(item.id)
                        : null,
                  ),
                  SizedBox(
                    width: 36,
                    child: Text('$quantity',
                        textAlign: TextAlign.center,
                        style: const TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 16)),
                  ),
                  _MiniBtn(
                    icon: Icons.add,
                    enabled: !atMax,
                    onTap: !atMax ? () => cart.addItem(item) : null,
                    filled: true,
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

// ── Mini Button ───────────────────────────────────────────────────────────────

class _MiniBtn extends StatelessWidget {
  final IconData icon;
  final bool enabled;
  final VoidCallback? onTap;
  final bool filled;

  const _MiniBtn({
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
        width: 36,
        height: 36,
        decoration: BoxDecoration(
          color: filled && enabled
              ? AppTheme.brown
              : Colors.transparent,
          borderRadius: BorderRadius.circular(10),
        ),
        child: Icon(icon,
            size: 18,
            color: filled && enabled
                ? Colors.white
                : enabled
                ? AppTheme.brown
                : Colors.grey.shade300),
      ),
    );
  }
}

// ── Tab Bar ───────────────────────────────────────────────────────────────────

class _TabBar extends StatelessWidget {
  final int selectedIndex;
  final ValueChanged<int> onTabSelected;

  const _TabBar(
      {required this.selectedIndex, required this.onTabSelected});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        _Tab(
            label: 'Overview',
            index: 0,
            selected: selectedIndex == 0,
            onTap: onTabSelected),
        _Tab(
            label: 'Details',
            index: 1,
            selected: selectedIndex == 1,
            onTap: onTabSelected),
        _Tab(
            label: 'Reviews',
            index: 2,
            selected: selectedIndex == 2,
            onTap: onTabSelected),
      ],
    );
  }
}

class _Tab extends StatelessWidget {
  final String label;
  final int index;
  final bool selected;
  final ValueChanged<int> onTap;

  const _Tab({
    required this.label,
    required this.index,
    required this.selected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: GestureDetector(
        onTap: () => onTap(index),
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 10),
          decoration: BoxDecoration(
            border: Border(
              bottom: BorderSide(
                color:
                selected ? AppTheme.brown : Colors.transparent,
                width: 2.5,
              ),
            ),
          ),
          child: Text(
            label,
            textAlign: TextAlign.center,
            style: TextStyle(
              fontWeight: selected
                  ? FontWeight.bold
                  : FontWeight.normal,
              color: selected ? AppTheme.brown : Colors.grey,
              fontSize: 14,
            ),
          ),
        ),
      ),
    );
  }
}

// ── Overview Tab ──────────────────────────────────────────────────────────────

class _OverviewTab extends StatelessWidget {
  final List<String> highlights;
  const _OverviewTab({required this.highlights});

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('Product Highlights',
                style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 15,
                    color: AppTheme.brown)),
            const SizedBox(height: 12),
            ...highlights.map((h) => Padding(
              padding: const EdgeInsets.symmetric(vertical: 5),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Icon(Icons.check_circle_rounded,
                      color: Colors.green, size: 18),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Text(h,
                        style: const TextStyle(fontSize: 14)),
                  ),
                ],
              ),
            )),
          ],
        ),
      ),
    );
  }
}

// ── Details Tab ───────────────────────────────────────────────────────────────

class _DetailsTab extends StatelessWidget {
  final Map<String, String> details;
  const _DetailsTab({required this.details});

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('Product Specifications',
                style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 15,
                    color: AppTheme.brown)),
            const SizedBox(height: 12),
            ...details.entries.map((e) => Container(
              padding: const EdgeInsets.symmetric(vertical: 10),
              decoration: BoxDecoration(
                border: Border(
                  bottom: BorderSide(
                      color: Colors.grey.shade100),
                ),
              ),
              child: Row(
                children: [
                  SizedBox(
                    width: 120,
                    child: Text(e.key,
                        style: const TextStyle(
                            color: Colors.grey,
                            fontSize: 13)),
                  ),
                  Expanded(
                    child: Text(e.value,
                        style: const TextStyle(
                            fontWeight: FontWeight.w500,
                            fontSize: 13)),
                  ),
                ],
              ),
            )),
          ],
        ),
      ),
    );
  }
}

// ── Reviews Tab ───────────────────────────────────────────────────────────────

class _ReviewsTab extends StatelessWidget {
  final List<Map<String, dynamic>> reviews;
  const _ReviewsTab({required this.reviews});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: reviews
          .map((r) => Card(
        margin: const EdgeInsets.only(bottom: 10),
        child: Padding(
          padding: const EdgeInsets.all(14),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  // Avatar circle with initials
                  Container(
                    width: 36,
                    height: 36,
                    decoration: BoxDecoration(
                      color: AppTheme.cream,
                      shape: BoxShape.circle,
                    ),
                    child: Center(
                      child: Text(
                        (r['user'] as String)
                            .substring(0, 1),
                        style: const TextStyle(
                            fontWeight: FontWeight.bold,
                            color: AppTheme.brown,
                            fontSize: 16),
                      ),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Column(
                      crossAxisAlignment:
                      CrossAxisAlignment.start,
                      children: [
                        Text(r['user'] as String,
                            style: const TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 13)),
                        Row(
                          children: List.generate(
                            5,
                                (i) => Icon(
                              i < (r['rating'] as int)
                                  ? Icons.star_rounded
                                  : Icons
                                  .star_outline_rounded,
                              color: Colors.amber,
                              size: 14,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 8, vertical: 3),
                    decoration: BoxDecoration(
                      color: Colors.green.shade50,
                      borderRadius:
                      BorderRadius.circular(10),
                    ),
                    child: Text('Verified',
                        style: TextStyle(
                            color: Colors.green.shade700,
                            fontSize: 10,
                            fontWeight: FontWeight.bold)),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              Text(r['text'] as String,
                  style: const TextStyle(
                      fontSize: 13,
                      color: Colors.black87,
                      height: 1.4)),
            ],
          ),
        ),
      ))
          .toList(),
    );
  }
}

// ── Bottom Add to Cart ────────────────────────────────────────────────────────

class _BottomAddToCart extends StatelessWidget {
  final PetItem item;
  final int quantity;
  final bool atMax;
  final CartProvider cart;

  const _BottomAddToCart({
    required this.item,
    required this.quantity,
    required this.atMax,
    required this.cart,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 24),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.95),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.08),
            blurRadius: 12,
            offset: const Offset(0, -4),
          ),
        ],
      ),
      child: Row(
        children: [
          // Price
          Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text('Price',
                  style: TextStyle(color: Colors.grey, fontSize: 11)),
              Text(
                '\$${item.price.toStringAsFixed(2)}',
                style: const TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: AppTheme.brownLight),
              ),
            ],
          ),
          const SizedBox(width: 16),
          // Add to cart button
          Expanded(
            child: SizedBox(
              height: 48,
              child: ElevatedButton.icon(
                style: ElevatedButton.styleFrom(
                  backgroundColor: atMax
                      ? Colors.grey.shade400
                      : AppTheme.brown,
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14)),
                ),
                onPressed: atMax
                    ? null
                    : () {
                  final success = cart.addItem(item);
                  if (!success) {
                    ScaffoldMessenger.of(context)
                        .showSnackBar(
                      SnackBar(
                        content: Text(
                            'Max ${PetItem.maxQuantity} of '
                                '${item.name} allowed per order.'),
                        backgroundColor:
                        Colors.orange.shade700,
                        behavior: SnackBarBehavior.floating,
                        shape: RoundedRectangleBorder(
                            borderRadius:
                            BorderRadius.circular(12)),
                      ),
                    );
                  }
                },
                icon: Icon(
                    quantity > 0 ? Icons.add_shopping_cart : Icons.shopping_cart_outlined,
                    size: 20),
                label: Text(
                  atMax
                      ? 'Max qty reached'
                      : quantity > 0
                      ? 'Add more  ($quantity in cart)'
                      : 'Add to Cart',
                  style: const TextStyle(
                      fontWeight: FontWeight.bold, fontSize: 15),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}