import 'package:material_ui/material_ui.dart';

import '../../../core/widgets/kit.dart';
import '../../../data/shop.dart';

/// تسوية المخزون (04.20) ثم اعتمادها (04.21).
class AdjustStockFlow extends StatefulWidget {
  const AdjustStockFlow({super.key, this.step = 0});

  /// Step to open on.
  final int step;

  @override
  State<AdjustStockFlow> createState() => _AdjustStockFlowState();
}

class _AdjustStockFlowState extends State<AdjustStockFlow> with Inputs {
  void _approve(Product product, num change) {
    shop.moveStock(product.id, change, 'تسوية مخزون', note: text('reason'));
    context.go('/products/details');
    showNote(context, 'تمت تسوية المخزون');
  }

  @override
  Widget build(BuildContext context) {
    final product = context.shop.product;
    final right = input('right', product.stock < 0 ? 0 : product.stock);
    final change = number('right') - product.stock;
    final tone = change < 0
        ? Tone.critical
        : change > 0
        ? Tone.positive
        : Tone.neutral;
    return StepFlow(
      count: 2,
      initial: widget.step,
      barHeight: 5,
      steps: [
        FlowStep(
          title: 'تسوية المخزون',
          number: 1,
          action: NextStepButton(
            'مراجعة التسوية',
            enabled: has('right') && has('reason'),
          ),
          children: [
            const Gap(8),
            RowList([
              RowData(
                product.name,
                subtitle: 'الرصيد المسجل',
                value: signed(product.stock, plus: false),
              ),
            ], height: 72),
            const Gap(10),
            AppField(label: 'الكمية الصحيحة', controller: right, number: true),
            const Gap(12),
            RowList([
              RowData('فرق التسوية', value: signed(change), tone: tone),
            ], height: 54),
            const Gap(10),
            AppField(
              label: 'سبب التسوية *',
              hint: 'مثال: فرق عد فعلي',
              controller: input('reason'),
              height: 82,
            ),
            const Gap(12),
            InfoNote('تسوية الكمية ليست شراءً أو بيعاً.', minHeight: 60),
          ],
        ),
        FlowStep(
          title: 'اعتماد تسوية المخزون',
          number: 2,
          action: AppButton(
            'اعتماد التسوية',
            onTap: () => _approve(product, change),
          ),
          children: [
            const Gap(8),
            RowList(
              [
                RowData(
                  'الرصيد السابق',
                  value: signed(product.stock, plus: false),
                ),
                RowData('الرصيد الصحيح', value: money(number('right'))),
              ],
              height: 54,
              gap: 10,
            ),
            const Gap(10),
            SummaryCard(
              SummaryData('فرق التسوية', signed(change), 'حركة مخزنية موثقة'),
              tone: Tone.caution,
            ),
            const Gap(12),
            InfoNote(
              'تسجل الحركة مرة واحدة مع الاحتفاظ بمرجعها.',
              minHeight: 66,
            ),
          ],
        ),
      ],
    );
  }
}
