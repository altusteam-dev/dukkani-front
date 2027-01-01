import 'package:material_ui/material_ui.dart';

import '../../../core/widgets/kit.dart';
import '../../../data/shop.dart';

/// تفاصيل الدفعة (90.97).
class BatchDetailsScreen extends StatelessWidget {
  const BatchDetailsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final product = context.shop.product;
    final batch =
        shop.opened<Batch>() ??
        product.batches.firstOrNull ??
        const Batch('دفعة بلا تاريخ', 0);
    return AppPage(
      title: 'تفاصيل الدفعة',
      children: [
        SummaryCard(
          SummaryData(
            batch.name,
            amountOf(batch.quantity, product.unit),
            product.name,
          ),
        ),
        const Gap(12),
        RowList(
          [
            RowData(
              'تاريخ الصلاحية',
              value: batch.expiry?.numeric ?? 'غير معروف',
            ),
            RowData('تاريخ الاستلام', value: batch.received?.numeric ?? '—'),
            RowData(
              'مرجع الشراء',
              value: batch.source.isEmpty
                  ? '—'
                  : batch.source.replaceFirst('شراء ', ''),
            ),
          ],
          height: 54,
          gap: 10,
        ),
        const Gap(10),
        AppButton.card('عرض الحركات المرتبطة', to: '/stock/movements'),
        const Gap(12),
        AppButton.card('تسجيل تالف', to: '/stock/damaged'),
      ],
    );
  }
}
