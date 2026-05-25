# 🐾 Paw & Play Pet Supplies Store
### Assignment 2 — UI Fundamentals
### COMP 6910 — Mobile Applications Development

---

## 🎬 App Demo Video

[![Paw & Play — App Demo](https://img.youtube.com/vi/cHHtiJiKY9M/maxresdefault.jpg)](https://youtu.be/cHHtiJiKY9M)

> **▶️ [Watch Full Demo on YouTube](https://youtu.be/cHHtiJiKY9M)**
>
> Complete walkthrough: Splash → Categories → Product Detail → Cart → Stripe Checkout → PDF Invoice

---

## 🔁 CI/CD Pipeline — GitHub Actions

[![🐾 Flutter CI](https://github.com/COMP6970-MobileAppDev-Summer2026-AU/Assignment_2/actions/workflows/flutter_ci.yml/badge.svg)](https://github.com/COMP6970-MobileAppDev-Summer2026-AU/Assignment_2/actions/workflows/flutter_ci.yml)
[![🔎 PR Sanity Check](https://github.com/COMP6970-MobileAppDev-Summer2026-AU/Assignment_2/actions/workflows/pr_check.yml/badge.svg)](https://github.com/COMP6970-MobileAppDev-Summer2026-AU/Assignment_2/actions/workflows/pr_check.yml)
![Flutter](https://img.shields.io/badge/Flutter-3.32.0-02569B?logo=flutter)
![Dart](https://img.shields.io/badge/Dart-3.0+-0175C2?logo=dart)
![Tests](https://img.shields.io/badge/Tests-68%20passing-brightgreen?logo=checkmarx)
![Platform](https://img.shields.io/badge/Platform-iOS%20%7C%20Android-lightgrey?logo=apple)

### Overview

Every `git push` automatically triggers a **4-job pipeline** on GitHub Actions:

```
git push origin main
        │
        ▼
┌─────────────────────────────────────────────────────────────┐
│                  GitHub Actions Pipeline                     │
│                                                             │
│  Job 1           Job 2           Job 3        Job 4        │
│  ─────────       ─────────       ──────────   ──────────   │
│  🔍 Analyze  →  🧪 Test     →  🍎 iOS     │  🤖 Android  │
│  (lint +         (68 tests +     (no-codesign) (debug APK) │
│   format)         coverage)                                 │
│                       │                                     │
│                       ▼                                     │
│                  Job 5: 📋 Summary Report (always)          │
└─────────────────────────────────────────────────────────────┘
```

### Workflow Files

| File | Trigger | Purpose |
|---|---|---|
| `.github/workflows/flutter_ci.yml` | Push to `main`/`master`/`develop` | Full pipeline: analyze → test → build iOS + Android |
| `.github/workflows/pr_check.yml` | Pull Request to `main`/`master` | Fast gate check (< 5 min): analyze + test |
| `.github/workflows/test_report.yml` | After CI completes | Auto-posts test results as PR comment |

### Job Details

#### Job 1 — 🔍 Static Analysis
```bash
flutter analyze --fatal-warnings    # linting + type checking
dart format --set-exit-if-changed   # formatting check
```

#### Job 2 — 🧪 Widget Tests
```bash
flutter test \
  --reporter expanded \
  --coverage \
  test/widget_test.dart
# → 68 tests / 14 groups / must all pass
```
Coverage report uploaded to **Codecov** automatically.

#### Job 3 — 🍎 iOS Build
```bash
flutter build ios --release --no-codesign
# → Runner.app artifact saved for 7 days
```

#### Job 4 — 🤖 Android Build
```bash
flutter build apk --debug
# → app-debug.apk artifact saved for 7 days
```

#### Job 5 — 📋 Summary Report
Always runs — posts a summary table to the GitHub Actions run:

```
| Job                     | Status   |
|-------------------------|----------|
| 🔍 Static Analysis      | success  |
| 🧪 Widget Tests (68)    | success  |
| 🍎 Build iOS            | success  |
| 🤖 Build Android APK    | success  |
```

### PR Auto-Comment

When a pull request is opened, GitHub Actions automatically posts a comment:

```
✅ CI Pipeline — All checks passed

| Job                     | Result      |
|-------------------------|-------------|
| 🔍 Static Analysis      | ✅ Passed   |
| 🧪 Widget Tests (68/68) | ✅ Passed   |
| 🍎 iOS Build            | ✅ Built    |
| 🤖 Android APK          | ✅ Built    |

Branch: `feature/xyz` → `main`
Commit: `a1b2c3d`
[View full run →](https://github.com/...)
```

### Where to See Results

| Location | What You See |
|---|---|
| `github.com/…/actions` | All workflow runs with full logs |
| Commit → ✅ / ❌ icon | Instant pass/fail on every commit |
| PR → "Checks" tab | Per-job status before merge |
| PR → Comments | Auto-posted test report |
| README badges (top) | Live pipeline status |

### Pipeline Setup

```bash
# Workflows are already in .github/workflows/
# They activate automatically on the next push.

# Trigger manually from GitHub UI:
# → Actions tab → "🐾 Paw & Play — Flutter CI" → "Run workflow"

# Or push any change to trigger automatically:
git add .
git commit -m "ci: trigger pipeline"
git push
```

---

## 👨‍💻 Developer Information

| Field | Details |
|---|---|
| **Name** | Jahidul Arafat |
| **Username** | JAJI |
| **Title** | PhD Student, Department of Computer Science & Software Engineering |
| **Fellowship** | Presidential & Woltosz Graduate Research Fellow |
| **Industry** | Former L3 Senior Solution Architect (MLOps), Oracle (Singapore) |
| **Course** | COMP 6910 — Mobile Applications Development |
| **Assignment** | Assignment 2 — UI Fundamentals |
| **Track** | Flutter / Dart (Cross-Platform) |
| **IDE** | Android Studio |
| **Version** | 1.0.0+1 |

---

## 📱 App Overview

**Paw & Play** is a production-quality Flutter mobile application for ordering pet supplies. It features a complete shopping experience — from browsing 25 products across 5 pet categories, through a Stripe-style 3-step checkout, all the way to a downloadable PDF invoice.

### Key Highlights
- 5 pet categories × 5 products = **25 total products**
- **Stripe-style 3-step checkout** with animated payment flow
- **PDF invoice** generation after every order
- **Professional product detail screen** with ratings, tabs, and reviews
- **Logged-in user session** (JAJI) with avatar across all screens
- **68 widget tests** across 14 test groups — all passing

---

## 🗂 Project Structure

```
assignment_2_pet_supplies/
├── lib/
│   ├── main.dart
│   ├── models/
│   │   ├── pet_item.dart          # PetItem, PetCategory (maxQuantity=5)
│   │   ├── payment_card.dart      # PaymentCard + dummy Visa card
│   │   └── user_session.dart      # UserSession.current (JAJI)
│   ├── data/
│   │   └── pet_catalog.dart       # 5 categories × 5 products = 25 items
│   ├── services/
│   │   ├── cart_provider.dart     # ChangeNotifier cart state
│   │   ├── pdf_service.dart       # PDF invoice generation
│   │   └── app_theme.dart         # Sky gradient, brown palette, AppTheme
│   ├── widgets/
│   │   ├── shared_widgets.dart    # CartBadge, OrderItemCard, OrderSummaryCard
│   │   └── payment_card_widget.dart # Visual card + editable form
│   └── screens/
│       ├── splash_screen.dart     # Animated splash with developer info
│       ├── category_screen.dart   # 5 category grid + JAJI badge
│       ├── product_screen.dart    # Products per category + tap for detail
│       ├── product_detail_screen.dart # SliverAppBar, tabs, reviews, cart
│       ├── cart_screen.dart       # Tip slider, member discount, summary
│       ├── checkout_screen.dart   # Stripe 3-step: Review→Payment→Confirm
│       ├── about_screen.dart      # Developer info + grading button
│       └── grading_screen.dart    # Assignment rubric + enhancements
├── assets/
│   └── images/
│       ├── main_logo.jpg          # Store logo
│       ├── dog.jpg                # Dogs category
│       ├── cat.jpg                # Cats category
│       ├── bird.jpg               # Birds category
│       ├── fish.jpg               # Fish category
│       ├── shampo.jpg             # Shampoo product
│       └── user_avatar.jpg        # JAJI logged-in avatar
├── test/
│   └── widget_test.dart           # 68 tests, 14 groups
└── pubspec.yaml
```

---

## 🛒 Product Catalog (25 Products)

### 🐕 Dogs (5 products)
| Product | Price |
|---|---|
| Premium Dog Food (grain-free, 5 lbs) | $24.99 |
| Chew Toy Set (durable rubber, 3-pack) | $14.99 |
| Dog Shampoo & Conditioner (oatmeal & aloe) | $11.49 |
| Adjustable Dog Collar (reflective nylon) | $9.99 |
| Orthopedic Dog Bed (memory foam) | $49.99 |

### 🐱 Cats (5 products)
| Product | Price |
|---|---|
| Cat Treats Variety Pack (3 flavors) | $12.49 |
| Premium Cat Litter (clumping, 20 lbs) | $19.99 |
| Cat Tower & Scratcher (48 inch, multi-level) | $59.99 |
| Catnip Toy Bundle (organic, 6-pack) | $8.99 |
| Pet Shampoo & Conditioner (natural oat) | $15.49 |

### 🐦 Birds (5 products)
| Product | Price |
|---|---|
| Wild Bird Seed Mix (premium blend, 2 lbs) | $8.99 |
| Deluxe Bird Cage (stainless, 24×18 inch) | $79.99 |
| Cuttlebone Pack (natural calcium, 3-pack) | $5.49 |
| Wooden Bird Perch Set (natural wood, 3 sizes) | $12.99 |
| Bird Bath Bowl (ceramic, easy to clean) | $9.99 |

### 🐠 Fish (5 products)
| Product | Price |
|---|---|
| Fish Tank Starter Kit (10-gallon + LED) | $49.99 |
| Tropical Fish Food (flake formula, 1.5 oz) | $6.99 |
| Aquarium Water Filter (quiet, 30 gal) | $24.99 |
| Colored Aquarium Gravel (natural, 5 lbs) | $8.49 |
| Fine Mesh Fish Net (soft nylon, 4-inch) | $4.99 |

### 🐹 Small Pets (5 products)
| Product | Price |
|---|---|
| Silent Hamster Wheel (ball-bearing, 8-inch) | $16.99 |
| Small Pet Bedding (paper-based, odor control) | $11.99 |
| Vitamin C Drops (for guinea pigs, 4 oz) | $7.49 |
| Hideout Cave (ceramic, cool & cozy) | $13.99 |
| Wooden Chew Sticks (apple wood, 20-pack) | $6.99 |

---

## 🖥 Screen Guide

### 1. Splash Screen
- Fade + scale animation on launch
- Developer info: Jahidul Arafat, COMP 6910, Assignment 2
- App stats: 5 categories, 25 products, Flutter/Dart
- "Enter the Store" button

### 2. Category Screen
- 5 pet category cards with real images (dog, cat, bird, fish + emoji)
- **JAJI** username badge + avatar in AppBar — tap to view profile popup
- Live cart badge in top-right corner
- Welcome banner with "Max 5 items per product" reminder

### 3. Product Screen
- 5 products per category with quantity stepper
- "Tap any product to view details" hint
- Max 5 per item enforced with polite SnackBar warning
- View Cart button appears after adding items

### 4. Product Detail Screen *(Enhancement #3)*
- `SliverAppBar` with **Hero animation** from product list
- Badges: Best Seller / Top Rated / Vet Recommended / Premium / New
- Star rating + review count (e.g. ⭐ 4.8 · 1,243 reviews)
- **3 tabs:**
  - **Overview** — Product highlights with checkmarks
  - **Details** — Specifications table (Brand, Weight, etc.)
  - **Reviews** — Customer reviews with verified badges
- Live "In your cart" stepper
- Sticky **Add to Cart** bottom bar

### 5. Cart Screen
- Items list with quantity steppers
- **[NEW UI ELEMENT]** `Slider` for tip selection (0–30%)
- `SliderTheme` for custom track/thumb styling
- `AnimatedContainer` for conditional loyalty banner (subtotal > $50)
- `Switch` for 10% member discount
- Live order summary (subtotal + tip − discount)
- **"Proceed to Checkout"** button with Stripe trust badge

### 6. Checkout Screen *(Enhancement #2)*
**3-step Stripe-style flow:**

| Step | Content |
|---|---|
| **1 · Review** | User greeting card (JAJI + verified), order items, totals, "Continue to Payment" |
| **2 · Payment** | Stripe-branded header, animated visual credit card, card form (auto-formats number/expiry), VISA / MC / AMEX accepted cards, "Pay $XX.XX" button, 2-second processing spinner |
| **3 · Confirmation** | JAJI avatar + checkmark, thank you message, purchase summary, card used (last 4 digits), ⭐ rating request, owner contact info (+1 334.733.3544), **Get Invoice** / **Home** buttons |

### 7. About Screen
- Developer credentials (name, title, fellowship, industry)
- App metadata (version 1.0.0, Flutter/Dart, Assignment 2)
- Full feature list
- **→ "View Assignment 2 Grading Criteria"** button

### 8. Grading Screen *(Enhancement #8)*
- Assignment rubric (5 criteria with point values and evidence)
- 8 beyond-requirements enhancements (expandable cards)
- Test coverage table (68 tests / 14 groups)
- App architecture overview

---

## 🔄 App Navigation Flow

```
Splash Screen
    └─→ Category Screen
            ├─→ Product Screen
            │       └─→ Product Detail Screen
            │               └─→ Cart Screen (via CartBadge)
            ├─→ Cart Screen (via CartBadge)
            │       └─→ Checkout Screen
            │               └─→ Step 1: Review
            │               └─→ Step 2: Payment
            │               └─→ Step 3: Confirmation + PDF Invoice
            └─→ About Screen
                    └─→ Grading Screen
```

---

## ✅ Assignment Rubric Coverage

### 1. Interface Layout & Design (20 pts)
- Sky gradient background — consistent across all 8 screens
- Real asset images: `dog.jpg`, `cat.jpg`, `bird.jpg`, `fish.jpg`, `shampo.jpg`, `main_logo.jpg`, `user_avatar.jpg`
- Consistent brown/amber color scheme via `AppTheme`
- Rounded cards with proper spacing throughout
- Hero animation on product images (list → detail)
- Stripe-branded checkout UI

### 2. User Interaction & State (20 pts)
- `setState()` for quantity steppers per product
- `Slider` tip updates live order total in real time
- `Switch` toggles 10% member discount
- Cart badge updates instantly across all screens
- Payment card form updates visual card preview live
- Tab switching on product detail screen

### 3. Required Features (25 pts)
- 25 products across 5 categories (5 per category)
- Each product has: name, price, image, description
- Conditional loyalty banner when subtotal > $50
- Live total calculation: subtotal + tip − member discount
- Stripe-style 3-step checkout with confirmation
- PDF invoice generated and downloadable after order

### 4. Code Organization & Reusability (15 pts)
- `models/` — PetItem, PetCategory, PaymentCard, UserSession
- `data/` — pet_catalog.dart (25 products)
- `services/` — CartProvider (ChangeNotifier), PdfService, AppTheme
- `widgets/` — CartBadge, OrderItemCard, OrderSummaryCard, PaymentCardWidget
- `screens/` — 8 fully separate screens
- 68 widget tests across 14 test groups

### 5. New UI Element (20 pts)
```dart
// [NEW UI ELEMENT] — Slider widget, not covered in Module 2
Slider(
value: cart.tipPercent,
min: 0,
max: 30,
divisions: 6,
label: '${cart.tipPercent.toInt()}%',
onChanged: cart.setTipPercent,
)
```
Additional new widgets used:
- `AnimatedContainer` — loyalty banner transition
- `SliverAppBar` + `CustomScrollView` — product detail screen
- `Hero` — product image animation between screens
- `SliderTheme` — custom track/thumb/overlay styling

---

## 🚀 Beyond-Requirements Enhancements

### Enhancement #1 — PDF Invoice Generation
After every order a professional branded PDF invoice is generated:
- Itemized order with quantities and prices
- "Billed To" section with JAJI username and member since date
- Payment method with card type and last 4 digits
- Paw & Play branded header with order number
- Subtotal, tip, discount, and total

### Enhancement #2 — Stripe-Style 3-Step Checkout
A professional payment gateway flow:
- Step 1: Order review with JAJI greeting card and order total
- Step 2: Animated visual credit card preview that updates as you type
- Auto-formats card number (XXXX XXXX XXXX XXXX) and expiry (MM/YY)
- Card type auto-detection — Visa (4xxx), Mastercard (5xxx), Amex (3xxx)
- 2-second payment processing animation with spinner
- Step 3: Full confirmation with receipt, rating request, and support contact

### Enhancement #3 — Professional Product Detail Screen
Every product has a dedicated detail screen:
- SliverAppBar with Hero image animation from list
- Best Seller / Top Rated / Vet Recommended / Premium / New badges
- Star rating + review count per product
- 3-tab layout: Overview (highlights), Details (specs), Reviews (verified)
- Live cart stepper showing current quantity and subtotal
- Sticky "Add to Cart" bottom bar always visible

### Enhancement #4 — User Session & Avatar
- JAJI username badge visible in every AppBar
- Cartoon avatar image across all screens
- Tap badge to open full profile popup (name, username, member since, verified)
- Avatar appears prominently in checkout confirmation dialog
- Username shown in PDF invoice "Billed To" section

### Enhancement #5 — 5 Categories × 5 Products = 25 Items
- Real asset images for dogs, cats, birds, fish, and shampoo products
- Every product has: name, price, description, optional image
- Product detail data: ratings, review counts, badges, highlights, specs, reviews
- Fully enriched data for all 10 dogs + cats products

### Enhancement #6 — Cross-Category Cart with Badge
- Cart state persisted via `ChangeNotifier` (Provider pattern)
- Badge count updates instantly when adding/removing from any screen
- Max 5 items per product enforced with friendly SnackBar warning
- Cart accessible from category, product list, and product detail screens
- Empty cart state with friendly illustration

### Enhancement #7 — Professional Animated Splash Screen
- Fade-in + scale animation on launch
- Full developer credentials: name, title, fellowship, industry
- Course details: COMP 6910, Module 2, Flutter/Dart
- App stats: 5 categories, 25 products, version 1.0.0
- Tap anywhere or "Enter the Store" button to proceed

### Enhancement #8 — About Screen + Grading Screen
- About screen shows full developer info, app metadata, feature list
- Grading screen shows assignment rubric with evidence for each criterion
- 8 expandable enhancement cards (tap to expand/collapse)
- Test coverage table: 68 tests / 14 groups
- Architecture overview with folder structure

---

## 💳 Dummy Payment Card

Pre-filled in checkout for testing:

| Field | Value |
|---|---|
| Card Number | 4532 1234 5678 **9010** |
| Card Holder | Jahidul Arafat |
| Expiry | 12/28 |
| CVV | 123 |
| Type | Visa |
| Last 4 | **9010** |

The last 4 digits (**9010**) appear in the checkout confirmation and PDF invoice.

---

## 🧪 Test Coverage — 68 Tests / 14 Groups

```
flutter test --reporter expanded
```

| # | Group | Tests | Coverage |
|---|---|---|---|
| 1 | App Launch & Splash Screen | 6 | Launch, title, dev name, course info, navigation |
| 2 | Category Screen | 8 | All 5 categories, cart badge, navigation |
| 3 | Product Screen | 6 | 5 products, quantities, stepper, tap hint |
| 4 | Max Quantity Restriction | 2 | Hard limit at 5, quantity stays at 5 |
| 5 | Cart Badge | 1 | Count updates after adding item |
| 6 | About Screen | 4 | Dev name, course, version, assignment |
| 7 | New UI Element — Slider | 3 | Exists, label, initial value = 10 |
| 8 | Conditional UI | 1 | Loyalty banner hidden when subtotal low |
| 9 | Payment Card Model | 4 | Dummy card: holder, last 4, type, masked number |
| 10 | Cart Screen | 5 | Title, JAJI, Proceed to Checkout, Stripe badge |
| 11 | Checkout Step 1 Review | 7 | Title, step indicator, JAJI greeting, items, buttons |
| 12 | Checkout Step 2 Payment | 6 | Stripe header, card form, card types, Pay button |
| 13 | User Session & Avatar | 6 | Username, display name, avatar path, badge, popup |
| 14 | Product Detail Screen | 10 | Navigation, name, price, 3 tabs, cart, Add to Cart |
| | **Total** | **68** | **All passing ✅** |

---

## ⚙️ Setup & Installation

### Prerequisites
- Flutter SDK ≥ 3.12.0
- Dart SDK ≥ 3.0.0
- Xcode (for iOS) or Android Studio (for Android)
- A connected device or simulator

### Clone & Run

```bash
# 1. Navigate to project
cd ~/Study/COMP_6910_Mobile_App_Summer_2026/assignment_2_pet_supplies

# 2. Install dependencies
flutter pub get

# 3. Run analysis
flutter analyze

# 4. Run tests
flutter test --reporter expanded

# 5. Run the app
flutter run

# Target a specific device
flutter run -d ios       # iOS Simulator
flutter run -d android   # Android Emulator
flutter run -d macos     # macOS desktop
```

### Expected Output
```
flutter analyze → No issues found  (3 info warnings only)
flutter test    → 68/68 All tests passed!
flutter run     → App launches on device/simulator
```

---

## 📦 Dependencies

```yaml
dependencies:
  flutter:
    sdk: flutter
  cupertino_icons: ^1.0.8
  provider: ^6.1.2        # Cart state management (ChangeNotifier)
  pdf: ^3.11.0            # PDF invoice generation
  printing: ^5.13.0       # PDF preview and sharing

dev_dependencies:
  flutter_test:
    sdk: flutter
  flutter_lints: ^6.0.0
```

### Known Warnings (non-breaking)
- `printing` plugin does not yet support Swift Package Manager for iOS/macOS
  → Contact plugin maintainers; does not affect functionality
- 7 packages have newer versions incompatible with current constraints
  → Run `flutter pub outdated` for details

---

## 🎨 Design System

| Token | Value | Usage |
|---|---|---|
| `AppTheme.brown` | `#6B3F1A` | Primary color, AppBar gradient start |
| `AppTheme.brownLight` | `#E07B39` | Accent, prices, icons |
| `AppTheme.cream` | `#FFF0E0` | Card backgrounds, input fills |
| `AppTheme.skyGradient` | `#87CEEB → #E0F4FF` | Fixed screen background |
| `AppTheme.appBarGradient` | `#6B3F1A → #E07B39` | All AppBars + checkout |

---

## 📁 Asset List

| File | Used In |
|---|---|
| `assets/images/main_logo.jpg` | AppBar logo, splash screen, about screen |
| `assets/images/dog.jpg` | Dogs category card, Premium Dog Food product |
| `assets/images/cat.jpg` | Cats category card, Cat Treats product |
| `assets/images/bird.jpg` | Birds category card, Bird Seed Mix product |
| `assets/images/fish.jpg` | Fish category card, Fish Tank Kit product |
| `assets/images/shampo.jpg` | Dog Shampoo product, Cat Brush product |
| `assets/images/user_avatar.jpg` | JAJI avatar in all AppBars and checkout |

---

## 🙏 Acknowledgements

- Flutter & Dart — Google
- Provider package — Remi Rousselet
- pdf + printing packages — David PHAM-VAN
- Stripe — UI/UX design inspiration for checkout flow
- Course: COMP 6910 — Mobile Applications Development

---

*Built with Flutter & ❤️ for pets 🐾 — COMP 6910 Assignment 2 — Summer 2026*

---

## 🏗 Architecture

### Architectural Pattern
This app follows a **layered clean architecture** with a unidirectional data flow:

```
┌─────────────────────────────────────────────────────────────────┐
│                         PRESENTATION LAYER                       │
│                          (screens + widgets)                     │
│                                                                  │
│  SplashScreen  CategoryScreen  ProductScreen  ProductDetailScreen│
│  CartScreen    CheckoutScreen  AboutScreen    GradingScreen      │
│                                                                  │
│  Widgets: CartBadge · OrderItemCard · OrderSummaryCard           │
│           PaymentCardWidget                                      │
└────────────────────────┬────────────────────────────────────────┘
                         │  reads/writes via context.watch / context.read
                         ▼
┌─────────────────────────────────────────────────────────────────┐
│                          SERVICE LAYER                           │
│                      (business logic + state)                    │
│                                                                  │
│  CartProvider (ChangeNotifier)   PdfService   AppTheme           │
│  ├── cartItems: List<PetItem>    └── generateAndShowInvoice()    │
│  ├── addItem() / removeItem()                                    │
│  ├── subtotal / tipAmount / discount / total                     │
│  ├── tipPercent / memberDiscount                                 │
│  └── clearCart() / getQuantity()                                 │
└────────────────────────┬────────────────────────────────────────┘
                         │  reads from
                         ▼
┌─────────────────────────────────────────────────────────────────┐
│                           DATA LAYER                             │
│                      (models + static catalog)                   │
│                                                                  │
│  Models                         Data                             │
│  ├── PetItem                    └── pet_catalog.dart             │
│  │    ├── id, categoryId             ├── petCategories [5]       │
│  │    ├── name, description          └── petCatalog [25]         │
│  │    ├── price, imagePath                                        │
│  │    └── maxQuantity = 5                                         │
│  ├── PetCategory                                                  │
│  │    ├── id, name, emoji                                         │
│  │    ├── description, imagePath                                  │
│  ├── PaymentCard                                                  │
│  │    ├── cardHolder, cardNumber                                  │
│  │    ├── expiry, cvv, cardType                                   │
│  │    ├── lastFour (getter)                                       │
│  │    ├── maskedNumber (getter)                                   │
│  │    └── dummy (static const)                                    │
│  └── UserSession                                                  │
│       ├── username, displayName                                   │
│       ├── avatarPath, memberSince                                 │
│       └── current (static const)                                 │
└─────────────────────────────────────────────────────────────────┘
```

---

### State Management — Provider Pattern

```
main.dart
└── ChangeNotifierProvider<CartProvider>
        └── PawAndPlayApp (MaterialApp)
                └── All screens consume CartProvider via:
                        context.watch<CartProvider>()  // rebuild on change
                        context.read<CartProvider>()   // one-time read
```

**CartProvider responsibilities:**
```dart
class CartProvider extends ChangeNotifier {
  final List<PetItem> _cartItems = [];

  // Reads
  List<PetItem> get cartItems    // items in cart
  int get totalItemCount         // total qty across all items
  double get subtotal            // sum of (price × qty)
  double get tipAmount           // subtotal × tipPercent / 100
  double get discount            // subtotal × 0.10 if memberDiscount
  double get total               // subtotal + tip - discount

  // Writes (each calls notifyListeners())
  bool addItem(PetItem item)     // returns false if at maxQuantity
  void removeItem(String id)
  void clearCart()
  void setTipPercent(double v)
  void setMemberDiscount(bool v)
  int getQuantity(String id)
}
```

---

### Screen → Screen Navigation

```
main.dart
└── MaterialApp (home: SplashScreen)

SplashScreen
└── Navigator.pushReplacement → CategoryScreen

CategoryScreen
├── Navigator.push → ProductScreen(categoryId)
├── Navigator.push → CartScreen          (cart badge tap)
└── Navigator.push → AboutScreen         (info icon tap)

ProductScreen
├── Navigator.push → ProductDetailScreen(item)   (card tap)
└── Navigator.push → CartScreen                  (View Cart button)

ProductDetailScreen
└── Navigator.push → CartScreen          (cart badge tap)

CartScreen
└── Navigator.push → CheckoutScreen

CheckoutScreen (3 internal steps via setState)
├── Step 0 → Step 1 (Continue to Payment)
├── Step 1 → Step 2 (Pay button → 2s delay → confirmed)
└── Step 2 → PdfService.generateAndShowInvoice()
             Navigator.popUntil(isFirst)  → back to CategoryScreen

AboutScreen
└── Navigator.push → GradingScreen
```

---

### Data Flow — Adding an Item to Cart

```
User taps [+] on ProductScreen
        │
        ▼
OrderItemCard.onAdd(true)
        │
        ▼
CartProvider.addItem(item)
        │
        ├── if qty >= maxQuantity → return false
        │       └── ProductScreen shows SnackBar warning
        │
        └── item.quantity++  OR  _cartItems.add(item)
                │
                ▼
        notifyListeners()
                │
        ┌───────┴────────────────────────────────┐
        ▼                                        ▼
CartBadge rebuilds                    CartScreen rebuilds
(shows new count)              (shows updated item + total)
```

---

### Data Flow — Placing an Order

```
CartScreen
└── "Proceed to Checkout" → CheckoutScreen

CheckoutScreen Step 1 (Review)
└── "Continue to Payment" → Step 2

CheckoutScreen Step 2 (Payment)
└── "Pay $XX.XX"
        │
        ▼
_processPayment()
├── setState(isProcessing = true)   → shows spinner
├── await Future.delayed(2 seconds) → simulates Stripe
├── generates orderNumber + orderDate
└── setState(currentStep = 2, isProcessing = false)

CheckoutScreen Step 3 (Confirmation)
└── "Get Invoice"
        │
        ▼
PdfService.generateAndShowInvoice(
  cart, orderNumber, orderDate, card
)
├── Builds pw.Document with:
│   ├── Branded header (Paw & Play logo + brown gradient)
│   ├── Billed To: JAJI / Jahidul Arafat / memberSince
│   ├── Payment: Visa **** 9010 + PAID badge
│   ├── Item table: name × qty = subtotal
│   └── Total breakdown: subtotal + tip - discount = total
└── Printing.layoutPdf() → device PDF viewer

cart.clearCart() → notifyListeners()
Navigator.popUntil(isFirst) → CategoryScreen
```

---

### Widget Composition — ProductDetailScreen

```
ProductDetailScreen (StatefulWidget)
├── _selectedTab: int (0=Overview, 1=Details, 2=Reviews)
│
└── Scaffold
    ├── body: CustomScrollView
    │   ├── SliverAppBar (expandedHeight: 280)
    │   │   └── FlexibleSpaceBar
    │   │       ├── Container (brown gradient background)
    │   │       ├── Hero(tag: 'product_${item.id}')
    │   │       │   └── Image.asset (product image)
    │   │       └── Badge (Best Seller / Top Rated / etc.)
    │   │
    │   └── SliverToBoxAdapter
    │       ├── Product name + price
    │       ├── Star rating row
    │       ├── _AddToCartBar (inline stepper + cart status)
    │       ├── _TabBar (Overview / Details / Reviews)
    │       └── Tab content (switches on _selectedTab)
    │           ├── _OverviewTab → highlights with ✅ checkmarks
    │           ├── _DetailsTab → specs table (key/value pairs)
    │           └── _ReviewsTab → review cards with verified badges
    │
    └── bottomNavigationBar: _BottomAddToCart
        ├── Price display
        └── ElevatedButton.icon (Add to Cart / Max qty reached)
```

---

### Widget Composition — CheckoutScreen

```
CheckoutScreen (StatefulWidget)
├── _currentStep: int (0/1/2)
├── _paymentCard: PaymentCard (prefilled with dummy)
├── _isProcessing: bool
│
└── Scaffold
    ├── AppBar (step subtitle + JAJI avatar)
    ├── _StepIndicator (3 dots: Review → Payment → Done)
    │   ├── _StepDot × 3 (numbered / check / greyed)
    │   └── _StepLine × 2 (active = brown, inactive = grey)
    │
    └── body (switches on _currentStep)
        ├── Step 0: _buildReviewStep()
        │   ├── _UserGreetingCard (JAJI avatar + verified badge)
        │   ├── Item cards (image + name + qty + subtotal)
        │   ├── Order totals card
        │   └── _PrimaryButton ("Continue to Payment")
        │
        ├── Step 1: _buildPaymentStep()
        │   ├── _StripeHeader (Stripe icon + store name + total)
        │   ├── _VisualCard (animated gradient card preview)
        │   ├── Card form (_StripeField × 4)
        │   │   ├── Card number (auto-formats XXXX XXXX XXXX XXXX)
        │   │   ├── Expiry (auto-formats MM/YY)
        │   │   ├── CVV (obscured + toggle visibility)
        │   │   └── Name on card
        │   ├── Accepted cards (VISA / MC / AMEX badges)
        │   └── _isProcessing
        │       ├── true  → _ProcessingButton (spinner)
        │       └── false → _PrimaryButton ("Pay $XX.XX")
        │
        └── Step 2: _buildConfirmationStep()
            ├── JAJI avatar + JAJI badge + ✅ success icon
            ├── "Payment Successful!" + order# + date
            ├── Thank you message card
            ├── Purchase summary (items + total)
            ├── Payment card used (type + **** 9010)
            ├── ⭐⭐⭐⭐⭐ rating request
            ├── Support contact (Jahidul Arafat, +1 334.733.3544)
            └── Row: [Home] [Get Invoice (PDF)]
```

---

### PDF Invoice Architecture

```
PdfService.generateAndShowInvoice()
│
├── Inputs
│   ├── BuildContext context
│   ├── CartProvider cart
│   ├── String orderNumber
│   ├── DateTime orderDate
│   └── PaymentCard card
│
├── PDF Structure (pw.Page, A4, margin: 40)
│   ├── Header
│   │   ├── Brown gradient bar
│   │   ├── "Paw & Play Pet Supplies" (bold, white)
│   │   └── "Invoice" label
│   ├── Billed To (left) + Order Details (right)
│   │   ├── displayName, @JAJI, memberSince
│   │   └── date, order #
│   ├── Payment Method row
│   │   ├── Card type badge (brown gradient)
│   │   ├── **** **** **** 9010
│   │   └── "PAID" (green, bold)
│   ├── Items table
│   │   ├── Header: Item | Qty | Unit Price | Total
│   │   └── Row per item + alternating cream background
│   └── Totals section
│       ├── Subtotal
│       ├── Tip (X%)
│       ├── Member Discount (if applicable)
│       └── Total (bold, large)
│
└── Output
    └── Printing.layoutPdf() → native device PDF viewer
        (share, print, save — handled by OS)
```

---

### Test Architecture

```
test/widget_test.dart
│
├── buildTestApp()              — wraps PawAndPlayApp in ChangeNotifierProvider
├── scrollAndTap()              — scrolls until visible, ensures visible, taps
│
├── Navigation Helpers
│   ├── goToCategories()        — pump + splash tap
│   ├── goToDogsProducts()      — goToCategories + tap "Dogs"
│   ├── goToAbout()             — goToCategories + tap info icon
│   ├── goToCart()              — add item + tap View Cart
│   ├── goToCheckout()          — goToCart + tap Proceed to Checkout
│   ├── goToPaymentStep()       — goToCheckout + tap Continue to Payment
│   └── goToProductDetail()     — goToDogsProducts + tap "Premium Dog Food"
│
└── 14 Test Groups (68 tests total)
    ├── Group 1:  App Launch & Splash (6)
    ├── Group 2:  Category Screen (8)
    ├── Group 3:  Product Screen (6)
    ├── Group 4:  Max Quantity Restriction (2)
    ├── Group 5:  Cart Badge (1)
    ├── Group 6:  About Screen (4)
    ├── Group 7:  New UI Element — Slider (3)
    ├── Group 8:  Conditional UI (1)
    ├── Group 9:  Payment Card Model (4)
    ├── Group 10: Cart Screen (5)
    ├── Group 11: Checkout Step 1 Review (7)
    ├── Group 12: Checkout Step 2 Payment (6)
    ├── Group 13: User Session & Avatar (6)
    └── Group 14: Product Detail Screen (10)
```

---

*Built with Flutter & ❤️ for pets 🐾 — COMP 6910 Assignment 2 — Summer 2026*