import '../../../core/format.dart';

/// What the home screen shows. Values arrive ready for display.
class HomeData {
  const HomeData({
    required this.greeting,
    required this.shopName,
    required this.dateLabel,
    required this.hasUnreadNotifications,
    required this.usdRate,
    required this.usdRateUpdatedAt,
    required this.latestInvoices,
  });

  final String greeting;
  final String shopName;
  final String dateLabel;
  final bool hasUnreadNotifications;
  final String usdRate;
  final String usdRateUpdatedAt;

  /// All of them, newest first. The screen shows the first few.
  final List<InvoiceSummary> latestInvoices;
}

enum PaymentStatus {
  paid('مدفوع'),
  partial('جزئي'),
  debt('دين');

  const PaymentStatus(this.label);

  final String label;
}

class InvoiceSummary {
  const InvoiceSummary({
    required this.number,
    required this.customer,
    required this.time,
    required this.amount,
    required this.status,
  });

  final String number;
  final String customer;
  final String time;
  final String amount;
  final PaymentStatus status;

  /// Whether the customer, number, amount or state contains [query].
  bool matches(String query) =>
      found(query, [customer, number, amount, status.label]);
}
