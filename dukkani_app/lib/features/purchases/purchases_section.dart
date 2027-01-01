import '../../core/widgets/kit.dart';
import '../../data/shop.dart';
import '../invoices/invoice_section.dart';

/// Label and colour of how much of a purchase is paid.
(String, Tone) purchaseState(Purchase purchase) => purchase.cancelled
    ? (cancelledLabel, Tone.neutral)
    : switch (purchase.status) {
        PayStatus.paid => ('مدفوع', Tone.positive),
        PayStatus.partial => ('جزئي', Tone.caution),
        PayStatus.debt => ('آجل', Tone.critical),
      };

InvoiceEntry _entry(Purchase purchase) {
  final (state, tone) = purchaseState(purchase);
  return InvoiceEntry(
    item: purchase,
    time: purchase.time,
    amount: purchase.cancelled ? 0 : purchase.total,
    state: state,
    words: [
      '${purchase.number}',
      purchase.title,
      for (final line in purchase.lines) line.name,
    ],
    row: ActivityData(
      icon: AppIcons.receipt,
      title: purchase.title,
      raised: purchase.due > 0,
      subtitle: '#${purchase.number}  ·  ${purchase.time.clock12}',
      value: pounds(purchase.total),
      badge: state,
      badgeTone: tone,
      to: '/purchases/invoice',
    ),
  );
}

/// المشتريات (05.01).
final purchasesSection = InvoiceSection(
  label: 'المشتريات',
  newLabel: 'شراء جديد',
  newIcon: AppIcons.receiptPlus,
  newTo: '/purchases/new',
  searchHint: 'رقم فاتورة الشراء أو المنتج',
  summaryIcon: AppIcons.receipt,
  periodTo: '/purchases/filter-date',
  stateTo: '/purchases/filter-status',
  allStates: 'كل الحالات',
  linkLabel: (_) => 'المستحقات',
  linkIcon: AppIcons.clock,
  linkTo: '/purchases/dues',
  summaryTitle: (_) => 'إجمالي المشتريات',
  noun: ('فاتورة', 'فواتير'),
  entries: (shop) => shop.purchases.value.map(_entry),
);
