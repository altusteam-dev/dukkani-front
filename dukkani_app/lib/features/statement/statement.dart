import '../../data/shop.dart';

/// Account statement of a debtor, for a [period] or for all of their history.
class Statement {
  const Statement(this.debtor, [this.period]);

  final DebtorData debtor;
  final Period? period;

  /// Undone movements are left out.
  Iterable<(LedgerEntry, num)> get _movements => debtor.movements.where(
    (m) => !m.$1.reversed && (period?.contains(m.$1.time) ?? true),
  );

  DateTime get _from =>
      period?.from ?? debtor.ledger.firstOrNull?.time ?? now();
  DateTime get _to => period?.to ?? debtor.ledger.lastOrNull?.time ?? now();
  String get from => _from.numeric;
  String get to => _to.numeric;
  String get periodLabel => 'الفترة: $from — $to';

  num get opening => period == null
      ? 0
      : debtor.ledger
            .where((e) => dayOf(e.time).isBefore(dayOf(_from)))
            .fold(0, (sum, e) => sum + e.effect);
  num get balance => _movements.fold(opening, (sum, m) => sum + m.$1.amount);

  num sum(List<LedgerKind> kinds) => _movements
      .where((m) => kinds.contains(m.$1.kind))
      .fold(0, (sum, m) => sum + m.$1.amount);

  static const debts = [LedgerKind.opening, LedgerKind.manual, LedgerKind.sale];

  List<(String, String)> get totals => [
    ('رصيد بداية الفترة', pounds(opening)),
    for (final (label, kinds) in const [
      ('الديون المضافة', debts),
      ('إجمالي التسديدات', [LedgerKind.payment]),
      ('المرتجعات', [LedgerKind.saleReturn]),
      ('الإعفاءات', [LedgerKind.waiver]),
    ])
      (label, pounds(sum(kinds).abs())),
  ];

  /// Date, movement, amount and balance.
  List<List<String>> get rows => [
    for (final (entry, balance) in _movements)
      [
        entry.time.numeric.substring(0, 5),
        entry.title,
        entry.signedAmount,
        money(balance),
      ],
  ];
}
