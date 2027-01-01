import 'package:material_ui/material_ui.dart';

import '../../../core/widgets/kit.dart';
import '../../../data/payment_inputs.dart';
import '../../../data/shop.dart';
import '../../products/widgets/scan_product.dart';
import '../return_draft.dart';
import '../widgets/return_steps.dart';

/// مرتجع مستقل (06.13) ثم التسوية (06.14).
class StandaloneReturnFlow extends StatefulWidget {
  const StandaloneReturnFlow({super.key, this.step = 0});

  /// Step to open on.
  final int step;

  @override
  State<StandaloneReturnFlow> createState() => _StandaloneReturnFlowState();
}

class _StandaloneReturnFlowState extends State<StandaloneReturnFlow>
    with Inputs, PaymentInputs {
  static const _noBatch = 'اختيار الدفعة أو تاريخ الصلاحية';
  Product _product = shop.product;
  bool _damaged = false;

  num get _quantity => number('quantity');
  num get _value => number('value');

  @override
  void initState() {
    super.initState();
    input('quantity', 1);
    input('value', _product.price);
    input('reason', 'تعذر تحديد فاتورة البيع');
    input('batch', _noBatch);
  }

  void _setProduct(Product product) {
    FocusScope.of(context).unfocus();
    setState(() => _product = product);
    input('search').clear();
    input('batch').text = _noBatch;
    _followQuantity();
  }

  /// The refund is the price of what comes back, until it is changed.
  void _followQuantity() =>
      input('value').text = money(_product.price * _quantity);

  Future<void> _scan() async {
    final product = await scanProduct(context);
    if (product != null && mounted) _setProduct(product);
  }

  Future<void> _pickBatch() async {
    final batch = await Navigator.of(context)
        .pushNamed<Object?>('/returns/batch', arguments: (_product, _quantity));
    if (batch is String && mounted) input('batch').text = batch;
  }

  void _save() {
    final line = Line(
      _product.id,
      _product.name,
      _quantity,
      _value / _quantity,
      damaged: _damaged,
    );
    shop.addReturn(
      GoodsReturn(
        number: shop.nextReturn,
        kind: ReturnKind.standalone,
        time: now(),
        title: returnTitle([line]),
        lines: [line],
        reason: text('reason'),
        method: account.method,
      ),
      account: account,
    );
  }

  List<Widget> _results() {
    final products = shop.findProducts(text('search')).take(6).toList();
    return [
      if (products.isEmpty)
        const BodyText('لا توجد نتائج مطابقة', center: true, line: 48),
      RowList(
        [
          for (final product in products)
            RowData(
              product.name,
              subtitle: 'المخزون: ${money(product.stock)}',
              value: pounds(product.price),
              onTap: () => _setProduct(product),
            ),
        ],
        height: 72,
        strong: true,
      ),
      const Gap(14),
    ];
  }

  @override
  Widget build(BuildContext context) => StepFlow(
    count: 2,
    initial: widget.step,
    steps: [
      FlowStep(
        title: 'مرتجع مستقل',
        number: 1,
        action: NextStepButton(
          'متابعة التسوية',
          enabled: _quantity > 0 && _value > 0 && has('reason'),
        ),
        children: [
          const FieldLabel(
            'حدد المنتج وقيمة الرد عند تعذر معرفة الفاتورة.',
            line: 40,
          ),
          const Gap(6),
          SearchField(
            bordered: true,
            'ابحث عن منتج أو باركود',
            controller: input('search'),
            onScan: _scan,
            accentScan: true,
          ),
          const Gap(12),
          if (has('search')) ..._results(),
          ListRow(
            RowData(
              _product.name,
              subtitle: 'آخر تكلفة شراء: ${pounds(_product.cost)}',
              value: pounds(_product.price),
            ),
            height: 72,
            strong: true,
          ),
          const Gap(14),
          Halves(
            AppField(
              bordered: true,
              label: 'الكمية المرتجعة',
              controller: input('quantity'),
              onChanged: (_) => _followQuantity(),
              number: true,
              height: 48,
              dense: true,
            ),
            AppField(
              bordered: true,
              label: 'قيمة الرد الإجمالية',
              controller: input('value'),
              number: true,
              height: 48,
              dense: true,
            ),
            gap: 12,
          ),
          const Gap(17),
          const SectionTitle('حالة المنتج'),
          const Gap(6),
          ChoiceGroup(
            const [Choice('سليم'), Choice('تالف قبل البيع')],
            gap: 8,
            selected: _damaged ? 1 : 0,
            onChanged: (index) => setState(() => _damaged = index == 1),
          ),
          const Gap(16),
          AppField.picker(
            bordered: true,
            label: 'الدفعة (عند تفعيل التتبع)',
            controller: input('batch'),
            height: 48,
            dense: true,
            onTap: _pickBatch,
          ),
          const Gap(13),
          AppField(
            bordered: true,
            label: 'توثيق قرار الإرجاع',
            controller: input('reason'),
            height: 48,
            dense: true,
          ),
          const Gap(13),
          const InfoNote(
            'تُستخدم آخر تكلفة شراء، دون ربط بفواتير عشوائية.',
            tone: Tone.caution,
            size: 12,
            minHeight: 52,
          ),
        ],
      ),
      returnSettleStep(
        number: 2,
        enabled: _quantity > 0 && _value > 0,
        onFinish: _save,
        summary: SummaryData(
          'قيمة المرتجع',
          pounds(_value),
          'دون فاتورة · قرار موثّق',
        ),
        details: [
          RowData('قيمة الرد', value: pounds(_value)),
          RowData(
            inDollars ? 'المبلغ المسترد بالدولار' : 'المبلغ المسترد نقداً',
            value: amountLabel(_value),
          ),
          const RowData('تعديل الدين', value: '0 ل.س'),
        ],
        refund: paymentPickers(verb: 'الرد'),
        note: returnStockNote(
          _damaged ? 0 : _quantity,
          _damaged ? _quantity : 0,
        ),
      ),
    ],
  );
}
