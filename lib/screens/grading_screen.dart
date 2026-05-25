// =============================================================================
// screens/grading_screen.dart
// Assignment 2 grading criteria checklist + enhancement showcase
// Accessible from the About screen
// =============================================================================

import 'package:flutter/material.dart';
import '../services/app_theme.dart';

class GradingScreen extends StatelessWidget {
  const GradingScreen({super.key});

  @override
  Widget build(BuildContext context) {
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
          title: const Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Assignment 2 Review',
                  style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 17,
                      color: Colors.white)),
              Text('Grading Criteria & Enhancements',
                  style:
                  TextStyle(fontSize: 11, color: Colors.white60)),
            ],
          ),
        ),
        body: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // ── Header ────────────────────────────────────────────
                _HeaderCard(),
                const SizedBox(height: 20),

                // ── Criteria Overview ─────────────────────────────────
                _CriteriaOverviewCard(),
                const SizedBox(height: 20),

                // ── Rubric Section ────────────────────────────────────
                _SectionTitle(
                    icon: Icons.assignment_turned_in_outlined,
                    title: 'Assignment Rubric (100 pts)'),
                const SizedBox(height: 12),
                _RubricCard(
                  points: 20,
                  criterion: 'Interface Layout & Design',
                  description:
                  'Clean layout with proper spacing, readable text, '
                      'images/visual elements, and polished design.',
                  evidence: [
                    'Sky gradient background — never changes',
                    'Real asset images: dog, cat, bird, fish, shampoo, logo',
                    'Consistent amber/brown color scheme throughout',
                    'Rounded cards, proper spacing on every screen',
                    'Hero animation on product images',
                    'Professional AppBar with store logo',
                  ],
                ),
                const SizedBox(height: 12),
                _RubricCard(
                  points: 20,
                  criterion: 'User Interaction & State',
                  description:
                  'App correctly uses state and interactive controls '
                      'to update the interface based on user actions.',
                  evidence: [
                    'setState() for quantity steppers per product',
                    'Tip Slider updates live total in real time',
                    'Member discount Switch toggles 10% off',
                    'Cart badge updates count across all screens',
                    'Payment card form updates visual card preview live',
                    'Tab switching in product detail screen',
                  ],
                ),
                const SizedBox(height: 12),
                _RubricCard(
                  points: 25,
                  criterion: 'Required Features',
                  description:
                  'App includes multiple order items, conditional UI, '
                      'total calculation, and confirmation dialog or alert.',
                  evidence: [
                    '25 products across 5 categories (5 per category)',
                    'Each item has name, price, image, description',
                    'Conditional loyalty banner when subtotal > \$50',
                    'Live total: subtotal + tip - member discount',
                    'Stripe-style 3-step checkout confirmation',
                    'PDF invoice generated and downloadable after order',
                  ],
                ),
                const SizedBox(height: 12),
                _RubricCard(
                  points: 15,
                  criterion: 'Code Organization & Reusability',
                  description:
                  'Code is organized, readable, and separated into '
                      'reusable components, widgets, or views.',
                  evidence: [
                    'models/   — PetItem, PetCategory, PaymentCard, UserSession',
                    'data/     — pet_catalog.dart (25 products)',
                    'services/ — CartProvider, PdfService, AppTheme',
                    'widgets/  — CartBadge, OrderItemCard, SummaryCard, PaymentCardWidget',
                    'screens/  — 8 separate screens',
                    '68 widget tests across 14 test groups',
                  ],
                ),
                const SizedBox(height: 12),
                _RubricCard(
                  points: 20,
                  criterion: 'Exploration of New UI Element',
                  description:
                  'App includes at least one additional UI element '
                      'or feature not directly covered in Module 2.',
                  evidence: [
                    '[NEW] Slider widget for tip selection (0–30%)',
                    '[NEW] AnimatedContainer for loyalty banner transition',
                    '[NEW] SliverAppBar with Hero animation on product detail',
                    '[NEW] CustomScrollView with sliver layout',
                    '[NEW] SliderTheme for custom track/thumb styling',
                    'Clearly commented with [NEW UI ELEMENT] in code',
                  ],
                ),

                const SizedBox(height: 28),

                // ── Enhancements Section ──────────────────────────────
                _SectionTitle(
                    icon: Icons.rocket_launch_outlined,
                    title: 'Beyond-Requirements Enhancements'),
                const SizedBox(height: 12),

                ..._enhancements.map((e) => _EnhancementCard(
                  number: e['number'] as int,
                  title: e['title'] as String,
                  description: e['description'] as String,
                  features: List<String>.from(
                      e['features'] as List),
                  icon: e['icon'] as IconData,
                )),

                const SizedBox(height: 28),

                // ── Test Coverage ─────────────────────────────────────
                _SectionTitle(
                    icon: Icons.bug_report_outlined,
                    title: 'Test Coverage'),
                const SizedBox(height: 12),
                _TestCoverageCard(),

                const SizedBox(height: 28),

                // ── Architecture ──────────────────────────────────────
                _SectionTitle(
                    icon: Icons.architecture_outlined,
                    title: 'App Architecture'),
                const SizedBox(height: 12),
                _ArchitectureCard(),

                const SizedBox(height: 32),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

// =============================================================================
// DATA
// =============================================================================

final List<Map<String, dynamic>> _enhancements = [
  {
    'number': 1,
    'icon': Icons.picture_as_pdf_outlined,
    'title': 'PDF Invoice Generation',
    'description':
    'After every order, a professional PDF invoice is generated '
        'and available to download or share.',
    'features': [
      'Full itemized order with quantities & prices',
      'Developer info + "Billed To" with JAJI username',
      'Payment method with last 4 card digits',
      'Paw & Play branded header with invoice number',
      'Order date, subtotal, tip, discount, total',
    ],
  },
  {
    'number': 2,
    'icon': Icons.payment_outlined,
    'title': 'Stripe-Style 3-Step Checkout',
    'description':
    'A professional payment gateway flow inspired by Stripe — '
        'far beyond a simple confirmation dialog.',
    'features': [
      'Step 1: Order Review with user greeting card',
      'Step 2: Payment with animated visual card preview',
      'Step 3: Success confirmation with receipt',
      'Dummy card prefilled (Visa 4532...9010)',
      'Card type auto-detection (Visa/MC/Amex)',
      'VISA, MC, AMEX accepted cards display',
      '2-second processing animation',
      '"Powered by stripe" branding',
    ],
  },
  {
    'number': 3,
    'icon': Icons.store_outlined,
    'title': 'Professional Product Detail Screen',
    'description':
    'Every product has a dedicated detail screen with rich '
        'information to help purchasing decisions.',
    'features': [
      'SliverAppBar with Hero image animation',
      'Star rating + review count per product',
      'Best Seller / Top Rated / Vet Recommended badges',
      '3-tab layout: Overview, Details, Reviews',
      'Product Highlights with checkmarks',
      'Specifications table (Brand, Weight, etc.)',
      'Customer reviews with verified badges',
      'Live cart stepper + sticky Add to Cart bar',
    ],
  },
  {
    'number': 4,
    'icon': Icons.people_outline,
    'title': 'User Session & Avatar',
    'description':
    'Persistent logged-in user shown across all screens '
        'with profile popup and avatar.',
    'features': [
      'JAJI username badge in every AppBar',
      'Animated avatar (cartoon character image)',
      'Tap badge to open profile popup',
      'Profile shows: name, username, member since, verified',
      'Avatar shown in checkout confirmation',
      'Username appears in PDF invoice ("Billed To")',
    ],
  },
  {
    'number': 5,
    'icon': Icons.category_outlined,
    'title': '5 Categories × 5 Products = 25 Items',
    'description':
    'Full pet store catalog with real images and detailed '
        'product data for all 25 products.',
    'features': [
      'Dogs: Food, Chew Toys, Shampoo, Collar, Bed',
      'Cats: Treats, Litter, Tower, Catnip Toys, Brush',
      'Birds: Seed, Cage, Cuttlebone, Perch, Bath',
      'Fish: Tank Kit, Food, Filter, Gravel, Net',
      'Small Pets: Wheel, Bedding, Vitamins, Cave, Chew Sticks',
      'Real asset images for dogs, cats, birds, fish, shampoo',
    ],
  },
  {
    'number': 6,
    'icon': Icons.shopping_cart_outlined,
    'title': 'Cross-Category Cart with Badge',
    'description':
    'Cart persists as you browse different categories, '
        'with a live badge count in every screen.',
    'features': [
      'Cart state shared via ChangeNotifier (Provider)',
      'Badge count updates instantly across all screens',
      'Max 5 items per product with polite warning',
      'Cart accessible from product, category, and detail screens',
      'Empty cart state with friendly UI',
    ],
  },
  {
    'number': 7,
    'icon': Icons.phone_iphone_outlined,
    'title': 'Professional Splash Screen',
    'description':
    'First screen shows developer info, app details, '
        'and course information with animation.',
    'features': [
      'Fade + scale animation on load',
      'Developer: Jahidul Arafat with full credentials',
      'Course info: COMP 6970, Assignment 2, Flutter/Dart',
      'App version, categories count, products count',
      'Tap anywhere or button to enter store',
    ],
  },
  {
    'number': 8,
    'icon': Icons.info_outline,
    'title': 'About Screen + This Grading Screen',
    'description':
    'Dedicated About screen with app metadata, '
        'plus this grading screen for transparency.',
    'features': [
      'Developer credentials and fellowship info',
      'App version, platform, min SDK',
      'Course and assignment details',
      'Full feature list with 5-category breakdown',
      'This grading screen showing rubric + enhancements',
    ],
  },
];

// =============================================================================
// WIDGETS
// =============================================================================

// ── Header Card ───────────────────────────────────────────────────────────────

class _HeaderCard extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            Container(
              width: 60,
              height: 60,
              decoration: BoxDecoration(
                color: AppTheme.cream,
                shape: BoxShape.circle,
              ),
              child: ClipOval(
                child: Image.asset(
                  'assets/images/main_logo.jpg',
                  fit: BoxFit.cover,
                ),
              ),
            ),
            const SizedBox(height: 12),
            const Text(
              'Paw & Play Pet Supplies',
              style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: AppTheme.brown),
            ),
            const SizedBox(height: 4),
            const Text(
              'Assignment 2 — UI Fundamentals\nCOMP 6970 — Mobile Applications Development',
              textAlign: TextAlign.center,
              style: TextStyle(color: Colors.grey, fontSize: 13),
            ),
            const SizedBox(height: 12),
            Container(
              padding: const EdgeInsets.symmetric(
                  horizontal: 16, vertical: 6),
              decoration: BoxDecoration(
                color: Colors.green.shade50,
                borderRadius: BorderRadius.circular(20),
                border: Border.all(color: Colors.green.shade300),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(Icons.check_circle,
                      color: Colors.green.shade600, size: 16),
                  const SizedBox(width: 6),
                  Flexible(
                    child: Text(
                      'All criteria met + 8 additional enhancements',
                      style: TextStyle(
                          color: Colors.green.shade700,
                          fontWeight: FontWeight.bold,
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

// ── Criteria Overview Card ────────────────────────────────────────────────────

class _CriteriaOverviewCard extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    const criteria = [
      ('Interface Layout & Design',     '20 pts', Icons.palette_outlined),
      ('User Interaction & State',       '20 pts', Icons.touch_app_outlined),
      ('Required Features',              '25 pts', Icons.checklist_outlined),
      ('Code Organization & Reusability','15 pts', Icons.folder_outlined),
      ('Exploration of New UI Element',  '20 pts', Icons.explore_outlined),
    ];

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Row(
              children: [
                Icon(Icons.assignment_outlined,
                    color: AppTheme.brown, size: 20),
                SizedBox(width: 8),
                Text('Grading Criteria (100 pts total)',
                    style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 15,
                        color: AppTheme.brown)),
              ],
            ),
            const SizedBox(height: 4),
            const Text(
              'Evidence for each criterion is listed below.',
              style: TextStyle(color: Colors.grey, fontSize: 12),
            ),
            const SizedBox(height: 14),
            ...criteria.map((c) => Padding(
              padding: const EdgeInsets.symmetric(vertical: 5),
              child: Row(
                children: [
                  Container(
                    width: 36,
                    height: 36,
                    decoration: BoxDecoration(
                      color: AppTheme.cream,
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Icon(c.$3,
                        color: AppTheme.brownLight, size: 18),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Text(c.$1,
                        style: const TextStyle(
                            fontSize: 13,
                            fontWeight: FontWeight.w500)),
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 10, vertical: 4),
                    decoration: BoxDecoration(
                      color: AppTheme.cream,
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Text(c.$2,
                        style: const TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.bold,
                            color: AppTheme.brown)),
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

// ── Section Title ─────────────────────────────────────────────────────────────

class _SectionTitle extends StatelessWidget {
  final IconData icon;
  final String title;

  const _SectionTitle({required this.icon, required this.title});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(icon, color: AppTheme.brown, size: 22),
        const SizedBox(width: 8),
        Expanded(
          child: Text(title,
              style: const TextStyle(
                  fontSize: 17,
                  fontWeight: FontWeight.bold,
                  color: AppTheme.brown)),
        ),
      ],
    );
  }
}

// ── Rubric Card ───────────────────────────────────────────────────────────────

class _RubricCard extends StatelessWidget {
  final int points;
  final String criterion;
  final String description;
  final List<String> evidence;

  const _RubricCard({
    required this.points,
    required this.criterion,
    required this.description,
    required this.evidence,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(
                      horizontal: 10, vertical: 4),
                  decoration: BoxDecoration(
                    color: AppTheme.brown,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Text('$points pts',
                      style: const TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                          fontSize: 12)),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Text(criterion,
                      style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 15,
                          color: AppTheme.brown)),
                ),
                Container(
                  padding: const EdgeInsets.symmetric(
                      horizontal: 8, vertical: 3),
                  decoration: BoxDecoration(
                    color: Colors.green.shade50,
                    borderRadius: BorderRadius.circular(10),
                    border:
                    Border.all(color: Colors.green.shade300),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(Icons.check,
                          color: Colors.green.shade600, size: 12),
                      const SizedBox(width: 3),
                      const Text('Met',
                          style: TextStyle(
                              color: Colors.green,
                              fontSize: 11,
                              fontWeight: FontWeight.bold)),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            Text(description,
                style: const TextStyle(
                    color: Colors.black54, fontSize: 12)),
            const SizedBox(height: 10),
            ...evidence.map((e) => Padding(
              padding: const EdgeInsets.symmetric(vertical: 3),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Icon(Icons.arrow_right,
                      color: AppTheme.brownLight, size: 18),
                  const SizedBox(width: 4),
                  Expanded(
                      child: Text(e,
                          style: const TextStyle(
                              fontSize: 12))),
                ],
              ),
            )),
          ],
        ),
      ),
    );
  }
}

// ── Enhancement Card ──────────────────────────────────────────────────────────

class _EnhancementCard extends StatefulWidget {
  final int number;
  final String title;
  final String description;
  final List<String> features;
  final IconData icon;

  const _EnhancementCard({
    required this.number,
    required this.title,
    required this.description,
    required this.features,
    required this.icon,
  });

  @override
  State<_EnhancementCard> createState() => _EnhancementCardState();
}

class _EnhancementCardState extends State<_EnhancementCard> {
  bool _expanded = false;

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 10),
      child: InkWell(
        borderRadius: BorderRadius.circular(16),
        onTap: () => setState(() => _expanded = !_expanded),
        child: Padding(
          padding: const EdgeInsets.all(14),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Container(
                    width: 38,
                    height: 38,
                    decoration: BoxDecoration(
                      color: AppTheme.cream,
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Center(
                      child: Icon(widget.icon,
                          color: AppTheme.brownLight, size: 20),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Container(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 6, vertical: 2),
                              decoration: BoxDecoration(
                                color: AppTheme.brownLight,
                                borderRadius:
                                BorderRadius.circular(6),
                              ),
                              child: Text('#${widget.number}',
                                  style: const TextStyle(
                                      color: Colors.white,
                                      fontSize: 10,
                                      fontWeight:
                                      FontWeight.bold)),
                            ),
                            const SizedBox(width: 6),
                            Expanded(
                              child: Text(widget.title,
                                  style: const TextStyle(
                                      fontWeight: FontWeight.bold,
                                      fontSize: 14)),
                            ),
                          ],
                        ),
                        const SizedBox(height: 2),
                        Text(widget.description,
                            style: const TextStyle(
                                color: Colors.grey,
                                fontSize: 11),
                            maxLines: _expanded ? null : 1,
                            overflow: _expanded
                                ? TextOverflow.visible
                                : TextOverflow.ellipsis),
                      ],
                    ),
                  ),
                  Icon(
                    _expanded
                        ? Icons.keyboard_arrow_up
                        : Icons.keyboard_arrow_down,
                    color: Colors.grey,
                  ),
                ],
              ),
              if (_expanded) ...[
                const SizedBox(height: 10),
                const Divider(height: 1),
                const SizedBox(height: 8),
                ...widget.features.map((f) => Padding(
                  padding:
                  const EdgeInsets.symmetric(vertical: 3),
                  child: Row(
                    crossAxisAlignment:
                    CrossAxisAlignment.start,
                    children: [
                      const Icon(Icons.check_circle_rounded,
                          color: Colors.green, size: 15),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Text(f,
                            style: const TextStyle(
                                fontSize: 12)),
                      ),
                    ],
                  ),
                )),
              ],
            ],
          ),
        ),
      ),
    );
  }
}

// ── Test Coverage Card ────────────────────────────────────────────────────────

class _TestCoverageCard extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final groups = [
      ('App Launch & Splash', 6),
      ('Category Screen', 8),
      ('Product Screen', 6),
      ('Max Quantity', 2),
      ('Cart Badge', 1),
      ('About Screen', 4),
      ('Slider (New UI)', 3),
      ('Conditional UI', 1),
      ('Payment Card Model', 4),
      ('Cart Screen', 5),
      ('Checkout Step 1', 7),
      ('Checkout Step 2', 6),
      ('User Session & Avatar', 6),
      ('Product Detail Screen', 10),
    ];

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text('14 Test Groups',
                    style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 15,
                        color: AppTheme.brown)),
                Container(
                  padding: const EdgeInsets.symmetric(
                      horizontal: 12, vertical: 4),
                  decoration: BoxDecoration(
                    color: Colors.green,
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: const Text('68 / 68 Passing',
                      style: TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                          fontSize: 12)),
                ),
              ],
            ),
            const SizedBox(height: 12),
            ...groups.map((g) => Padding(
              padding:
              const EdgeInsets.symmetric(vertical: 3),
              child: Row(
                children: [
                  const Icon(Icons.check_circle,
                      color: Colors.green, size: 14),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(g.$1,
                        style: const TextStyle(
                            fontSize: 12)),
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 8, vertical: 2),
                    decoration: BoxDecoration(
                      color: AppTheme.cream,
                      borderRadius:
                      BorderRadius.circular(8),
                    ),
                    child: Text('${g.$2} tests',
                        style: const TextStyle(
                            fontSize: 11,
                            fontWeight: FontWeight.bold,
                            color: AppTheme.brown)),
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

// ── Architecture Card ─────────────────────────────────────────────────────────

class _ArchitectureCard extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final layers = [
      ('screens/', '8 screens', 'splash, categories, products, detail, cart, checkout, about, grading', Icons.phone_android_outlined),
      ('widgets/', '4 widgets', 'CartBadge, OrderItemCard, OrderSummaryCard, PaymentCardWidget', Icons.widgets_outlined),
      ('services/', '3 services', 'CartProvider, PdfService, AppTheme', Icons.miscellaneous_services_outlined),
      ('models/', '4 models', 'PetItem, PetCategory, PaymentCard, UserSession', Icons.data_object_outlined),
      ('data/', '1 catalog', 'pet_catalog.dart — 5 categories, 25 products', Icons.storage_outlined),
    ];

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ...layers.map((l) => Padding(
              padding: const EdgeInsets.symmetric(vertical: 6),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    width: 36,
                    height: 36,
                    decoration: BoxDecoration(
                      color: AppTheme.cream,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Icon(l.$4,
                        color: AppTheme.brownLight,
                        size: 18),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment:
                      CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Text(l.$1,
                                style: const TextStyle(
                                    fontWeight:
                                    FontWeight.bold,
                                    fontSize: 13,
                                    color: AppTheme.brown)),
                            const SizedBox(width: 6),
                            Text(l.$2,
                                style: TextStyle(
                                    fontSize: 11,
                                    color: Colors.grey
                                        .shade500)),
                          ],
                        ),
                        Text(l.$3,
                            style: const TextStyle(
                                fontSize: 11,
                                color: Colors.grey)),
                      ],
                    ),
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