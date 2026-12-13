import 'package:material_ui/material_ui.dart';

/// Single itemized line inside a customer order, Order Detail screen, and PDF receipt.
class CustomerOrderItem {
  final String name;
  final int qty;
  final double unitPrice;
  final String shopName;
  final String marketZone;
  final String imageUrl;
  final List<String> galleryImages;

  const CustomerOrderItem({
    required this.name,
    required this.qty,
    required this.unitPrice,
    required this.shopName,
    this.marketZone = 'Addis Ababa Marketplace',
    required this.imageUrl,
    this.galleryImages = const [],
  });

  double get lineTotal => unitPrice * qty;

  List<String> get allImages =>
      galleryImages.isNotEmpty ? galleryImages : [imageUrl];
}

/// Complete customer order record powering the date-ordered Orders page,
/// Order Detail view, Digital Receipt viewer, print layout, and PDF generator.
class CustomerOrderRecord {
  final String number;
  final String title;
  final String status;
  final String paymentStatus;
  final String escrowStatus;
  final String paymentMethod;
  final String deliveryAddress;
  final String deliverySpeed;
  final String timeWindow;
  final String landmark;
  final String recipientName;
  final String recipientPhone;
  final String orderDate;
  final DateTime createdAt;
  final String otp;
  final double subtotal;
  final double deliveryFee;
  final double discount;
  final double totalAmount;
  final Color statusColor;
  final List<CustomerOrderItem> items;

  const CustomerOrderRecord({
    required this.number,
    required this.title,
    required this.status,
    this.paymentStatus = 'PAID • VERIFIED',
    required this.escrowStatus,
    required this.paymentMethod,
    required this.deliveryAddress,
    this.deliverySpeed = 'Same-Day Express Courier',
    this.timeWindow = 'Morning (9:00 AM - 12:00 PM)',
    this.landmark = '',
    required this.recipientName,
    required this.recipientPhone,
    required this.orderDate,
    required this.createdAt,
    required this.otp,
    required this.subtotal,
    required this.deliveryFee,
    required this.discount,
    required this.totalAmount,
    required this.statusColor,
    required this.items,
  });

  /// Returns a clean calendar date key (`YYYY-MM-DD`) used for date grouping.
  String get dateGroupKey {
    final y = createdAt.year.toString().padLeft(4, '0');
    final m = createdAt.month.toString().padLeft(2, '0');
    final d = createdAt.day.toString().padLeft(2, '0');
    return '$y-$m-$d';
  }

  /// Formatted calendar day header (e.g. `Dec 12, 2026`).
  String get formattedDateOnly {
    const months = [
      'Jan',
      'Feb',
      'Mar',
      'Apr',
      'May',
      'Jun',
      'Jul',
      'Aug',
      'Sep',
      'Oct',
      'Nov',
      'Dec',
    ];
    return '${months[createdAt.month - 1]} ${createdAt.day.toString().padLeft(2, '0')}, ${createdAt.year}';
  }

  /// Formatted clock time showing what hour/minute the order was placed (e.g. `10:15 AM`).
  String get formattedTimeOnly {
    final hour24 = createdAt.hour;
    final period = hour24 >= 12 ? 'PM' : 'AM';
    final hour12 = hour24 == 0 ? 12 : (hour24 > 12 ? hour24 - 12 : hour24);
    final min = createdAt.minute.toString().padLeft(2, '0');
    return '${hour12.toString().padLeft(2, '0')}:$min $period';
  }

  /// Returns 0..3 active stage index for the 4-step tracking progress bar:
  /// 0 = Paid, 1 = Packed/Escrow Locked, 2 = In Transit, 3 = Delivered.
  int get trackingStage {
    final s = status.toUpperCase();
    if (s.contains('DELIVERED')) return 3;
    if (s.contains('TRANSIT')) return 2;
    if (s.contains('ESCROW') || s.contains('PACK')) return 1;
    return 0;
  }
}
