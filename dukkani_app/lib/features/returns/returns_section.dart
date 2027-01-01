import '../../core/widgets/kit.dart';
import '../../data/shop.dart';
import '../invoices/invoice_section.dart';

InvoiceEntry _entry(GoodsReturn item) => InvoiceEntry(
  item: item,
  time: item.time,
  amount: item.cancelled ? 0 : item.total,
  state: item.kind.label,
  words: [
    '${item.number}',
    if (item.source != null) '${item.source}',
    item.title,
    for (final line in item.lines) line.name,
  ],
  row: ActivityData(
    raised: true,
    icon: item.kind == ReturnKind.exchange
        ? AppIcons.exchange
        : AppIcons.returns,
    title: item.title,
    subtitle: '#${item.number} · ${item.sourceLabel} · ${item.time.clock12}',
    value: pounds(item.total),
    badge: item.cancelled ? 'ملغى' : item.kind.label,
    badgeTone: item.cancelled ? Tone.neutral : item.kind.tone,
    to: '/returns/details',
  ),
);

/// المرتجعات (06.01).
final returnsSection = InvoiceSection(
  label: 'المرتجعات',
  newLabel: 'مرتجع جديد',
  newIcon: AppIcons.returns,
  newTo: '/returns/new',
  searchHint: 'رقم المرتجع، الفاتورة أو المنتج',
  summaryIcon: AppIcons.returns,
  periodTo: '/returns/filter-date',
  stateTo: '/returns/filter-type',
  allStates: 'كل الأنواع',
  linkLabel: (_) => 'استبدال',
  linkIcon: AppIcons.exchange,
  linkTo: '/returns/exchange/invoice',
  summaryTitle: (_) => 'قيمة المرتجعات',
  noun: ('عملية', 'عمليات'),
  entries: (shop) => shop.returns.value.map(_entry),
);
