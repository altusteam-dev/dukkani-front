import '../../core/widgets/kit.dart';
import '../../data/shop.dart';
import '../invoices/invoice_section.dart';

/// Label and colour of how much of a sale is paid.
(String, Tone) saleState(Sale sale) => sale.cancelled
    ? (cancelledLabel, Tone.neutral)
    : switch (sale.status) {
        PayStatus.paid => ('مدفوع', Tone.positive),
        PayStatus.partial => ('جزئي', Tone.caution),
        PayStatus.debt => ('دين', Tone.critical),
      };

InvoiceEntry _entry(Sale sale) {
  final (state, tone) = saleState(sale);
  return InvoiceEntry(
    item: sale,
    time: sale.time,
    amount: sale.cancelled ? 0 : sale.total,
    state: state,
    words: ['${sale.number}', sale.title, for (final l in sale.lines) l.name],
    row: ActivityData(
      icon: AppIcons.receipt,
      title: sale.title,
      subtitle: '#${sale.number}  ·  ${sale.time.clock12}',
      value: pounds(sale.total),
      badge: state,
      badgeTone: tone,
      to: '/sales/invoice',
    ),
  );
}

/// المبيعات (03.01).
final salesSection = InvoiceSection(
  label: 'المبيعات',
  newLabel: 'مرتجع جديد',
  newIcon: AppIcons.returns,
  newTo: '/returns/sale/invoice',
  searchHint: 'رقم الفاتورة، المدين أو المنتج',
  summaryIcon: AppIcons.receipt,
  periodTo: '/sales/filter-date',
  stateTo: '/sales/filter-status',
  allStates: 'كل الحالات',
  linkLabel: (shop) => 'معلّقة (${shop.held.value.length})',
  linkIcon: AppIcons.clock,
  linkTo: '/sales/held',
  summaryTitle: (today) => today ? 'صافي مبيعات اليوم' : 'صافي المبيعات',
  noun: ('فاتورة', 'فواتير'),
  entries: (shop) => shop.sales.value.map(_entry),
  total: (shop, period) => shop.netSales(period),
);
