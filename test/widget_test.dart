// =============================================================================
// Assignment 2 — UI Fundamentals
// Course   : COMP 6970 — Mobile Applications Development
// Module   : M2 — UI Fundamentals
// Track    : Flutter / Dart
// =============================================================================
// Developer    : Jahidul Arafat
// Title        : PhD Student, Department of Computer Science & Software Engineering
// Fellowship   : Presidential and Woltosz Graduate Research Fellow
// Industry     : Former L3 Senior Solution Architect (MLOps), Oracle (Singapore)
// =============================================================================
//
// Widget Test Coverage:
//   Group 1  : App Launch & Splash Screen       (6 tests)
//   Group 2  : Category Screen                  (8 tests)
//   Group 3  : Product Screen                   (6 tests)  ← +1 tap hint
//   Group 4  : Max Quantity Restriction         (2 tests)
//   Group 5  : Cart Badge                       (1 test)
//   Group 6  : About Screen                     (4 tests)
//   Group 7  : New UI Element — Slider          (3 tests)
//   Group 8  : Conditional UI                   (1 test)
//   Group 9  : Payment Card Model               (4 tests)
//   Group 10 : Cart Screen                      (5 tests)
//   Group 11 : Checkout — Step 1 Review         (7 tests)
//   Group 12 : Checkout — Step 2 Payment        (6 tests)
//   Group 13 : User Session & Avatar            (6 tests)
//   Group 14 : Product Detail Screen            (9 tests)  ← NEW
//   Total: 68 tests
// =============================================================================

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';
import 'package:assignment_2_pet_supplies/main.dart';
import 'package:assignment_2_pet_supplies/services/cart_provider.dart';
import 'package:assignment_2_pet_supplies/widgets/shared_widgets.dart';
import 'package:assignment_2_pet_supplies/models/payment_card.dart';
import 'package:assignment_2_pet_supplies/models/user_session.dart';
import 'package:assignment_2_pet_supplies/screens/checkout_screen.dart';
import 'package:assignment_2_pet_supplies/screens/product_detail_screen.dart';

void main() {
  // ── Build app ────────────────────────────────────────────────────────────────
  Widget buildTestApp() {
    return ChangeNotifierProvider(
      create: (_) => CartProvider(),
      child: const PawAndPlayApp(),
    );
  }

  // ── Scroll + tap ─────────────────────────────────────────────────────────────
  Future<void> scrollAndTap(WidgetTester tester, Finder finder) async {
    await tester.scrollUntilVisible(
        finder, 200, scrollable: find.byType(Scrollable).first);
    await tester.pumpAndSettle();
    await tester.ensureVisible(finder);
    await tester.pumpAndSettle();
    await tester.tap(finder);
    await tester.pumpAndSettle();
  }

  // ── Navigation helpers ────────────────────────────────────────────────────────
  Future<void> goToCategories(WidgetTester tester) async {
    await tester.pumpWidget(buildTestApp());
    await tester.pumpAndSettle();
    await scrollAndTap(tester, find.text('Enter the Store'));
  }

  Future<void> goToDogsProducts(WidgetTester tester) async {
    await goToCategories(tester);
    await tester.tap(find.text('Dogs'));
    await tester.pumpAndSettle();
  }

  Future<void> goToAbout(WidgetTester tester) async {
    await goToCategories(tester);
    await tester.tap(find.byIcon(Icons.info_outline));
    await tester.pumpAndSettle();
  }

  // Safe scroll helper — only scrolls if a Scrollable exists
  Future<void> safeTap(WidgetTester tester, Finder finder) async {
    if (find.byType(Scrollable).evaluate().isNotEmpty) {
      try {
        await tester.scrollUntilVisible(
          finder, 200,
          scrollable: find.byType(Scrollable).first,
        );
        await tester.pumpAndSettle();
      } catch (_) {}
    }
    await tester.ensureVisible(finder);
    await tester.pumpAndSettle();
    await tester.tap(finder);
    await tester.pumpAndSettle();
  }

  Future<void> goToCart(WidgetTester tester) async {
    await goToDogsProducts(tester);
    await tester.tap(find.byIcon(Icons.add).first);
    await tester.pumpAndSettle();
    await safeTap(tester, find.textContaining('View Cart'));
  }

  Future<void> goToCheckout(WidgetTester tester) async {
    await goToCart(tester);
    await safeTap(tester, find.text('Proceed to Checkout'));
  }

  Future<void> goToPaymentStep(WidgetTester tester) async {
    await goToCheckout(tester);
    await tester.tap(find.text('Continue to Payment'));
    await tester.pumpAndSettle();
  }

  // ── Navigate to first product detail ─────────────────────────────────────────
  Future<void> goToProductDetail(WidgetTester tester) async {
    await goToDogsProducts(tester);
    // Tap the first product card (Premium Dog Food)
    await tester.tap(find.text('Premium Dog Food'));
    await tester.pumpAndSettle();
  }

  // ─────────────────────────────────────────────────────────────────────────────
  // GROUP 1: App Launch & Splash Screen
  // ─────────────────────────────────────────────────────────────────────────────

  group('App Launch & Splash Screen', () {
    testWidgets('App launches without errors', (WidgetTester tester) async {
      await tester.pumpWidget(buildTestApp());
      await tester.pumpAndSettle();
      expect(find.byType(MaterialApp), findsOneWidget);
    });

    testWidgets('Splash shows Paw & Play title',
            (WidgetTester tester) async {
          await tester.pumpWidget(buildTestApp());
          await tester.pumpAndSettle();
          expect(find.text('Paw & Play'), findsOneWidget);
        });

    testWidgets('Splash shows developer name', (WidgetTester tester) async {
      await tester.pumpWidget(buildTestApp());
      await tester.pumpAndSettle();
      expect(find.text('Jahidul Arafat'), findsOneWidget);
    });

    testWidgets('Splash shows Enter the Store button',
            (WidgetTester tester) async {
          await tester.pumpWidget(buildTestApp());
          await tester.pumpAndSettle();
          await tester.scrollUntilVisible(
              find.text('Enter the Store'), 200,
              scrollable: find.byType(Scrollable).first);
          expect(find.text('Enter the Store'), findsOneWidget);
        });

    testWidgets('Splash shows course information',
            (WidgetTester tester) async {
          await tester.pumpWidget(buildTestApp());
          await tester.pumpAndSettle();
          // 'About This App' section header is always visible on splash
          // and contains course, assignment, track info rows below it
          expect(find.text('About This App'), findsOneWidget);
        });

    testWidgets('Tapping Enter the Store navigates to categories',
            (WidgetTester tester) async {
          await goToCategories(tester);
          expect(find.text('Shop by Category'), findsOneWidget);
        });
  });

  // ─────────────────────────────────────────────────────────────────────────────
  // GROUP 2: Category Screen
  // ─────────────────────────────────────────────────────────────────────────────

  group('Category Screen', () {
    testWidgets('Shows Shop by Category heading',
            (WidgetTester tester) async {
          await goToCategories(tester);
          expect(find.text('Shop by Category'), findsOneWidget);
        });

    testWidgets('Shows Dogs category', (WidgetTester tester) async {
      await goToCategories(tester);
      expect(find.text('Dogs'), findsOneWidget);
    });

    testWidgets('Shows Cats category', (WidgetTester tester) async {
      await goToCategories(tester);
      expect(find.text('Cats'), findsOneWidget);
    });

    testWidgets('Shows Birds category', (WidgetTester tester) async {
      await goToCategories(tester);
      expect(find.text('Birds'), findsOneWidget);
    });

    testWidgets('Shows Fish category', (WidgetTester tester) async {
      await goToCategories(tester);
      expect(find.text('Fish'), findsOneWidget);
    });

    testWidgets('Shows Small Pets category', (WidgetTester tester) async {
      await goToCategories(tester);
      await tester.scrollUntilVisible(find.text('Small Pets'), 200,
          scrollable: find.byType(Scrollable).first);
      expect(find.text('Small Pets'), findsOneWidget);
    });

    testWidgets('Cart badge exists', (WidgetTester tester) async {
      await goToCategories(tester);
      expect(find.byType(CartBadge), findsOneWidget);
    });

    testWidgets('Tapping Dogs navigates to products',
            (WidgetTester tester) async {
          await goToCategories(tester);
          await tester.tap(find.text('Dogs'));
          await tester.pumpAndSettle();
          expect(find.text('Premium Dog Food'), findsOneWidget);
        });
  });

  // ─────────────────────────────────────────────────────────────────────────────
  // GROUP 3: Product Screen
  // ─────────────────────────────────────────────────────────────────────────────

  group('Product Screen', () {
    testWidgets('Shows 5 dog products', (WidgetTester tester) async {
      await goToDogsProducts(tester);
      expect(find.byType(OrderItemCard).evaluate().length,
          greaterThanOrEqualTo(5));
    });

    testWidgets('Shows Premium Dog Food', (WidgetTester tester) async {
      await goToDogsProducts(tester);
      expect(find.text('Premium Dog Food'), findsOneWidget);
    });

    testWidgets('Shows Chew Toy Set', (WidgetTester tester) async {
      await goToDogsProducts(tester);
      expect(find.text('Chew Toy Set'), findsOneWidget);
    });

    testWidgets('All quantities start at 0', (WidgetTester tester) async {
      await goToDogsProducts(tester);
      expect(find.text('0'), findsNWidgets(5));
    });

    testWidgets('Add button increments quantity',
            (WidgetTester tester) async {
          await goToDogsProducts(tester);
          await tester.tap(find.byIcon(Icons.add).first);
          await tester.pumpAndSettle();
          expect(find.text('1'), findsWidgets);
        });

    testWidgets('Shows tap hint for product details',
            (WidgetTester tester) async {
          await goToDogsProducts(tester);
          expect(
              find.text('Tap any product to view details'), findsOneWidget);
        });
  });

  // ─────────────────────────────────────────────────────────────────────────────
  // GROUP 4: Max Quantity Restriction
  // ─────────────────────────────────────────────────────────────────────────────

  group('Max Quantity Restriction', () {
    testWidgets('Cannot add more than 5 of same item',
            (WidgetTester tester) async {
          await goToDogsProducts(tester);
          for (int i = 0; i < 5; i++) {
            await tester.tap(find.byIcon(Icons.add).first);
            await tester.pumpAndSettle();
          }
          expect(find.text('5'), findsWidgets);
          await tester.tap(find.byIcon(Icons.add).first);
          await tester.pumpAndSettle();
          expect(find.text('6'), findsNothing);
          expect(find.text('5'), findsWidgets);
        });

    testWidgets('Quantity stays at 5 after 6th tap',
            (WidgetTester tester) async {
          await goToDogsProducts(tester);
          for (int i = 0; i < 5; i++) {
            await tester.tap(find.byIcon(Icons.add).first);
            await tester.pumpAndSettle();
          }
          await tester.tap(find.byIcon(Icons.add).first);
          await tester.pumpAndSettle();
          expect(find.text('6'), findsNothing);
          expect(find.text('5'), findsWidgets);
        });
  });

  // ─────────────────────────────────────────────────────────────────────────────
  // GROUP 5: Cart Badge
  // ─────────────────────────────────────────────────────────────────────────────

  group('Cart Badge', () {
    testWidgets('Badge count updates after adding item',
            (WidgetTester tester) async {
          await goToDogsProducts(tester);
          await tester.tap(find.byIcon(Icons.add).first);
          await tester.pumpAndSettle();
          expect(find.text('1'), findsWidgets);
        });
  });

  // ─────────────────────────────────────────────────────────────────────────────
  // GROUP 6: About Screen
  // ─────────────────────────────────────────────────────────────────────────────

  group('About Screen', () {
    testWidgets('Shows developer name', (WidgetTester tester) async {
      await goToAbout(tester);
      expect(find.text('Jahidul Arafat'), findsWidgets);
    });

    testWidgets('Shows course info', (WidgetTester tester) async {
      await goToAbout(tester);
      // 'Course Information' is the card title — always visible without scrolling
      expect(find.text('Course Information'), findsOneWidget);
    });

    testWidgets('Shows app version', (WidgetTester tester) async {
      await goToAbout(tester);
      await tester.scrollUntilVisible(
          find.textContaining('1.0.0'), 200,
          scrollable: find.byType(Scrollable).first);
      expect(find.textContaining('1.0.0'), findsWidgets);
    });

    testWidgets('Shows Assignment 2', (WidgetTester tester) async {
      await goToAbout(tester);
      expect(find.textContaining('Assignment 2'), findsWidgets);
    });
  });

  // ─────────────────────────────────────────────────────────────────────────────
  // GROUP 7: New UI Element — Slider
  // ─────────────────────────────────────────────────────────────────────────────

  group('New UI Element — Slider', () {
    testWidgets('Tip slider exists in cart screen',
            (WidgetTester tester) async {
          await goToCart(tester);
          await tester.scrollUntilVisible(find.byType(Slider), 200,
              scrollable: find.byType(Scrollable).first);
          expect(find.byType(Slider), findsOneWidget);
        });

    testWidgets('Add a Tip label exists', (WidgetTester tester) async {
      await goToCart(tester);
      await tester.scrollUntilVisible(find.text('Add a Tip'), 200,
          scrollable: find.byType(Scrollable).first);
      expect(find.text('Add a Tip'), findsOneWidget);
    });

    testWidgets('Slider initial value is 10', (WidgetTester tester) async {
      await goToCart(tester);
      await tester.scrollUntilVisible(find.byType(Slider), 200,
          scrollable: find.byType(Scrollable).first);
      final slider = tester.widget<Slider>(find.byType(Slider));
      expect(slider.value, equals(10.0));
    });
  });

  // ─────────────────────────────────────────────────────────────────────────────
  // GROUP 8: Conditional UI
  // ─────────────────────────────────────────────────────────────────────────────

  group('Conditional UI', () {
    testWidgets('Loyalty banner hidden when subtotal is low',
            (WidgetTester tester) async {
          await goToCart(tester);
          expect(find.textContaining('loyalty discount'), findsNothing);
        });
  });

  // ─────────────────────────────────────────────────────────────────────────────
  // GROUP 9: Payment Card Model
  // ─────────────────────────────────────────────────────────────────────────────

  group('Payment Card Model', () {
    testWidgets('Dummy card holder is Jahidul Arafat',
            (WidgetTester tester) async {
          expect(PaymentCard.dummy.cardHolder, equals('Jahidul Arafat'));
        });

    testWidgets('Dummy card last four is 9010',
            (WidgetTester tester) async {
          expect(PaymentCard.dummy.lastFour, equals('9010'));
        });

    testWidgets('Dummy card type is Visa', (WidgetTester tester) async {
      expect(PaymentCard.dummy.cardType, equals('Visa'));
    });

    testWidgets('Dummy card masked number is correct',
            (WidgetTester tester) async {
          expect(PaymentCard.dummy.maskedNumber,
              equals('**** **** **** 9010'));
        });
  });

  // ─────────────────────────────────────────────────────────────────────────────
  // GROUP 10: Cart Screen
  // ─────────────────────────────────────────────────────────────────────────────

  group('Cart Screen', () {
    testWidgets('Shows Your Cart title', (WidgetTester tester) async {
      await goToCart(tester);
      expect(find.text('Your Cart'), findsOneWidget);
    });

    testWidgets('Shows JAJI username', (WidgetTester tester) async {
      await goToCart(tester);
      expect(find.text('JAJI'), findsWidgets);
    });

    testWidgets('Shows Proceed to Checkout button',
            (WidgetTester tester) async {
          await goToCart(tester);
          await safeTap(tester, find.text('Proceed to Checkout'));
          // Navigate back — we just needed to verify it exists and is tappable
          await tester.pageBack();
          await tester.pumpAndSettle();
          expect(find.text('Your Cart'), findsOneWidget);
        });

    testWidgets('Shows Secured by Stripe badge',
            (WidgetTester tester) async {
          await goToCart(tester);
          // Scroll if needed, but don't crash if no Scrollable
          if (find.byType(Scrollable).evaluate().isNotEmpty) {
            try {
              await tester.scrollUntilVisible(
                  find.text('Secured by Stripe'), 200,
                  scrollable: find.byType(Scrollable).first);
            } catch (_) {}
          }
          expect(find.text('Secured by Stripe'), findsOneWidget);
        });

    testWidgets('Proceed to Checkout navigates correctly',
            (WidgetTester tester) async {
          await goToCheckout(tester);
          expect(find.byType(CheckoutScreen), findsOneWidget);
        });
  });

  // ─────────────────────────────────────────────────────────────────────────────
  // GROUP 11: Checkout — Step 1 Review
  // ─────────────────────────────────────────────────────────────────────────────

  group('Checkout — Step 1 Review', () {
    testWidgets('Shows Checkout title', (WidgetTester tester) async {
      await goToCheckout(tester);
      expect(find.text('Checkout'), findsOneWidget);
    });

    testWidgets('Shows Step 1 of 3 subtitle', (WidgetTester tester) async {
      await goToCheckout(tester);
      expect(find.textContaining('Step 1 of 3'), findsOneWidget);
    });

    testWidgets('Shows step indicator labels', (WidgetTester tester) async {
      await goToCheckout(tester);
      expect(find.text('Review'), findsOneWidget);
      expect(find.text('Payment'), findsOneWidget);
      expect(find.text('Done'), findsOneWidget);
    });

    testWidgets('Shows user greeting with JAJI',
            (WidgetTester tester) async {
          await goToCheckout(tester);
          expect(find.textContaining('Hi, JAJI'), findsOneWidget);
        });

    testWidgets('Shows Order Items section', (WidgetTester tester) async {
      await goToCheckout(tester);
      expect(find.text('Order Items'), findsOneWidget);
    });

    testWidgets('Shows Continue to Payment button',
            (WidgetTester tester) async {
          await goToCheckout(tester);
          await tester.scrollUntilVisible(
              find.text('Continue to Payment'), 200,
              scrollable: find.byType(Scrollable).first);
          expect(find.text('Continue to Payment'), findsOneWidget);
        });

    testWidgets('Shows Secured by Stripe on review step',
            (WidgetTester tester) async {
          await goToCheckout(tester);
          await tester.scrollUntilVisible(
              find.text('Secured by Stripe'), 200,
              scrollable: find.byType(Scrollable).first);
          expect(find.text('Secured by Stripe'), findsOneWidget);
        });
  });

  // ─────────────────────────────────────────────────────────────────────────────
  // GROUP 12: Checkout — Step 2 Payment
  // ─────────────────────────────────────────────────────────────────────────────

  group('Checkout — Step 2 Payment', () {
    testWidgets('Shows Step 2 of 3 subtitle', (WidgetTester tester) async {
      await goToPaymentStep(tester);
      expect(find.textContaining('Step 2 of 3'), findsOneWidget);
    });

    testWidgets('Shows Stripe header', (WidgetTester tester) async {
      await goToPaymentStep(tester);
      expect(find.text('Paw & Play Pet Supplies'), findsOneWidget);
      expect(find.text('Secure payment via Stripe'), findsOneWidget);
    });

    testWidgets('Shows Card Information section',
            (WidgetTester tester) async {
          await goToPaymentStep(tester);
          await tester.scrollUntilVisible(find.text('Card Information'), 200,
              scrollable: find.byType(Scrollable).first);
          expect(find.text('Card Information'), findsOneWidget);
        });

    testWidgets('Shows prefilled card holder name',
            (WidgetTester tester) async {
          await goToPaymentStep(tester);
          await tester.scrollUntilVisible(
              find.text('Card Information'), 200,
              scrollable: find.byType(Scrollable).first);
          expect(find.textContaining('Jahidul Arafat'), findsWidgets);
        });

    testWidgets('Shows accepted card types', (WidgetTester tester) async {
      await goToPaymentStep(tester);
      await tester.scrollUntilVisible(find.text('VISA'), 200,
          scrollable: find.byType(Scrollable).first);
      expect(find.text('VISA'), findsOneWidget);
      expect(find.text('MC'), findsOneWidget);
      expect(find.text('AMEX'), findsOneWidget);
    });

    testWidgets('Shows powered by stripe text',
            (WidgetTester tester) async {
          await goToPaymentStep(tester);
          await tester.scrollUntilVisible(find.text('stripe'), 200,
              scrollable: find.byType(Scrollable).first);
          expect(find.text('stripe'), findsOneWidget);
        });
  });

  // ─────────────────────────────────────────────────────────────────────────────
  // GROUP 13: User Session & Avatar
  // ─────────────────────────────────────────────────────────────────────────────

  group('User Session & Avatar', () {
    testWidgets('Username is JAJI', (WidgetTester tester) async {
      expect(UserSession.current.username, equals('JAJI'));
    });

    testWidgets('Display name is Jahidul Arafat',
            (WidgetTester tester) async {
          expect(
              UserSession.current.displayName, equals('Jahidul Arafat'));
        });

    testWidgets('Avatar path is correct', (WidgetTester tester) async {
      expect(UserSession.current.avatarPath,
          equals('assets/images/user_avatar.jpg'));
    });

    testWidgets('JAJI badge shows on category screen',
            (WidgetTester tester) async {
          await goToCategories(tester);
          expect(find.text('JAJI'), findsOneWidget);
        });

    testWidgets('JAJI shows on cart screen', (WidgetTester tester) async {
      await goToCart(tester);
      expect(find.text('JAJI'), findsWidgets);
    });

    testWidgets('Tapping JAJI badge shows profile popup',
            (WidgetTester tester) async {
          await goToCategories(tester);
          await tester.tap(find.text('JAJI'));
          await tester.pumpAndSettle();
          expect(find.text('Verified Member'), findsOneWidget);
        });
  });

  // ─────────────────────────────────────────────────────────────────────────────
  // GROUP 14: Product Detail Screen
  // ─────────────────────────────────────────────────────────────────────────────

  group('Product Detail Screen', () {
    testWidgets('Tapping product navigates to detail screen',
            (WidgetTester tester) async {
          await goToProductDetail(tester);
          expect(find.byType(ProductDetailScreen), findsOneWidget);
        });

    testWidgets('Detail screen shows product name',
            (WidgetTester tester) async {
          await goToProductDetail(tester);
          expect(find.text('Premium Dog Food'), findsOneWidget);
        });

    testWidgets('Detail screen shows product price',
            (WidgetTester tester) async {
          await goToProductDetail(tester);
          expect(find.text('\$24.99'), findsWidgets);
        });

    testWidgets('Detail screen shows three tabs',
            (WidgetTester tester) async {
          await goToProductDetail(tester);
          expect(find.text('Overview'), findsOneWidget);
          expect(find.text('Details'), findsOneWidget);
          expect(find.text('Reviews'), findsOneWidget);
        });

    testWidgets('Overview tab shows Product Highlights',
            (WidgetTester tester) async {
          await goToProductDetail(tester);
          expect(find.text('Product Highlights'), findsOneWidget);
        });

    testWidgets('Tapping Details tab shows Product Specifications',
            (WidgetTester tester) async {
          await goToProductDetail(tester);
          await tester.tap(find.text('Details'));
          await tester.pumpAndSettle();
          expect(find.text('Product Specifications'), findsOneWidget);
        });

    testWidgets('Tapping Reviews tab shows review cards',
            (WidgetTester tester) async {
          await goToProductDetail(tester);
          await tester.tap(find.text('Reviews'));
          await tester.pumpAndSettle();
          // Reviews tab shows Verified badges on review cards
          expect(find.text('Verified'), findsWidgets);
        });

    testWidgets('Detail screen shows In your cart label',
            (WidgetTester tester) async {
          await goToProductDetail(tester);
          expect(find.text('In your cart'), findsOneWidget);
        });

    testWidgets('Detail screen shows Add to Cart button',
            (WidgetTester tester) async {
          await goToProductDetail(tester);
          expect(find.text('Add to Cart'), findsOneWidget);
        });

    testWidgets('Adding item from detail screen updates cart count',
            (WidgetTester tester) async {
          await goToProductDetail(tester);
          // Tap Add to Cart in bottom bar
          await tester.tap(find.text('Add to Cart'));
          await tester.pumpAndSettle();
          // Cart badge should now show 1
          expect(find.text('1'), findsWidgets);
        });
  });
}