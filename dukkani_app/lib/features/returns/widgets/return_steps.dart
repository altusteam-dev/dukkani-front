import 'package:material_ui/material_ui.dart';

import '../../../core/widgets/kit.dart';
import '../../../data/shop.dart';
import '../return_draft.dart';
import 'return_item_card.dart';

/// Ends a return on the success screen.
Widget finishReturn({required VoidCallback onFinish, bool enabled = true}) =>
    FinishFlowButton(
      'اعتماد المرتجع',
      to: '/returns/done',
      leaving: '/returns',
      enabled: enabled,
      onFinish: onFinish,
    );

/// «مدفوع · 10:45» under an invoice, with the date of an older one.
String invoiceDetail(String state, DateTime time) =>
    '$state · ${daysAgo(time) == 0 ? time.clock24 : time.named}';

/// First step of a return: the original invoice. Tapping one chooses it and
/// moves on.
class ReturnInvoiceList extends StatelessWidget {
  const ReturnInvoiceList({
    super.key,
    required this.invoices,
    required this.selected,
    required this.onSelected,
  });

  final List<RowData> invoices;
  final int selected;
  final ValueChanged<int> onSelected;

  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.stretch,
    spacing: 8,
    children: [
      if (invoices.isEmpty)
        const BodyText('لا توجد فواتير مطابقة', center: true, line: 48),
      for (final (i, invoice) in invoices.indexed)
        Semantics(
          selected: i == selected,
          child: ListRow(
            invoice,
            height: 72,
            strong: true,
            selected: i == selected,
            onTap: () {
              onSelected(i);
              StepFlow.of(context).next();
            },
          ),
        ),
    ],
  );
}

/// Second step of sale and purchase returns.
FlowStep returnItemsStep(
  ReturnDraft draft, {
  required ValueChanged<Line> onChanged,
  required VoidCallback onReturnAll,
  String? damagedLabel,
  String? cardNote,
  String? notice,
}) => FlowStep(
  title: 'تحديد المنتجات',
  number: 2,
  action: Column(
    crossAxisAlignment: CrossAxisAlignment.stretch,
    children: [
      TotalRow('قيمة المرتجع', pounds(draft.value)),
      const Gap(14),
      NextStepButton('متابعة التسوية', enabled: draft.value > 0),
    ],
  ),
  children: [
    const FieldLabel('حدّد الكمية القابلة للإرجاع.', line: 40),
    const Gap(6),
    ListRow(
      RowData(
        'فاتورة #${draft.number}',
        subtitle: draft.customer,
        value: pounds(draft.total),
      ),
      height: 72,
      strong: true,
    ),
    const Gap(12),
    const SectionTitle('المنتجات'),
    const Gap(6),
    if (draft.lines.isEmpty)
      const BodyText('أُرجعت كل منتجات هذه الفاتورة', center: true, line: 48)
    else
      AppButton.card('إرجاع كل الكمية المتاحة', height: 44, onTap: onReturnAll),
    const Gap(12),
    for (final line in draft.lines) ...[
      if (draft.chosen[line.productId] case final chosen?)
        ReturnItemCard(
          line: chosen,
          detail:
              'قابل للإرجاع: ${amountOf(line.quantity, line.unit)} · '
              '${pounds(line.price)}',
          available: line.quantity,
          quantityLabel: 'الكمية المرتجعة',
          damagedLabel: damagedLabel,
          note: cardNote,
          onChanged: onChanged,
        )
      else
        ListRow(
          RowData(
            line.name,
            subtitle: '${amountOf(line.quantity, line.unit)} قابلة للإرجاع',
            value: pounds(line.price),
          ),
          height: 72,
          strong: true,
          onTap: () => onChanged(line.copyWith(quantity: 1)),
        ),
      const Gap(12),
    ],
    if (notice != null)
      InfoNote(notice, tone: Tone.caution, size: 12, minHeight: 52),
  ],
);

/// Last step of a return: what it changes in money and in stock.
/// [refund] holds the fields of how the money is given back.
FlowStep returnSettleStep({
  required int number,
  required SummaryData summary,
  required List<RowData> details,
  required VoidCallback onFinish,
  bool enabled = true,
  Widget? refund,
  required Widget note,
}) => FlowStep(
  title: 'تسوية المرتجع',
  number: number,
  action: finishReturn(onFinish: onFinish, enabled: enabled),
  children: [
    const FieldLabel('راجع أثر المرتجع قبل الاعتماد.', line: 40),
    const Gap(8),
    SummaryCard(summary, large: true),
    const Gap(12),
    const SectionTitle('التسوية المالية'),
    const Gap(8),
    DetailsCard(details),
    if (refund != null) ...[
      const Gap(17),
      refund,
      const Gap(51),
    ] else
      const Gap(14),
    note,
  ],
);

/// What goes back to the shelf, and what does not.
Widget returnStockNote(num usable, num damaged) => InfoNote(
  [
    if (usable > 0) 'سيُعاد عدد ${money(usable)} قطعة سليمة للمخزون.',
    if (damaged > 0) 'يسجّل عدد ${money(damaged)} قطعة تالفة كخسارة.',
  ].join(' '),
  tone: usable > 0 ? Tone.positive : Tone.caution,
  size: 12,
  minHeight: 52,
);
