import 'package:material_ui/material_ui.dart';

import '../../../core/widgets/kit.dart';
import '../widgets/return_steps.dart';
import '../../../data/payment_inputs.dart';
import '../../../data/shop.dart';
import '../../products/widgets/scan_product.dart';
import '../../purchases/purchases_section.dart';
import '../../sales/sales_section.dart';
import '../return_draft.dart';

/// مرتجع البيع (06.07 - 06.09) ومرتجع الشراء (06.10 - 06.12):
/// the invoice, its products, then the settlement.
class InvoiceReturnFlow extends StatefulWidget {
  const InvoiceReturnFlow.sale({super.key, this.step = 0}) : isSale = true;

  const InvoiceReturnFlow.purchase({super.key, this.step = 0}) : isSale = false;

  final bool isSale;

  /// Step to open on.
  final int step;

  @override
  State<InvoiceReturnFlow> createState() => _InvoiceReturnFlowState();
}

class _InvoiceReturnFlowState extends State<InvoiceReturnFlow>
    with Inputs, PaymentInputs {
  /// The chosen invoice. A screen that opens this flow may name it.
  late ReturnDraft _draft = switch (ModalRoute.of(context)
      ?.settings
      .arguments) {
    final Sale sale => ReturnDraft.sale(sale),
    final Purchase purchase => ReturnDraft.purchase(purchase),
    _ when widget.isSale => ReturnDraft.sale(shop.sale),
    _ => ReturnDraft.purchase(shop.purchase),
  };
  bool _opened = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_opened) return;
    _opened = true;
    _chooseFirst();
  }

  void _chooseFirst() {
    final first = _draft.lines.firstOrNull;
    if (first != null) _draft.set(first.copyWith(quantity: 1));
  }

  void _openDraft(ReturnDraft draft) => setState(() {
    _draft = draft;
    _chooseFirst();
  });

  /// Invoices that still have something to return, newest first.
  List<(RowData, ReturnDraft Function())> get _invoices {
    final query = text('search');
    bool matches(int number, String title, List<Line> lines) =>
        found(query, ['$number', title, for (final l in lines) l.name]);
    return [
      if (widget.isSale)
        for (final sale in shop.sales.value)
          if (!sale.cancelled && matches(sale.number, sale.title, sale.lines))
            (
              RowData(
                '#${sale.number} · ${sale.title}',
                subtitle: invoiceDetail(saleState(sale).$1, sale.time),
                value: pounds(sale.total),
              ),
              () => ReturnDraft.sale(sale),
            ),
      if (!widget.isSale)
        for (final item in shop.purchases.value)
          if (!item.cancelled && matches(item.number, item.title, item.lines))
            (
              RowData(
                '#${item.number} · ${item.title}',
                subtitle: invoiceDetail(purchaseState(item).$1, item.time),
                value: pounds(item.total),
              ),
              () => ReturnDraft.purchase(item),
            ),
    ];
  }

  Future<void> _scan() async {
    final product = await scanProduct(context);
    if (product != null) input('search').text = product.name;
  }

  void _change(Line line) => setState(() => _draft.set(line));

  void _save() {
    final refund = _draft.refund;
    shop.addReturn(
      GoodsReturn(
        number: shop.nextReturn,
        kind: widget.isSale ? ReturnKind.sale : ReturnKind.purchase,
        time: now(),
        title: returnTitle(_draft.picked),
        lines: _draft.picked,
        source: _draft.number,
        refund: refund,
        method: refund == 0 ? 'تخفيض المستحق' : account.method,
      ),
      account: account,
    );
  }

  @override
  Widget build(BuildContext context) {
    context.shop;
    return StepFlow(
      count: 3,
      initial: widget.step,
      steps: [
        _invoiceStep(),
        returnItemsStep(
          _draft,
          onChanged: _change,
          onReturnAll: () => setState(_draft.chooseAll),
          damagedLabel: widget.isSale ? 'تالف قبل البيع' : null,
          notice: widget.isSale
              ? 'تلف الزبون غير مقبول؛ تلف ما قبل البيع يسجّل خسارة.'
              : null,
          cardNote: widget.isSale
              ? null
              : 'تُخصم الكمية من المخزون عند الاعتماد.',
        ),
        _settleStep(),
      ],
    );
  }

  FlowStep _invoiceStep() {
    final invoices = _invoices.take(25).toList();
    final selected = invoices.indexWhere(
      (i) => i.$1.title.startsWith('#${_draft.number} '),
    );
    return FlowStep(
      title: 'مرتجع جديد',
      number: 1,
      action: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          if (widget.isSale) ...[
            const AppButton.neutral(
              'لم أجد الفاتورة — مرتجع مستقل',
              height: 46,
              to: '/returns/standalone',
            ),
            const Gap(14),
          ],
          NextStepButton('متابعة', enabled: selected >= 0),
        ],
      ),
      children: [
        FieldLabel(
          widget.isSale
              ? 'اختر فاتورة البيع الأصلية.'
              : 'اختر فاتورة الشراء الأصلية.',
          line: 40,
        ),
        const Gap(10),
        SearchField(
          bordered: true,
          'رقم الفاتورة أو المنتج / الباركود',
          controller: input('search'),
          onScan: _scan,
        ),
        const Gap(14),
        const SectionTitle('الفواتير المطابقة'),
        const Gap(8),
        ReturnInvoiceList(
          invoices: [for (final (row, _) in invoices) row],
          selected: selected,
          onSelected: (index) => _openDraft(invoices[index].$2()),
        ),
      ],
    );
  }

  Widget? get _refundFields =>
      _draft.refund > 0 ? paymentPickers(verb: 'الرد') : null;

  FlowStep _settleStep() {
    final ReturnDraft(:number, :value, :debt, :credit, :refund) = _draft;
    if (widget.isSale) {
      return returnSettleStep(
        number: 3,
        enabled: value > 0,
        onFinish: _save,
        summary: SummaryData(
          'قيمة المرتجع',
          pounds(value),
          'فاتورة بيع #$number',
        ),
        details: [
          RowData('قيمة الرد', value: pounds(value)),
          RowData(
            inDollars ? 'المبلغ المسترد بالدولار' : 'المبلغ المسترد نقداً',
            value: amountLabel(refund),
          ),
          RowData('تعديل الدين', value: signed(-credit, as: pounds)),
        ],
        refund: _refundFields,
        note: returnStockNote(_draft.usablePieces, _draft.damaged.pieces),
      );
    }
    return returnSettleStep(
      number: 3,
      enabled: value > 0,
      onFinish: _save,
      summary: SummaryData(
        'قيمة المرتجع',
        pounds(value),
        'فاتورة شراء #$number',
      ),
      details: [
        RowData('المستحق قبل المرتجع', value: pounds(debt)),
        RowData('تخفيض المستحق', value: pounds(credit)),
        RowData(
          'المستحق بعد المرتجع',
          value: pounds(debt - credit),
          tone: debt > credit ? Tone.critical : Tone.neutral,
        ),
        RowData('المبلغ المسترد نقداً', value: amountLabel(refund)),
      ],
      refund: _refundFields,
      note: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          if (refund == 0) ...[
            const InfoNote(
              'تخفيض المستحق دون رد نقدي في هذه الحالة.',
              tone: Tone.caution,
              size: 12,
              minHeight: 52,
            ),
            const Gap(36),
          ],
          InfoNote(
            'سيُخصم عدد ${money(_draft.picked.pieces)} قطعة من المخزون.',
            tone: Tone.positive,
            size: 12,
            minHeight: 52,
          ),
        ],
      ),
    );
  }
}
