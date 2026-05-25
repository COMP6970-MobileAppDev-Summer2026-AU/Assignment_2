// =============================================================================
// services/pdf_service.dart
// Generates and previews a PDF invoice after order placement
// =============================================================================

import 'package:flutter/material.dart';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:printing/printing.dart';
import '../models/payment_card.dart';
import '../models/user_session.dart';
import '../services/cart_provider.dart';

class PdfService {
  static Future<void> generateAndShowInvoice({
    required BuildContext context,
    required CartProvider cart,
    required String orderNumber,
    required DateTime orderDate,
    required PaymentCard card,
  }) async {
    final pdf = pw.Document();

    final items = cart.cartItems;
    final subtotal = cart.subtotal;
    final tipAmount = cart.tipAmount;
    final discount = cart.discount;
    final total = cart.total;
    final tipPercent = cart.tipPercent;
    final memberDiscount = cart.memberDiscount;

    pdf.addPage(
      pw.Page(
        pageFormat: PdfPageFormat.a4,
        margin: const pw.EdgeInsets.all(40),
        build: (pw.Context context) {
          return pw.Column(
            crossAxisAlignment: pw.CrossAxisAlignment.start,
            children: [
              // ── Header ────────────────────────────────────────────────────
              pw.Container(
                padding: const pw.EdgeInsets.all(20),
                decoration: pw.BoxDecoration(
                  color: PdfColor.fromHex('#6B3F1A'),
                  borderRadius: pw.BorderRadius.circular(12),
                ),
                child: pw.Row(
                  mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
                  children: [
                    pw.Column(
                      crossAxisAlignment: pw.CrossAxisAlignment.start,
                      children: [
                        pw.Text(
                          'Paw & Play',
                          style: pw.TextStyle(
                            fontSize: 28,
                            fontWeight: pw.FontWeight.bold,
                            color: PdfColors.white,
                          ),
                        ),
                        pw.Text(
                          'Pet Supplies Store',
                          style: const pw.TextStyle(
                            fontSize: 14,
                            color: PdfColors.white,
                          ),
                        ),
                      ],
                    ),
                    pw.Column(
                      crossAxisAlignment: pw.CrossAxisAlignment.end,
                      children: [
                        pw.Text(
                          'INVOICE',
                          style: pw.TextStyle(
                            fontSize: 22,
                            fontWeight: pw.FontWeight.bold,
                            color: PdfColors.white,
                          ),
                        ),
                        pw.Text(
                          '#$orderNumber',
                          style: const pw.TextStyle(
                            fontSize: 13,
                            color: PdfColors.white,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),

              pw.SizedBox(height: 24),

              // ── Developer Info ────────────────────────────────────────────
              pw.Container(
                padding: const pw.EdgeInsets.all(14),
                decoration: pw.BoxDecoration(
                  color: PdfColor.fromHex('#FFF8F3'),
                  borderRadius: pw.BorderRadius.circular(8),
                  border: pw.Border.all(
                      color: PdfColor.fromHex('#E07B39')),
                ),
                child: pw.Column(
                  crossAxisAlignment: pw.CrossAxisAlignment.start,
                  children: [
                    pw.Text(
                      'Developed by Jahidul Arafat',
                      style: pw.TextStyle(
                        fontWeight: pw.FontWeight.bold,
                        fontSize: 11,
                        color: PdfColor.fromHex('#6B3F1A'),
                      ),
                    ),
                    pw.Text(
                      'PhD Student, Dept. of Computer Science & Software Engineering',
                      style: const pw.TextStyle(
                          fontSize: 10, color: PdfColors.grey),
                    ),
                    pw.Text(
                      'Presidential and Woltosz Graduate Research Fellow',
                      style: const pw.TextStyle(
                          fontSize: 10, color: PdfColors.grey),
                    ),
                    pw.Text(
                      'Assignment 2 — COMP 6970: Mobile Applications Development',
                      style: pw.TextStyle(
                        fontSize: 10,
                        color: PdfColor.fromHex('#6B3F1A'),
                        fontStyle: pw.FontStyle.italic,
                      ),
                    ),
                  ],
                ),
              ),

              pw.SizedBox(height: 20),

              // ── Billed To ─────────────────────────────────────────────────
              pw.Row(
                mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
                children: [
                  pw.Column(
                    crossAxisAlignment: pw.CrossAxisAlignment.start,
                    children: [
                      pw.Text('Billed To',
                          style: pw.TextStyle(
                            fontWeight: pw.FontWeight.bold,
                            fontSize: 11,
                            color: PdfColor.fromHex('#6B3F1A'),
                          )),
                      pw.Text(UserSession.current.displayName,
                          style: pw.TextStyle(
                              fontWeight: pw.FontWeight.bold,
                              fontSize: 13)),
                      pw.Text(
                          'Username: @${UserSession.current.username}',
                          style: const pw.TextStyle(
                              fontSize: 11,
                              color: PdfColors.grey600)),
                      pw.Text(
                          'Member Since: ${UserSession.current.memberSince}',
                          style: const pw.TextStyle(
                              fontSize: 11,
                              color: PdfColors.grey600)),
                    ],
                  ),
                  pw.Column(
                    crossAxisAlignment: pw.CrossAxisAlignment.end,
                    children: [
                      pw.Text('Order Details',
                          style: pw.TextStyle(
                            fontWeight: pw.FontWeight.bold,
                            fontSize: 11,
                            color: PdfColor.fromHex('#6B3F1A'),
                          )),
                      pw.Text(
                          '${orderDate.day}/${orderDate.month}/${orderDate.year}',
                          style: const pw.TextStyle(fontSize: 11)),
                      pw.Text('Order #$orderNumber',
                          style: pw.TextStyle(
                            fontWeight: pw.FontWeight.bold,
                            fontSize: 11,
                          )),
                    ],
                  ),
                ],
              ),

              pw.SizedBox(height: 16),
              pw.Divider(color: PdfColor.fromHex('#E07B39')),
              pw.SizedBox(height: 8),

              // ── Payment Info ──────────────────────────────────────
              pw.Container(
                padding: const pw.EdgeInsets.all(12),
                decoration: pw.BoxDecoration(
                  color: PdfColor.fromHex('#FFF0E6'),
                  borderRadius: pw.BorderRadius.circular(8),
                ),
                child: pw.Row(
                  mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
                  children: [
                    pw.Column(
                      crossAxisAlignment: pw.CrossAxisAlignment.start,
                      children: [
                        pw.Text('Payment Method',
                            style: pw.TextStyle(
                              fontWeight: pw.FontWeight.bold,
                              fontSize: 11,
                            )),
                        pw.Text(
                          '${card.cardType}  •  **** **** **** ${card.lastFour}',
                          style: const pw.TextStyle(fontSize: 11),
                        ),
                        pw.Text(card.cardHolder,
                            style: const pw.TextStyle(
                                fontSize: 10,
                                color: PdfColors.grey600)),
                      ],
                    ),
                    pw.Text('PAID',
                        style: pw.TextStyle(
                          fontWeight: pw.FontWeight.bold,
                          fontSize: 14,
                          color: PdfColors.green700,
                        )),
                  ],
                ),
              ),

              pw.SizedBox(height: 16),
              pw.Divider(color: PdfColor.fromHex('#E07B39')),
              pw.SizedBox(height: 8),

              // ── Column Headers ────────────────────────────────────────────
              pw.Row(
                children: [
                  pw.Expanded(
                    flex: 4,
                    child: pw.Text(
                      'Item',
                      style: pw.TextStyle(
                        fontWeight: pw.FontWeight.bold,
                        fontSize: 11,
                      ),
                    ),
                  ),
                  pw.Expanded(
                    child: pw.Text(
                      'Qty',
                      textAlign: pw.TextAlign.center,
                      style: pw.TextStyle(
                        fontWeight: pw.FontWeight.bold,
                        fontSize: 11,
                      ),
                    ),
                  ),
                  pw.Expanded(
                    child: pw.Text(
                      'Price',
                      textAlign: pw.TextAlign.right,
                      style: pw.TextStyle(
                        fontWeight: pw.FontWeight.bold,
                        fontSize: 11,
                      ),
                    ),
                  ),
                  pw.Expanded(
                    child: pw.Text(
                      'Total',
                      textAlign: pw.TextAlign.right,
                      style: pw.TextStyle(
                        fontWeight: pw.FontWeight.bold,
                        fontSize: 11,
                      ),
                    ),
                  ),
                ],
              ),

              pw.SizedBox(height: 6),
              pw.Divider(color: PdfColors.grey300),

              // ── Line Items ────────────────────────────────────────────────
              ...items.map((item) => pw.Padding(
                padding:
                const pw.EdgeInsets.symmetric(vertical: 5),
                child: pw.Row(
                  children: [
                    pw.Expanded(
                      flex: 4,
                      child: pw.Column(
                        crossAxisAlignment:
                        pw.CrossAxisAlignment.start,
                        children: [
                          pw.Text(item.name,
                              style:
                              const pw.TextStyle(fontSize: 11)),
                          pw.Text(item.description,
                              style: const pw.TextStyle(
                                  fontSize: 9,
                                  color: PdfColors.grey600)),
                        ],
                      ),
                    ),
                    pw.Expanded(
                      child: pw.Text(
                        '${item.quantity}',
                        textAlign: pw.TextAlign.center,
                        style: const pw.TextStyle(fontSize: 11),
                      ),
                    ),
                    pw.Expanded(
                      child: pw.Text(
                        '\$${item.price.toStringAsFixed(2)}',
                        textAlign: pw.TextAlign.right,
                        style: const pw.TextStyle(fontSize: 11),
                      ),
                    ),
                    pw.Expanded(
                      child: pw.Text(
                        '\$${item.subtotal.toStringAsFixed(2)}',
                        textAlign: pw.TextAlign.right,
                        style: const pw.TextStyle(fontSize: 11),
                      ),
                    ),
                  ],
                ),
              )),

              pw.Divider(color: PdfColors.grey300),
              pw.SizedBox(height: 8),

              // ── Totals ────────────────────────────────────────────────────
              pw.Row(
                mainAxisAlignment: pw.MainAxisAlignment.end,
                children: [
                  pw.Column(
                    crossAxisAlignment: pw.CrossAxisAlignment.end,
                    children: [
                      _totalRow('Subtotal',
                          '\$${subtotal.toStringAsFixed(2)}'),
                      _totalRow(
                          'Tip (${tipPercent.toInt()}%)',
                          '\$${tipAmount.toStringAsFixed(2)}'),
                      if (memberDiscount)
                        _totalRow(
                          'Member Discount (10%)',
                          '-\$${discount.toStringAsFixed(2)}',
                          color: PdfColors.green700,
                        ),
                      pw.SizedBox(height: 6),
                      pw.Divider(
                          color: PdfColor.fromHex('#6B3F1A')),
                      pw.SizedBox(height: 4),
                      pw.Row(
                        children: [
                          pw.Text(
                            'TOTAL',
                            style: pw.TextStyle(
                              fontWeight: pw.FontWeight.bold,
                              fontSize: 14,
                            ),
                          ),
                          pw.SizedBox(width: 40),
                          pw.Text(
                            '\$${total.toStringAsFixed(2)}',
                            style: pw.TextStyle(
                              fontWeight: pw.FontWeight.bold,
                              fontSize: 14,
                              color: PdfColor.fromHex('#E07B39'),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ],
              ),

              pw.SizedBox(height: 30),

              // ── Footer ────────────────────────────────────────────────────
              pw.Center(
                child: pw.Text(
                  'Thank you for shopping at Paw & Play! Your pets thank you too.',
                  style: const pw.TextStyle(
                    fontSize: 11,
                    color: PdfColors.grey600,
                  ),
                ),
              ),
              pw.SizedBox(height: 6),
              pw.Center(
                child: pw.Text(
                  'App Version 1.0.0 — COMP 6970 Assignment 2',
                  style: const pw.TextStyle(
                    fontSize: 9,
                    color: PdfColors.grey400,
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );

    // Show PDF preview with download/share options
    await Printing.layoutPdf(
      onLayout: (PdfPageFormat format) async => pdf.save(),
      name: 'PawAndPlay_Invoice_$orderNumber.pdf',
    );
  }

  static pw.Widget _totalRow(String label, String value,
      {PdfColor? color}) {
    return pw.Padding(
      padding: const pw.EdgeInsets.symmetric(vertical: 2),
      child: pw.Row(
        children: [
          pw.Text(
            label,
            style: pw.TextStyle(
              fontSize: 11,
              color: color ?? PdfColors.grey700,
            ),
          ),
          pw.SizedBox(width: 40),
          pw.Text(
            value,
            style: pw.TextStyle(
              fontSize: 11,
              color: color ?? PdfColors.black,
            ),
          ),
        ],
      ),
    );
  }
}