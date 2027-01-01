import 'package:material_ui/material_ui.dart';

import '../../../core/widgets/kit.dart';
import '../../../data/shop.dart';

/// دفعات المنتج (90.94).
class ProductBatchesScreen extends StatelessWidget {
  const ProductBatchesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final product = context.shop.product;
    return AppPage(
      title: 'دفعات المنتج',
      action: AppButton('إضافة دفعة', to: '/stock/batches/add'),
      children: [
        RowList([
          RowData(product.name, value: amountOf(product.stock, product.unit)),
        ], height: 54),
        const Gap(10),
        if (product.batches.isEmpty)
          const BodyText('لا توجد دفعات لهذا المنتج', center: true, line: 48),
        RowList(
          [
            for (final batch in product.batches)
              RowData(
                batch.name,
                subtitle: batch.expiry == null
                    ? 'الصلاحية غير معروفة'
                    : 'الصلاحية: ${batch.expiry!.numeric}',
                value: money(batch.quantity),
                tone: batch.isExpired ? Tone.critical : Tone.neutral,
                onTap: () {
                  shop.open(batch);
                  context.go('/stock/batches/details');
                },
              ),
          ],
          height: 72,
          gap: 10,
        ),
        const Gap(10),
        InfoNote(
          'تخصم الدفعات الأقرب انتهاء أولاً، وتأتي الدفعات بلا تاريخ أخيراً.',
          minHeight: 66,
        ),
      ],
    );
  }
}
