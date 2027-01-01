import 'package:material_ui/material_ui.dart';

import '../../../core/widgets/kit.dart';
import '../widgets/return_item_card.dart';
import '../../../data/shop.dart';
import '../../products/widgets/scan_product.dart';
import '../return_draft.dart';

/// استبدال منتج: الفاتورة (06.04) ثم المنتجات المرتجعة (06.05) ثم المنتج
/// البديل (06.15) ثم تسوية الفرق: على الزبون (06.06) أو له (06.16) أو دون
/// فرق (06.17). والفرق على الزبون يُقبض أو يُضاف إلى دينه (06.18).
class ExchangeFlow extends StatefulWidget {
  const ExchangeFlow({
    super.key,
    this.step = 0,
    this.costs = 1,
    this.onDebt = false,
  });

  /// Step to open on.
  final int step;

  /// The replacement chosen at first costs more (1), the same (0) or less (-1).
  final int costs;

  /// Opens with the difference added to the customer's debt.
  final bool onDebt;

  @override
  State<ExchangeFlow> createState() => _ExchangeFlowState();
}

class _ExchangeFlowState extends State<ExchangeFlow> with Inputs {
  static const _title = 'استبدال منتج';

  /// Settles the difference as a debt.
  static const _asDebt = 'دين على الزبون';
  static const _methods = [
    'نقداً — ليرة سورية',
    'نقداً — دولار',
    'شام كاش — ليرة سورية',
  ];

  late Sale _sale = shop.sale;
  late ReturnDraft _draft = ReturnDraft.sale(_sale);
  late Product _replacement;
  late String _method = widget.onDebt ? _asDebt : _methods.first;
  DebtorData? _debtor;

  @override
  void initState() {
    super.initState();
    input('quantity', 1);
    _openSale(_sale);
    final price = _draft.value;
    _replacement =
        shop.activeProducts
            .where((p) => p.stock > 0 && (p.price - price).sign == widget.costs)
            .fold<Product?>(
              null,
              (best, p) =>
                  best == null ||
                      (p.price - price).abs() < (best.price - price).abs()
                  ? p
                  : best,
            ) ??
        shop.activeProducts.first;
  }

  void _openSale(Sale sale) {
    _sale = sale;
    _draft = ReturnDraft.sale(sale);
    _debtor =
        shop.debtorNamed(sale.customer) ??
        (widget.onDebt ? shop.activeDebtors.firstOrNull : null);
    final first = _draft.lines.firstOrNull;
    if (first != null) _draft.set(first.copyWith(quantity: 1));
  }

  num get _quantity => number('quantity');
  num get _newValue => _replacement.price * _quantity;

  /// Owed by the customer, or to them when negative.
  num get _difference => _newValue - _draft.value;

  Future<void> _scanInto(String field) async {
    final product = await scanProduct(context);
    if (product == null || !mounted) return;
    if (field == 'product') setState(() => _replacement = product);
    input(field).text = product.name;
  }

  Future<void> _pickDebtor() async {
    final debtor = await Navigator.of(context)
        .pushNamed<Object?>('/sale/debtor');
    if (debtor is DebtorData && mounted) setState(() => _debtor = debtor);
  }

  void _save() {
    final asDebt = _method == _asDebt && _difference > 0;
    final account = Account.of(_method, _method);
    final item = shop.addReturn(
      GoodsReturn(
        number: shop.nextReturn,
        kind: ReturnKind.exchange,
        time: now(),
        title: 'استبدال منتج',
        lines: _draft.picked,
        source: _sale.number,
        refund: asDebt ? 0 : -_difference,
        method: asDebt ? _asDebt : account.method,
        replacement: Line(
          _replacement.id,
          _replacement.name,
          _quantity,
          _replacement.price,
        ),
      ),
      account: account,
    );
    final debtor = _debtor;
    if (asDebt && debtor != null) {
      shop.addToLedger(
        debtor,
        LedgerEntry(
          LedgerKind.manual,
          _difference,
          now(),
          note: 'فرق استبدال #${item.number}',
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    context.shop;
    return StepFlow(
      count: 3,
      initial: widget.step,
      barHeight: 5,
      steps: [_invoiceStep(), _itemsStep(), _replacementStep(), _settleStep()],
    );
  }

  FlowStep _invoiceStep() {
    final sales = [
      for (final sale in shop.sales.value)
        if (!sale.cancelled &&
            found(text('invoice'), [
              '${sale.number}',
              sale.title,
              for (final line in sale.lines) line.name,
            ]))
          sale,
    ].take(25);
    return FlowStep(
      title: _title,
      number: 1,
      action: NextStepButton(
        'متابعة',
        enabled: sales.any((sale) => sale.number == _sale.number),
      ),
      children: [
        const Gap(3),
        const BodyText('اختر فاتورة البيع الأصلية.', line: 34),
        const Gap(8),
        SearchField(
          bordered: true,
          'رقم الفاتورة أو باركود المنتج',
          controller: input('invoice'),
          onScan: () => _scanInto('invoice'),
          accentScan: true,
        ),
        const Gap(14),
        const FieldLabel('فواتير البيع', size: 19, line: 32),
        const Gap(10),
        if (sales.isEmpty)
          const BodyText('لا توجد فواتير مطابقة', center: true, line: 48),
        for (final sale in sales) ...[
          PickRow(
            title: '#${sale.number} · ${sale.title}',
            subtitle: daysAgo(sale.time) == 0
                ? sale.time.clock12
                : '${sale.time.named} · ${sale.time.clock12}',
            value: pounds(sale.total),
            selected: sale.number == _sale.number,
            onTap: () => setState(() => _openSale(sale)),
          ),
          const Gap(10),
        ],
      ],
    );
  }

  FlowStep _itemsStep() => FlowStep(
    title: _title,
    number: 2,
    action: Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        TotalRow('قيمة المنتجات المرتجعة', pounds(_draft.value)),
        const Gap(20),
        NextStepButton('اختيار المنتج البديل', enabled: _draft.value > 0),
      ],
    ),
    children: [
      const Gap(3),
      const BodyText('حدّد المنتجات التي سيتم استبدالها.', line: 34),
      const Gap(8),
      _InvoiceReference('#${_sale.number}'),
      const Gap(12),
      const FieldLabel('منتجات الفاتورة', size: 18, line: 34),
      const Gap(8),
      if (_draft.lines.isEmpty)
        const BodyText('أُرجعت كل منتجات هذه الفاتورة', center: true, line: 48),
      for (final line in _draft.lines) ...[
        if (_draft.chosen[line.productId] case final chosen?)
          ReturnItemCard(
            line: chosen,
            detail: '${pounds(line.price)} / ${line.unit}',
            quantityLabel: 'الكمية القابلة للإرجاع: ${money(line.quantity)}',
            available: line.quantity,
            damagedLabel: 'تالف',
            checkbox: true,
            onChanged: (changed) => setState(() => _draft.set(changed)),
          )
        else
          PickRow(
            title: line.name,
            subtitle: '${amountOf(line.quantity, line.unit)} قابلة للإرجاع',
            value: pounds(line.price),
            onTap: () => setState(() => _draft.set(line.copyWith(quantity: 1))),
          ),
        const Gap(10),
      ],
    ],
  );

  FlowStep _replacementStep() {
    final products = [
      for (final product in shop.findProducts(text('product')))
        if (product.stock > 0) product,
    ];
    // The chosen one stays on top while the list is not searched.
    if (!has('product')) {
      products
        ..removeWhere((p) => p.id == _replacement.id)
        ..insert(0, _replacement);
    }
    final enough = _quantity <= _replacement.stock;
    return FlowStep(
      title: 'اختيار المنتج البديل',
      number: 2,
      action: NextStepButton('اعتماد المنتج', enabled: _quantity > 0 && enough),
      children: [
        const Gap(8),
        SearchField('ابحث عن منتج أو باركود', controller: input('product')),
        const Gap(12),
        AppButton.card('مسح باركود البديل', onTap: () => _scanInto('product')),
        const Gap(12),
        if (products.isEmpty)
          const BodyText('لا توجد نتائج مطابقة', center: true, line: 48),
        for (final product in products.take(8)) ...[
          ListRow(
            RowData(
              product.name,
              subtitle: 'المخزون: ${money(product.stock)}',
              value: pounds(product.price),
            ),
            height: 72,
            selected: product.id == _replacement.id,
            onTap: () => setState(() => _replacement = product),
          ),
          const Gap(10),
        ],
        AppField(label: 'الكمية', controller: input('quantity'), number: true),
        const Gap(12),
        ListRow(RowData('قيمة البديل', value: pounds(_newValue)), height: 54),
        if (!enough) ...[
          const Gap(10),
          InfoNote(
            'المتوفر من المنتج ${money(_replacement.stock)} فقط.',
            tone: Tone.caution,
            minHeight: 54,
          ),
        ],
      ],
    );
  }

  /// The replacement costs the same, or less by [refund].
  FlowStep _noDebtStep(num refund) => FlowStep(
    title: refund == 0 ? 'استبدال دون فرق' : 'رد فرق الاستبدال',
    number: 3,
    action: FinishFlowButton(
      'اعتماد الاستبدال',
      to: '/returns/done',
      leaving: '/returns',
      enabled: _draft.value > 0,
      onFinish: _save,
    ),
    children: [
      const Gap(8),
      RowList(
        [
          RowData('قيمة المرتجع', value: pounds(_draft.value)),
          RowData('قيمة البديل', value: pounds(_newValue)),
        ],
        height: 54,
        gap: 10,
      ),
      const Gap(10),
      SummaryCard(
        SummaryData(
          refund == 0 ? 'فرق السعر' : 'المبلغ المسترد للزبون',
          pounds(refund),
          '',
        ),
      ),
      const Gap(12),
      if (refund > 0) ...[
        AppField.picker(
          label: 'وسيلة الرد',
          options: _methods,
          value: _methods.contains(_method) ? _method : _methods.first,
          onPicked: (method) => setState(() => _method = method),
        ),
        const Gap(12),
      ],
      const InfoNote('يحفظ الاستبدال كمرتجع مرتبط ببيع جديد.', minHeight: 60),
      const Gap(12),
      const _ChangeReplacement(),
    ],
  );

  Widget _debt() {
    final debtor = _debtor;
    return Stacked([
      const Gap(12),
      if (debtor == null)
        AppButton.card('اختيار المدين', onTap: _pickDebtor)
      else
        RowList(
          [
            RowData('المدين', value: debtor.name, onTap: _pickDebtor),
            RowData('الدين السابق', value: money(debtor.balance)),
          ],
          height: 54,
          gap: 10,
        ),
      const Gap(10),
      SummaryCard(
        SummaryData(
          'الرصيد بعد الاستبدال',
          pounds((debtor?.balance ?? 0) + _difference),
          '',
        ),
      ),
      const Gap(12),
      const InfoNote(
        'يراجع أثر المرتجع على الدين الأصلي قبل إضافة الفرق.',
        minHeight: 66,
      ),
    ]);
  }

  FlowStep _settleStep() {
    if (_difference <= 0) return _noDebtStep(-_difference);
    return FlowStep(
      title: _title,
      number: 3,
      action: FinishFlowButton(
        'تأكيد الاستبدال',
        to: '/returns/done',
        leaving: '/returns',
        enabled: _draft.value > 0 && (_method != _asDebt || _debtor != null),
        onFinish: _save,
      ),
      children: [
        const Gap(5),
        const FieldLabel('المنتج المرتجع', size: 19, line: 32),
        const Gap(7),
        for (final line in _draft.picked) ...[
          PickRow(
            title: line.name,
            subtitle:
                '${amountOf(line.quantity, line.unit)} · '
                '${line.damaged ? 'تالف' : 'سليم'}',
            value: pounds(line.total),
          ),
          const Gap(8),
        ],
        const Center(
          child: IconTile(AppIcons.exchange, size: 44, iconSize: 22),
        ),
        const FieldLabel('المنتج البديل', size: 19, line: 30),
        PickRow(
          title: _replacement.name,
          subtitle: amountOf(_quantity, _replacement.unit),
          value: pounds(_newValue),
        ),
        const Gap(12),
        const _ChangeReplacement(),
        const Gap(16),
        _Difference(pounds(_difference)),
        const Gap(19),
        const FieldLabel('طريقة التسوية', size: 17, line: 34),
        const Gap(8),
        AppField.picker(
          value: _method,
          height: 48,
          options: const [..._methods, _asDebt],
          onPicked: (method) => setState(() => _method = method),
        ),
        InPlace(
          value: _method == _asDebt,
          child: _method == _asDebt ? _debt() : null,
        ),
        const Gap(7),
        const BodyText(
          'تُحفظ العملية كمرتجع مرتبط ببيع جديد.',
          size: 12,
          line: 42,
        ),
      ],
    );
  }
}

class _ChangeReplacement extends StatelessWidget {
  const _ChangeReplacement();

  @override
  Widget build(BuildContext context) => AppButton.neutral(
    'تغيير المنتج البديل',
    height: 44,
    onTap: () => StepFlow.of(context).previous(),
  );
}

class _InvoiceReference extends StatelessWidget {
  const _InvoiceReference(this.number);

  final String number;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    return Container(
      constraints: const BoxConstraints(minHeight: 58),
      padding: const EdgeInsets.symmetric(horizontal: 16),
      decoration: BoxDecoration(
        color: colors.card,
        borderRadius: BorderRadius.circular(14),
      ),
      child: Row(
        spacing: 12,
        children: [
          AppIcon(AppIcons.receipt, size: 22, color: colors.icon),
          Expanded(child: FieldLabel('فاتورة البيع $number', size: 15)),
        ],
      ),
    );
  }
}

class _Difference extends StatelessWidget {
  const _Difference(this.value);

  final String value;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    return Container(
      padding: const EdgeInsets.fromLTRB(16, 10, 16, 11),
      decoration: BoxDecoration(
        color: colors.summary,
        borderRadius: BorderRadius.circular(18),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'الفرق المستحق على الزبون',
            style: AppText.regular(14, line: 30, color: colors.onSummary),
          ),
          Text(
            value,
            style: AppText.bold(32, line: 57, color: colors.summaryValue),
          ),
        ],
      ),
    );
  }
}
