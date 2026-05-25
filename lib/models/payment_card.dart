// =============================================================================
// models/payment_card.dart
// Payment card model with dummy prefilled data
// =============================================================================

class PaymentCard {
  final String cardHolder;
  final String cardNumber;
  final String expiry;
  final String cvv;
  final String cardType;

  const PaymentCard({
    required this.cardHolder,
    required this.cardNumber,
    required this.expiry,
    required this.cvv,
    required this.cardType,
  });

  // Last 4 digits only — shown in summary & invoice
  String get lastFour => cardNumber.replaceAll(' ', '').substring(12);

  // Masked number for display: **** **** **** 1234
  String get maskedNumber {
    final clean = cardNumber.replaceAll(' ', '');
    return '**** **** **** ${clean.substring(12)}';
  }

  // Dummy prefilled card
  static const PaymentCard dummy = PaymentCard(
    cardHolder: 'Jahidul Arafat',
    cardNumber: '4532 1234 5678 9010',
    expiry: '12/28',
    cvv: '123',
    cardType: 'Visa',
  );
}
