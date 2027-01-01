import 'package:material_ui/material_ui.dart';

import '../../../core/widgets/kit.dart';
import '../../../data/shop.dart';

/// تسوية التكلفة المؤقتة (04.24).
class TemporaryCostScreen extends StatelessWidget {
  const TemporaryCostScreen({super.key});

  /// Quantity of the purchase that would settle the cost.
  static const _bought = 10;

  @override
  Widget build(BuildContext context) {
    final product = context.shop.product;
    final short = product.stock < 0 ? -product.stock : 0;
    final actual = product.cost + 2;
    return AppPage(
      title: 'تسوية التكلفة المؤقتة',
      children: [
        RowList(
          [
            RowData(product.name, to: '/products/details'),
            RowData(
              'رصيد ما قبل الشراء',
              value: signed(product.stock, plus: false),
            ),
            const RowData('كمية الشراء', value: '$_bought'),
            RowData(
              'الرصيد الجديد',
              value: signed(product.stock + _bought, plus: false),
            ),
            RowData('التكلفة المؤقتة', value: pounds(product.cost)),
            RowData('التكلفة الفعلية', value: pounds(actual)),
          ],
          height: 54,
          gap: 10,
        ),
        const Gap(10),
        SummaryCard(
          SummaryData(
            'فرق تكلفة البيع السابق',
            pounds(short * (actual - product.cost)),
            'تسوية ${amountOf(short, product.unit)}',
          ),
        ),
        const Gap(12),
        InfoNote('يبقى سعر البيع والمقبوض الأصلي ثابتين.', minHeight: 60),
      ],
    );
  }
}
