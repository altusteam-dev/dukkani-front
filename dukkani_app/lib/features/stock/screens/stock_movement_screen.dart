import 'package:material_ui/material_ui.dart';

import '../../../core/widgets/kit.dart';
import '../../../data/shop.dart';

/// تفاصيل حركة المخزون (04.25).
class StockMovementScreen extends StatelessWidget {
  const StockMovementScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final shop = context.shop;
    final move =
        shop.opened<StockMove>() ??
        shop.movesOf(shop.product).firstOrNull ??
        shop.stockMoves.value.first;
    final product = shop.productById(move.productId) ?? shop.product;
    return AppPage(
      title: 'تفاصيل حركة المخزون',
      children: [
        SummaryCard(
          SummaryData(
            move.title,
            signed(move.quantity, as: (n) => amountOf(n, product.unit)),
            '',
          ),
        ),
        const Gap(12),
        RowList(
          [
            RowData('المنتج', value: product.name),
            RowData(
              'الكمية قبل الحركة',
              value: signed(move.before, plus: false),
            ),
            RowData(
              'الكمية بعد الحركة',
              value: signed(move.after, plus: false),
            ),
            RowData('تكلفة الوحدة', value: pounds(move.cost ?? product.cost)),
            RowData('التاريخ', value: move.time.numeric),
            if (move.note?.isNotEmpty ?? false)
              RowData('السبب', value: move.note),
          ],
          height: 54,
          gap: 10,
        ),
        const Gap(10),
        if (move.title.contains('#') && !move.title.contains('جرد'))
          AppButton.card(
            'عرض الفاتورة المرتبطة',
            onTap: () {
              final path = shop.openSource(move.title);
              path == null
                  ? showNote(
                      context,
                      'هذه الفاتورة لم تعد موجودة',
                      tone: Tone.caution,
                    )
                  : context.go(path);
            },
          ),
      ],
    );
  }
}
