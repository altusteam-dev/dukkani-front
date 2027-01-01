import 'package:material_ui/material_ui.dart';

import '../../../core/widgets/kit.dart';
import '../widgets/purchase_product_list.dart';
import '../../../data/payment_inputs.dart';
import '../../../data/shop.dart';
import '../../products/data/category_store.dart';
import '../../products/widgets/scan_product.dart';
import '../purchase_correction.dart';
import '../screens/purchase_cost_change_screen.dart';

/// شراء جديد: البنود (05.12 و05.15) واختيار المنتج (05.13) ثم الدفع (05.16).
class PurchaseFlow extends StatefulWidget {
  const PurchaseFlow({super.key, this.filled = false, this.step = 0});

  /// Starts with a product already added.
  final bool filled;

  /// Step to open on.
  final int step;

  @override
  State<PurchaseFlow> createState() => _PurchaseFlowState();
}

/// How much is paid now.
enum _Payment { full, partial, later }

class _PurchaseFlowState extends State<PurchaseFlow>
    with Inputs, PaymentInputs {
  final _flow = GlobalKey<StepFlowState>();
  late List<Line> _lines = _start();

  /// The list of products is the step after the items, instead of payment.
  bool _picking = false;
  _Payment _payment = _Payment.partial;

  num get _total => _lines.total;
  num get _paid => switch (_payment) {
    _Payment.full => _total,
    _Payment.partial => amount,
    _Payment.later => 0,
  };

  /// A whole payment pays everything, and a partial one some of it.
  bool get _ready =>
      _payment != _Payment.partial || (_paid > 0 && _paid < _total);

  /// Lines added from a product's screen, such as a refill of the stock.
  List<Line> _start() {
    final waiting = shop.purchaseDraft.value;
    if (waiting.isNotEmpty) return waiting;
    final sample = shop.product;
    return [if (widget.filled) Line(sample.id, sample.name, 20, sample.cost)];
  }

  @override
  void initState() {
    super.initState();
    _lines;
    input('amount', (_total * 3 / 4).round());
    WidgetsBinding.instance.addPostFrameCallback(
      (_) => shop.purchaseDraft.value = const [],
    );
  }

  /// Keeps the amount sensible after the lines or the kind of payment change.
  void _suggest() => setAmount(
    _payment == _Payment.partial ? (_total * 3 / 4).round() : _total,
  );

  void _pick() {
    setState(() => _picking = true);
    _flow.currentState!.show(1);
  }

  void _pay() {
    setState(() => _picking = false);
    _flow.currentState!.show(1);
  }

  Future<void> _add(Product product) async {
    final same = _lines.indexWhere((line) => line.productId == product.id);
    if (same >= 0) {
      _flow.currentState!.show(0);
      return _edit(same);
    }
    final line = await Navigator.of(context).pushNamed<Object?>(
      '/purchases/add-item',
      arguments: Line(product.id, product.name, 1, product.cost),
    );
    if (line is! Line || !mounted) return;
    if (line.quantity > 0) {
      setState(() => _lines = [..._lines, line]);
      _suggest();
    }
    _flow.currentState!.show(0);
  }

  /// A scanned product goes straight to its quantity and cost.
  Future<void> _scan() async {
    final product = await scanProduct(context);
    if (product != null && mounted) await _add(product);
  }

  Future<void> _edit(int index) async {
    final line = await Navigator.of(context)
        .pushNamed<Object?>('/purchases/edit-item', arguments: _lines[index]);
    if (line is! Line || !mounted) return;
    setState(
      () => _lines = [
        for (final (i, item) in _lines.indexed)
          if (i != index) item else if (line.quantity > 0) line,
      ],
    );
    _suggest();
  }

  void _finish() {
    // Compared before the purchase changes what the products cost.
    final changes = [
      for (final line in _lines)
        if (shop.productById(line.productId) case final product?
            when product.cost != line.price)
          CostChange(product, line.price),
    ];
    final time = now();
    final rate = shop.rate.value.value;
    final kind = shop.productById(_lines.first.productId)?.categoryId;
    shop.addPurchase(
      Purchase(
        number: shop.nextPurchase,
        time: time,
        title: 'توريد ${categoryStore.nameOf(kind ?? '')}',
        lines: _lines,
        payments: [if (_paid > 0) PurchasePayment(_paid, time, account.method)],
      ),
      given: [
        if (_paid > 0)
          (account: account, amount: inDollars ? _paid / rate : _paid),
      ],
    );
    context.finish(
      changes.isEmpty ? '/purchases/done' : '/purchases/cost-change',
      leaving: '/purchases',
      arguments: changes,
    );
  }

  @override
  Widget build(BuildContext context) {
    context.shop;
    return StepFlow(
      key: _flow,
      count: 2,
      initial: widget.step,
      steps: [_itemsStep(), if (_picking) _productStep() else _paymentStep()],
    );
  }

  FlowStep _itemsStep() => FlowStep(
    title: 'شراء جديد',
    number: 1,
    action: Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        TotalRow(
          _lines.isEmpty
              ? 'إجمالي الشراء'
              : 'إجمالي الشراء · ${amountOf(_lines.pieces)}',
          pounds(_total),
        ),
        const Gap(14),
        AppButton('متابعة الدفع', enabled: _lines.isNotEmpty, onTap: _pay),
      ],
    ),
    children: [
      const FieldLabel('أضف المنتجات التي استلمتها.', line: 40),
      const Gap(8),
      SearchField(
        bordered: true,
        'ابحث عن منتج أو باركود',
        onScan: _scan,
        onTap: _pick,
      ),
      if (_lines.isEmpty) ...[
        const Gap(58),
        const ResultIcon(
          AppIcons.box,
          tone: Tone.neutral,
          size: 100,
          square: true,
        ),
        const Gap(20),
        Text(
          'لا توجد بنود شراء',
          textAlign: TextAlign.center,
          style: AppText.black(19, line: 36, color: context.colors.textPrimary),
        ),
        const Gap(2),
        const SizedBox(
          height: 42,
          child: Center(
            child: BodyText(
              'ابحث عن منتج أو امسح الباركود لإضافته.',
              size: 13,
              center: true,
            ),
          ),
        ),
        const Gap(16),
      ] else ...[
        const Gap(14),
        const SectionTitle('بنود الشراء'),
        const Gap(8),
        for (final (i, line) in _lines.indexed) ...[
          ListRow(
            purchaseRow(line),
            height: 72,
            strong: true,
            onTap: () => _edit(i),
          ),
          Gap(i == _lines.length - 1 ? 12 : 8),
        ],
      ],
      AppButton.card('+ إضافة منتج', onTap: _pick),
      if (_lines.isNotEmpty) ...[
        const Gap(24),
        const InfoNote(
          'اضغط على البند لتعديل الكمية والتكلفة.',
          size: 12,
          minHeight: 52,
        ),
      ],
    ],
  );

  FlowStep _productStep() => FlowStep(
    title: 'اختيار منتج',
    number: 1,
    children: [
      const Gap(8),
      PurchaseProductList(onScan: _scan, onPick: _add),
    ],
  );

  FlowStep _paymentStep() {
    final due = _total - _paid;
    final items = switch (_lines.length) {
      1 => 'صنف واحد',
      2 => 'صنفان',
      final count => counted(count, 'صنف', 'أصناف'),
    };
    return FlowStep(
      title: 'اعتماد الشراء',
      number: 2,
      action: AppButton(
        'اعتماد فاتورة الشراء',
        enabled: _lines.isNotEmpty && _ready,
        onTap: _finish,
      ),
      children: [
        const FieldLabel('راجع المبلغ وطريقة الدفع.', line: 40),
        const Gap(12),
        SummaryCard(
          SummaryData(
            'إجمالي فاتورة الشراء',
            pounds(_total),
            '$items · ${amountOf(_lines.pieces)}',
          ),
          large: true,
        ),
        const Gap(12),
        const SectionTitle('حالة الدفع'),
        const Gap(10),
        ChoiceGroup(
          const [Choice('كامل'), Choice('جزئي'), Choice('آجل')],
          selected: _payment.index,
          columns: 3,
          gap: 8,
          onChanged: (index) {
            setState(() => _payment = _Payment.values[index]);
            _suggest();
          },
        ),
        const Gap(16),
        InPlace(
          value: _payment == _Payment.later,
          child: _payment == _Payment.later
              ? null
              : Stacked([
                  AppField(
                    bordered: true,
                    label: inDollars
                        ? 'المبلغ المدفوع بالدولار'
                        : 'المبلغ المدفوع',
                    controller: input('amount'),
                    // A lower amount turns a whole payment into a partial one.
                    onChanged: (_) => setState(
                      () => _payment = amount < _total - .5
                          ? _Payment.partial
                          : _Payment.full,
                    ),
                    height: 48,
                    dense: true,
                    number: true,
                  ),
                  const Gap(11),
                  paymentPickers(),
                  const Gap(23),
                ]),
        ),
        DetailsCard([
          RowData(
            'المستحق على الفاتورة',
            value: pounds(due < 0 ? 0 : due),
            tone: due <= 0 ? Tone.neutral : Tone.critical,
          ),
        ]),
        const Gap(23),
        const InfoNote(
          'تُضاف الكميات وتُحدّث تكلفة الشراء عند الاعتماد.',
          tone: Tone.caution,
          size: 12,
          minHeight: 52,
        ),
      ],
    );
  }
}
