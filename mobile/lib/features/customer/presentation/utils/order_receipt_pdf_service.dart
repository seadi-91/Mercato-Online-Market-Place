import 'dart:typed_data';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import '../../../../shared/widgets/cards/product_card.dart';
import '../models/customer_order_record.dart';
import 'order_receipt_export_stub.dart'
    if (dart.library.io) 'order_receipt_export_io.dart'
    as exporter;

/// Result returned when downloading or printing a PDF order receipt.
class ReceiptPdfOutput {
  final Uint8List bytes;
  final String fileName;
  final String savedPath;

  const ReceiptPdfOutput({
    required this.bytes,
    required this.fileName,
    required this.savedPath,
  });
}

/// Pure-Dart PDF invoice/receipt builder and exporter supporting both A4 Invoice
/// and 80mm Thermal Receipt formats without requiring native plugin symlinks.
class OrderReceiptPdfService {
  OrderReceiptPdfService._();

  static String filenameFor(CustomerOrderRecord order, {bool thermal = false}) {
    final sanitized = order.number.replaceAll(RegExp(r'[^A-Za-z0-9_-]'), '_');
    return thermal
        ? 'MercatoX_Thermal_$sanitized.pdf'
        : 'MercatoX_Receipt_$sanitized.pdf';
  }

  static Future<Uint8List> buildReceiptPdf(
    CustomerOrderRecord order, {
    required String customerEmail,
    bool thermal80mm = false,
  }) async {
    final doc = pw.Document(
      title: 'MercatoX Receipt ${order.number}',
      author: 'MercatoX Ethiopia',
    );

    final pageFormat = thermal80mm ? PdfPageFormat.roll80 : PdfPageFormat.a4;
    const brandIndigo = PdfColor.fromInt(0xFF4F46E5);
    const brandCyan = PdfColor.fromInt(0xFF06B6D4);
    const emerald = PdfColor.fromInt(0xFF10B981);
    const slate900 = PdfColor.fromInt(0xFF0F172A);
    const slate600 = PdfColor.fromInt(0xFF475569);
    const slate200 = PdfColor.fromInt(0xFFE2E8F0);
    const slate50 = PdfColor.fromInt(0xFFF8FAFC);

    doc.addPage(
      pw.Page(
        pageFormat: pageFormat,
        margin: pw.EdgeInsets.all(thermal80mm ? 12 : 28),
        build: (context) {
          return pw.Column(
            crossAxisAlignment: pw.CrossAxisAlignment.start,
            children: [
              // Brand Banner
              pw.Container(
                padding: pw.EdgeInsets.all(thermal80mm ? 10 : 16),
                decoration: pw.BoxDecoration(
                  color: slate900,
                  borderRadius: pw.BorderRadius.circular(8),
                ),
                child: pw.Row(
                  mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
                  crossAxisAlignment: pw.CrossAxisAlignment.start,
                  children: [
                    pw.Column(
                      crossAxisAlignment: pw.CrossAxisAlignment.start,
                      children: [
                        pw.Text(
                          'MERCATOX ETHIOPIA',
                          style: pw.TextStyle(
                            color: PdfColors.white,
                            fontSize: thermal80mm ? 11 : 16,
                            fontWeight: pw.FontWeight.bold,
                          ),
                        ),
                        pw.SizedBox(height: 3),
                        pw.Text(
                          'Official Digital Order & Escrow Receipt',
                          style: pw.TextStyle(
                            color: brandCyan,
                            fontSize: thermal80mm ? 7.5 : 10,
                          ),
                        ),
                      ],
                    ),
                    pw.Container(
                      padding: const pw.EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 4,
                      ),
                      decoration: pw.BoxDecoration(
                        color: brandIndigo,
                        borderRadius: pw.BorderRadius.circular(4),
                      ),
                      child: pw.Text(
                        order.status,
                        style: pw.TextStyle(
                          color: PdfColors.white,
                          fontSize: thermal80mm ? 7 : 9,
                          fontWeight: pw.FontWeight.bold,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              pw.SizedBox(height: thermal80mm ? 10 : 16),

              // Receipt Metadata
              pw.Container(
                padding: pw.EdgeInsets.all(thermal80mm ? 8 : 12),
                decoration: pw.BoxDecoration(
                  color: slate50,
                  border: pw.Border.all(color: slate200),
                  borderRadius: pw.BorderRadius.circular(6),
                ),
                child: pw.Column(
                  crossAxisAlignment: pw.CrossAxisAlignment.start,
                  children: [
                    _pdfMetaRow('Receipt No.', 'RCP-${order.number}', thermal80mm),
                    _pdfMetaRow('Order ID', order.number, thermal80mm),
                    _pdfMetaRow('Order Date', order.orderDate, thermal80mm),
                    _pdfMetaRow('Customer', '${order.recipientName} ($customerEmail)', thermal80mm),
                    _pdfMetaRow('Phone', order.recipientPhone, thermal80mm),
                    _pdfMetaRow('Delivery Address', order.deliveryAddress, thermal80mm),
                    _pdfMetaRow('Payment Method', order.paymentMethod, thermal80mm),
                    _pdfMetaRow('Escrow Status', '${order.escrowStatus} | ${order.otp}', thermal80mm),
                  ],
                ),
              ),
              pw.SizedBox(height: thermal80mm ? 10 : 16),

              // Items Header
              pw.Text(
                'ITEMIZED PURCHASE DETAILS',
                style: pw.TextStyle(
                  fontSize: thermal80mm ? 8.5 : 10.5,
                  fontWeight: pw.FontWeight.bold,
                  color: slate900,
                ),
              ),
              pw.SizedBox(height: 6),

              // Items Table
              pw.Table(
                border: pw.TableBorder.all(color: slate200, width: 0.7),
                columnWidths: thermal80mm
                    ? {
                        0: const pw.FlexColumnWidth(3),
                        1: const pw.FlexColumnWidth(1),
                        2: const pw.FlexColumnWidth(2),
                      }
                    : {
                        0: const pw.FlexColumnWidth(4),
                        1: const pw.FlexColumnWidth(1),
                        2: const pw.FlexColumnWidth(2),
                        3: const pw.FlexColumnWidth(2),
                      },
                children: [
                  pw.TableRow(
                    decoration: const pw.BoxDecoration(color: slate50),
                    children: [
                      _pdfCell('Product', bold: true, small: thermal80mm),
                      _pdfCell('Qty', bold: true, small: thermal80mm, right: true),
                      if (!thermal80mm)
                        _pdfCell(
                          'Unit Price',
                          bold: true,
                          small: thermal80mm,
                          right: true,
                        ),
                      _pdfCell('Total', bold: true, small: thermal80mm, right: true),
                    ],
                  ),
                  ...order.items.map(
                    (it) => pw.TableRow(
                      children: [
                        _pdfCell(
                          '${it.name}\nSeller: ${it.shopName}',
                          small: thermal80mm,
                        ),
                        _pdfCell('${it.qty}', small: thermal80mm, right: true),
                        if (!thermal80mm)
                          _pdfCell(
                            formatEtb(it.unitPrice),
                            small: thermal80mm,
                            right: true,
                          ),
                        _pdfCell(
                          formatEtb(it.lineTotal),
                          small: thermal80mm,
                          right: true,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              pw.SizedBox(height: thermal80mm ? 10 : 14),

              // Totals Breakdown
              pw.Align(
                alignment: pw.Alignment.centerRight,
                child: pw.Container(
                  width: thermal80mm ? double.infinity : 230,
                  padding: pw.EdgeInsets.all(thermal80mm ? 8 : 12),
                  decoration: pw.BoxDecoration(
                    color: slate50,
                    border: pw.Border.all(color: slate200),
                    borderRadius: pw.BorderRadius.circular(6),
                  ),
                  child: pw.Column(
                    children: [
                      _pdfTotalRow(
                        'Subtotal',
                        formatEtb(order.subtotal),
                        thermal80mm,
                      ),
                      _pdfTotalRow(
                        'Delivery Fee',
                        order.deliveryFee == 0
                            ? 'FREE'
                            : formatEtb(order.deliveryFee),
                        thermal80mm,
                      ),
                      if (order.discount > 0)
                        _pdfTotalRow(
                          'Promo Discount',
                          '-${formatEtb(order.discount)}',
                          thermal80mm,
                        ),
                      pw.Divider(color: slate200, thickness: 0.8),
                      _pdfTotalRow(
                        'Total Paid',
                        formatEtb(order.totalAmount),
                        thermal80mm,
                        bold: true,
                        valueColor: brandIndigo,
                      ),
                    ],
                  ),
                ),
              ),
              pw.SizedBox(height: thermal80mm ? 14 : 24),

              // Footer Verification Note
              pw.Container(
                width: double.infinity,
                padding: pw.EdgeInsets.all(thermal80mm ? 8 : 10),
                decoration: pw.BoxDecoration(
                  border: pw.Border.all(color: emerald),
                  borderRadius: pw.BorderRadius.circular(6),
                ),
                child: pw.Text(
                  'MercatoX Buyer Escrow Protection: Funds remain safely held in escrow until you confirm delivery with your 4-digit SMS OTP. Thank you for shopping on MercatoX Ethiopia.',
                  style: pw.TextStyle(
                    fontSize: thermal80mm ? 7 : 8.5,
                    color: slate600,
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );

    return doc.save();
  }

  static Future<ReceiptPdfOutput> downloadReceiptPdf(
    CustomerOrderRecord order, {
    required String customerEmail,
    bool thermal80mm = false,
  }) async {
    final bytes = await buildReceiptPdf(
      order,
      customerEmail: customerEmail,
      thermal80mm: thermal80mm,
    );
    final name = filenameFor(order, thermal: thermal80mm);
    final savedPath = await exporter.savePdfBytes(
      bytes,
      name,
      openAfterSave: false,
    );
    return ReceiptPdfOutput(bytes: bytes, fileName: name, savedPath: savedPath);
  }

  static Future<ReceiptPdfOutput> printReceiptPdf(
    CustomerOrderRecord order, {
    required String customerEmail,
    bool thermal80mm = false,
  }) async {
    final bytes = await buildReceiptPdf(
      order,
      customerEmail: customerEmail,
      thermal80mm: thermal80mm,
    );
    final name = filenameFor(order, thermal: thermal80mm);
    final savedPath = await exporter.savePdfBytes(
      bytes,
      name,
      openAfterSave: true,
    );
    return ReceiptPdfOutput(bytes: bytes, fileName: name, savedPath: savedPath);
  }

  static String _pdfSafe(String text) {
    final normalized = text
        .replaceAll('\u2022', '|')
        .replaceAll('\u00D7', 'x')
        .replaceAll('\u2014', '-')
        .replaceAll('\u2013', '-');
    return normalized.replaceAll(RegExp(r'[^\x20-\x7E\n]'), '');
  }

  static pw.Widget _pdfMetaRow(String label, String value, bool small) {
    return pw.Padding(
      padding: const pw.EdgeInsets.symmetric(vertical: 2),
      child: pw.Row(
        crossAxisAlignment: pw.CrossAxisAlignment.start,
        children: [
          pw.SizedBox(
            width: small ? 68 : 108,
            child: pw.Text(
              _pdfSafe(label),
              style: pw.TextStyle(
                fontSize: small ? 7.5 : 9,
                color: PdfColors.grey700,
              ),
            ),
          ),
          pw.Expanded(
            child: pw.Text(
              _pdfSafe(value),
              style: pw.TextStyle(
                fontSize: small ? 7.5 : 9,
                fontWeight: pw.FontWeight.bold,
                color: PdfColors.black,
              ),
            ),
          ),
        ],
      ),
    );
  }

  static pw.Widget _pdfCell(
    String text, {
    bool bold = false,
    bool small = false,
    bool right = false,
  }) {
    return pw.Padding(
      padding: pw.EdgeInsets.all(small ? 4 : 7),
      child: pw.Text(
        _pdfSafe(text),
        textAlign: right ? pw.TextAlign.right : pw.TextAlign.left,
        style: pw.TextStyle(
          fontSize: small ? 7.5 : 9,
          fontWeight: bold ? pw.FontWeight.bold : pw.FontWeight.normal,
        ),
      ),
    );
  }

  static pw.Widget _pdfTotalRow(
    String label,
    String value,
    bool small, {
    bool bold = false,
    PdfColor valueColor = PdfColors.black,
  }) {
    return pw.Padding(
      padding: const pw.EdgeInsets.symmetric(vertical: 2),
      child: pw.Row(
        mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
        children: [
          pw.Text(
            label,
            style: pw.TextStyle(
              fontSize: small ? 8 : 9.5,
              fontWeight: bold ? pw.FontWeight.bold : pw.FontWeight.normal,
            ),
          ),
          pw.Text(
            value,
            style: pw.TextStyle(
              fontSize: small ? 8.5 : 10,
              fontWeight: pw.FontWeight.bold,
              color: valueColor,
            ),
          ),
        ],
      ),
    );
  }
}
