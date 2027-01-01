import 'package:material_ui/material_ui.dart';

import '../../../core/widgets/kit.dart';
import '../../../data/shop.dart';

/// المخزون السالب (04.23).
class NegativeStockScreen extends StatefulWidget {
  const NegativeStockScreen({super.key});

  @override
  State<NegativeStockScreen> createState() => _NegativeStockScreenState();
}

class _NegativeStockScreenState extends State<NegativeStockScreen> {
  String _query = '';

  @override
  Widget build(BuildContext context) {
    final products = [
      for (final product in context.shop.findProducts(_query))
        if (product.stock < 0) product,
    ];
    return AppPage(
      title: 'المخزون السالب',
      children: [
        SearchField(
          'ابحث عن منتج',
          onChanged: (text) => setState(() => _query = text),
        ),
        const Gap(12),
        if (products.isEmpty)
          const BodyText('لا توجد أرصدة سالبة', center: true, line: 48),
        RowList(
          [
            for (final product in products)
              RowData(
                product.name,
                subtitle: 'تكلفة مؤقتة',
                value: signed(product.stock, plus: false),
                onTap: () {
                  shop.open(product);
                  context.go('/stock/temporary-cost');
                },
              ),
          ],
          height: 72,
          gap: 10,
        ),
        const Gap(10),
        AppButton.card('تسجيل شراء', to: '/purchases/new'),
        const Gap(12),
        AppButton.card(
          'تسوية التكلفة المؤقتة',
          onTap: () {
            if (products.isNotEmpty) shop.open(products.first);
            context.go('/stock/temporary-cost');
          },
        ),
      ],
    );
  }
}
