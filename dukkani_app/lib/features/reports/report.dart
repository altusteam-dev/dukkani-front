import '../../core/widgets/app_cards.dart';
import '../../data/shop.dart';
import '../products/data/category_store.dart';

/// Numbers of one report for the chosen period.
class Report {
  const Report(
    this.title,
    this.summary,
    this.rows, {
    this.chart,
    this.chartTitle = '',
    this.note,
    this.isEmpty = false,
  });

  final String title;
  final SummaryData? summary;
  final List<RowData> rows;
  final List<ChartBar>? chart;
  final String chartTitle;
  final String? note;

  /// Nothing happened in the period.
  final bool isEmpty;
}

/// Every report is worked out here from the shop's lists.
extension Reports on Shop {
  Iterable<Sale> get _sales =>
      sales.value.where((s) => !s.cancelled && period.contains(s.time));
  Iterable<Purchase> get _purchases =>
      purchases.value.where((p) => !p.cancelled && period.contains(p.time));
  Iterable<GoodsReturn> _returns([ReturnKind? kind]) => returns.value.where(
    (r) =>
        !r.cancelled &&
        period.contains(r.time) &&
        (kind == null || r.kind == kind),
  );
  Iterable<Expense> _expenses({required bool personal}) =>
      expensesOf(personal: personal).where((e) => period.contains(e.time));
  Iterable<LedgerEntry> _ledger(Set<LedgerKind> kinds) => debtors.value
      .expand((d) => d.ledger)
      .where(
        (e) => !e.reversed && kinds.contains(e.kind) && period.contains(e.time),
      );
  num _cash(CashKind kind) => cashMoves.value
      .where((m) => m.kind == kind && !m.cancelled && period.contains(m.time))
      .fold(
        0,
        (sum, m) =>
            sum +
            m.amount * (m.account == Account.dollars ? rate.value.value : 1),
      );
  num _costOf(Iterable<Line> lines) => lines.fold(
    0,
    (sum, line) =>
        sum + line.quantity * (productById(line.productId)?.cost ?? 0),
  );

  /// Cost of what was thrown away, or came back damaged from a customer.
  num get _damage =>
      stockMoves.value
          .where((m) => m.damaged && period.contains(m.time))
          .fold<num>(
            0,
            (sum, m) =>
                sum +
                m.quantity.abs() *
                    (m.cost ?? productById(m.productId)?.cost ?? 0),
          ) +
      _costOf(
        _returns()
            .where((r) => r.ofSale)
            .expand((r) => r.lines)
            .where((line) => line.damaged),
      );

  String get _salesCount => counted(_sales.length, 'فاتورة بيع', 'فواتير بيع');

  SummaryData get salesSummary => SummaryData(
    'صافي المبيعات',
    pounds(netSales(period)),
    _sales.isEmpty ? 'لا توجد فواتير في الفترة' : _salesCount,
  );

  /// Net sales of the five days that end with the period.
  List<ChartBar> get salesChart {
    final last = dayOf(period.to);
    final days = [
      for (var ago = 4; ago >= 0; ago--)
        DateTime(last.year, last.month, last.day - ago),
    ];
    return _bars([
      for (final day in days)
        ('${day.day}'.padLeft(2, '0'), netSales(Period('', day, day))),
    ]);
  }

  static List<ChartBar> _bars(List<(String, num)> values) {
    final most = values.fold<num>(0, (most, v) => v.$2 > most ? v.$2 : most);
    return [
      for (final (label, value) in values)
        ChartBar(label, most <= 0 || value <= 0 ? .02 : .9 * value / most),
    ];
  }

  Report get salesReport {
    final total = _sales.fold<num>(0, (sum, s) => sum + s.subtotal);
    final net = netSales(period);
    return Report(
      'تقرير المبيعات',
      salesSummary,
      [
        RowData('إجمالي المبيعات', value: money(total)),
        RowData(
          'الخصومات',
          value: money(_sales.fold<num>(0, (sum, s) => sum + s.discount)),
        ),
        RowData(
          'مرتجعات البيع',
          value: money(
            _returns()
                .where((r) => r.ofSale && r.kind != ReturnKind.exchange)
                .fold<num>(0, (sum, r) => sum + r.total),
          ),
        ),
        RowData(
          'متوسط قيمة الفاتورة',
          value: money(_sales.isEmpty ? 0 : net / _sales.length),
        ),
        RowData(
          'الإكراميات · دخل مستقل',
          value: money(_sales.fold<num>(0, (sum, s) => sum + s.tip)),
        ),
      ],
      chart: salesChart,
      chartTitle: 'حركة المبيعات',
      isEmpty: _sales.isEmpty,
    );
  }

  Report get profitReport {
    final net = netSales(period);
    final back = _returns().where(
      (r) => r.ofSale && r.kind != ReturnKind.exchange,
    );
    final cost =
        _costOf(_sales.expand((s) => s.lines)) -
        _costOf(back.expand((r) => r.lines));
    final spent = _expenses(personal: false)
        .fold<num>(0, (sum, e) => sum + e.amount);
    final waived = _ledger({LedgerKind.waiver})
        .fold<num>(0, (sum, e) => sum - e.amount);
    return Report(
      'الأرباح والخسائر',
      SummaryData(
        'صافي الربح التقديري',
        signed(net - cost - spent - _damage - waived, plus: false, as: pounds),
        'وفق آخر تكلفة شراء',
      ),
      [
        RowData('صافي المبيعات', value: money(net)),
        RowData('تكلفة البضاعة المباعة', value: money(cost)),
        RowData('مجمل الربح', value: signed(net - cost, plus: false)),
        RowData('مصروفات التشغيل', value: money(spent)),
        RowData('خسائر التالف', value: money(_damage)),
        RowData('إعفاءات الديون', value: money(waived)),
      ],
      note: 'الربح تقديري. تعرض التكلفة غير المؤكدة والتسويات المرتبطة بها بشكل مستقل.',
    );
  }

  Report get purchasesReport {
    final total = _purchases.fold<num>(0, (sum, p) => sum + p.total);
    final returned = _purchases.fold<num>(0, (sum, p) => sum + p.returned);
    return Report(
      'تقرير المشتريات',
      SummaryData(
        'صافي المشتريات',
        pounds(total - returned),
        counted(_purchases.length, 'فاتورة شراء', 'فواتير شراء'),
      ),
      [
        RowData('إجمالي المشتريات', value: money(total)),
        RowData('مرتجعات الشراء', value: money(returned)),
        RowData(
          'المدفوع',
          value: money(_purchases.fold<num>(0, (sum, p) => sum + p.paid)),
        ),
        RowData(
          'المستحق',
          value: money(_purchases.fold<num>(0, (sum, p) => sum + p.due)),
        ),
      ],
    );
  }

  Report get stockReport => Report(
    'تقرير المخزون',
    SummaryData(
      'قيمة المخزون التقديرية',
      pounds(
        activeProducts.fold<num>(
          0,
          (sum, p) => sum + (p.stock > 0 ? p.stock * p.cost : 0),
        ),
      ),
      'حسب آخر تكلفة شراء',
    ),
    [
      RowData('الأصناف المسجلة', value: '${activeProducts.length}'),
      RowData('الأصناف منخفضة المخزون', value: '${lowProducts.length}'),
      RowData('الأصناف النافدة', value: '${outProducts.length}'),
      RowData(
        'الأرصدة السالبة',
        value: '${activeProducts.where((p) => p.stock < 0).length}',
        to: '/stock/negative',
      ),
      RowData('خسائر التالف', value: pounds(_damage)),
      RowData('دفعات قريبة الانتهاء', value: '${expiringBatches.length}'),
    ],
    note:
        'قيمة المخزون تقديرية، وتراجع التسويات والتكاليف المؤقتة بصورة مستقلة.',
  );

  Report get debtsReport {
    num sum(Set<LedgerKind> kinds) =>
        _ledger(kinds).fold(0, (sum, e) => sum + e.amount.abs());
    return Report(
      'تقرير الديون',
      SummaryData(
        'إجمالي الدين المستحق',
        pounds(totalDebt),
        counted(
          activeDebtors.where((d) => d.balance > 0).length,
          'مديناً',
          'مدينين',
        ),
      ),
      [
        RowData('الديون الافتتاحية', value: money(sum({LedgerKind.opening}))),
        RowData(
          'الديون الجديدة',
          value: money(sum({LedgerKind.sale, LedgerKind.manual})),
        ),
        RowData('التسديدات', value: money(sum({LedgerKind.payment}))),
        RowData('الإعفاءات', value: money(sum({LedgerKind.waiver}))),
      ],
    );
  }

  Report get expensesReport {
    final kinds = <String, num>{};
    for (final item in _expenses(personal: false)) {
      kinds[item.category] = (kinds[item.category] ?? 0) + item.amount;
    }
    return Report(
      'تقرير المصروفات',
      SummaryData(
        'مصروفات المحل',
        pounds(kinds.values.fold<num>(0, (sum, n) => sum + n)),
        'مصروفات تشغيلية',
      ),
      [
        for (final MapEntry(:key, :value) in kinds.entries)
          RowData(key, value: money(value)),
        RowData(
          'المصروفات الشخصية منفصلة',
          value: money(
            _expenses(personal: true).fold<num>(0, (sum, e) => sum + e.amount),
          ),
        ),
      ],
    );
  }

  Report get returnsReport {
    num sum(ReturnKind kind) =>
        _returns(kind).fold(0, (sum, r) => sum + r.total);
    return Report(
      'تقرير المرتجعات',
      SummaryData(
        'قيمة المرتجعات',
        pounds(_returns().fold<num>(0, (sum, r) => sum + r.total)),
        counted(_returns().length, 'عملية', 'عمليات'),
      ),
      [
        RowData('مرتجعات البيع', value: money(sum(ReturnKind.sale))),
        RowData('مرتجعات الشراء', value: money(sum(ReturnKind.purchase))),
        RowData('مرتجعات مستقلة', value: money(sum(ReturnKind.standalone))),
        RowData(
          'قيمة المنتجات المستبدلة',
          value: money(sum(ReturnKind.exchange)),
        ),
      ],
    );
  }

  Report get cashReport => Report(
    'تقرير السيولة',
    SummaryData(
      'إجمالي الأرصدة بالمعادل',
      signed(worth, plus: false, as: pounds),
      'سعر التقييم ${rateText(rate.value.value)}',
    ),
    [
      for (final account in Account.values)
        RowData(
          account.shortLabel,
          value: signed(balance(account), plus: false, as: account.text),
        ),
      RowData('الإيداعات', value: money(_cash(CashKind.deposit))),
      RowData('السحوبات', value: money(_cash(CashKind.withdraw).abs())),
    ],
    note: 'التحويلات الداخلية وفروق تقييم الصرف لا تدخل في المبيعات أو الربح.',
  );

  Report get inventoryReport {
    final cash = cashCounts.value.where((c) => period.contains(c.time));
    final goods = productCounts.value.where(
      (c) => c.approved && period.contains(c.time),
    );
    return Report(
      'تقرير الجرد',
      SummaryData(
        'جلسات الجرد المعتمدة',
        '${cash.length + goods.length}',
        'خلال الفترة المختارة',
      ),
      [
        RowData('جلسات الجرد المالي', value: '${cash.length}'),
        RowData('جلسات جرد المنتجات', value: '${goods.length}'),
        RowData(
          'جلسات مالية غير مطابقة',
          value: '${cash.where((c) => !c.matches).length}',
        ),
        for (final account in Account.values)
          if (cash.fold<num>(0, (sum, c) => sum + c.difference(account))
              case final off when off != 0)
            RowData(
              '${off < 0 ? 'عجز' : 'فائض'} ${account.shortLabel}',
              value: account.text(off.abs()),
            ),
      ],
      note: 'تبقى فروق العملات والكميات مستقلة.',
    );
  }

  /// What each product brought and how many pieces were sold, without what
  /// came back.
  Map<String, (num value, num pieces)> get _soldByProduct {
    final sold = <String, (num, num)>{};
    void add(Iterable<Line> lines, int sign) {
      for (final line in lines) {
        final (value, pieces) = sold[line.productId] ?? (0, 0);
        sold[line.productId] = (
          value + sign * line.total,
          pieces + sign * line.quantity,
        );
      }
    }

    for (final sale in _sales) {
      add(sale.lines, 1);
    }
    for (final item in _returns()) {
      if (item.ofSale) add(item.lines, -1);
    }
    return sold;
  }

  Report get categoriesReport {
    final sold = _soldByProduct;
    final totals = <String, num>{};
    for (final product in products.value) {
      final value = sold[product.id]?.$1 ?? 0;
      final name = categoryStore.nameOf(product.categoryId);
      if (value != 0) totals[name] = (totals[name] ?? 0) + value;
    }
    final sorted = totals.entries.toList()
      ..sort((a, b) => b.value.compareTo(a.value));
    final top = [
      for (final MapEntry(:key, :value) in sorted.take(4)) (key, value),
    ];
    final rest = sorted.skip(4).fold<num>(0, (sum, entry) => sum + entry.value);
    if (rest != 0) top.add(('أخرى', rest));
    return Report(
      'إحصاءات التصنيفات',
      null,
      [for (final (name, value) in top) RowData(name, value: money(value))],
      chart: _bars([
        for (final (name, value) in top) (name.replaceFirst('ال', ''), value),
      ]),
      chartTitle: 'صافي المبيعات حسب التصنيف',
      isEmpty: top.isEmpty,
    );
  }

  /// The five products that sold most, or least. Only what was sold counts.
  List<RowData> ranking({required bool least, required bool byPieces}) {
    final sold = _soldByProduct.entries.where((e) => e.value.$2 > 0).toList();
    num weight(MapEntry<String, (num, num)> entry) =>
        byPieces ? entry.value.$2 : entry.value.$1;
    sold.sort(
      (a, b) => least
          ? weight(a).compareTo(weight(b))
          : weight(b).compareTo(weight(a)),
    );
    return [
      for (final entry in sold.take(5))
        if (productById(entry.key) case final product?)
          RowData(
            product.name,
            subtitle: categoryStore.nameOf(product.categoryId),
            value: byPieces
                ? amountOf(entry.value.$2, product.unit)
                : pounds(entry.value.$1),
          ),
    ];
  }
}
