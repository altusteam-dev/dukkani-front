import 'package:material_ui/material_ui.dart';

import '../../../core/widgets/kit.dart';
import '../../../data/shop.dart';

/// سجل الأسعار (04.19).
class PriceHistoryScreen extends StatelessWidget {
  const PriceHistoryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final product = context.shop.product;
    final changes = [
      for (final change in shop.priceChanges.value)
        if (change.productId == product.id) change,
    ];
    return AppPage(
      title: 'سجل الأسعار',
      children: [
        RowList([
          RowData(product.name, value: pounds(product.price)),
        ], height: 54),
        const Gap(10),
        if (changes.isEmpty)
          const BodyText('لم يتغير سعر هذا المنتج', center: true, line: 48),
        RowList(
          [
            for (final change in changes)
              RowData(
                change.title,
                subtitle: change.time.named,
                value: '${money(change.from)} ← ${money(change.to)}',
              ),
          ],
          height: 72,
          gap: 10,
        ),
      ],
    );
  }
}
