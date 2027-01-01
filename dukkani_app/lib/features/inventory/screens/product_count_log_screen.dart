import 'package:material_ui/material_ui.dart';

import '../../../core/widgets/kit.dart';
import '../../../data/shop.dart';
import '../../reports/widgets/shop_period_field.dart';

/// سجل جرد المنتجات (09.39).
class ProductCountLogScreen extends StatelessWidget {
  const ProductCountLogScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final shop = context.shop;
    final counts = [
      for (final count in shop.productCounts.value)
        if (count.approved && shop.period.contains(count.time)) count,
    ];
    return AppPage(
      title: 'سجل جرد المنتجات',
      children: [
        const ShopPeriodField(),
        const Gap(12),
        if (counts.isEmpty)
          const BodyText('لا يوجد جرد في هذه الفترة', center: true, line: 48),
        RowList([
          for (final count in counts)
            RowData(
              count.title,
              subtitle: '${count.id} · ${count.time.named}',
              value: 'معتمد',
              onTap: () {
                shop.open(count);
                context.go('/inventory/products-details');
              },
            ),
        ], height: 66),
      ],
    );
  }
}
