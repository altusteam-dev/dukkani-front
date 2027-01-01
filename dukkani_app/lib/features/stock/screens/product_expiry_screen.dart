import 'package:material_ui/material_ui.dart';

import '../../../core/widgets/kit.dart';
import '../../../data/shop.dart';

/// صلاحية المنتجات (90.95).
class ProductExpiryScreen extends StatefulWidget {
  const ProductExpiryScreen({super.key});

  @override
  State<ProductExpiryScreen> createState() => _ProductExpiryScreenState();
}

class _ProductExpiryScreenState extends State<ProductExpiryScreen> {
  String _query = '';

  @override
  Widget build(BuildContext context) {
    final items = [
      for (final product in context.shop.activeProducts)
        if (found(_query, [product.name, product.barcode]))
          for (final batch in product.batches)
            if (batch.expiry != null) (product, batch),
    ]..sort((a, b) => a.$2.expiry!.compareTo(b.$2.expiry!));
    return AppPage(
      title: 'صلاحية المنتجات',
      children: [
        FieldLabel('الحالة', line: 28),
        const Gap(6),
        ChoiceView(
          const ['قرب الانتهاء', 'منتهية'],
          gap: 8,
          builder: (index) {
            final rows = [
              for (final (product, batch) in items)
                if (index == 1 ? batch.isExpired : shop.isExpiring(batch))
                  RowData(
                    product.name,
                    subtitle:
                        '${index == 0 ? 'ينتهي' : 'انتهى'} '
                        '${batch.expiry!.named}',
                    value: money(batch.quantity),
                    tone: index == 0 ? Tone.neutral : Tone.critical,
                    onTap: () {
                      shop.open(product);
                      context.go('/stock/batches');
                    },
                  ),
            ];
            return Stacked([
              SearchField(
                'ابحث عن منتج',
                onChanged: (text) => setState(() => _query = text),
              ),
              const Gap(12),
              if (rows.isEmpty)
                const BodyText('لا توجد نتائج مطابقة', center: true, line: 48),
              RowList(rows, height: 72, gap: 10),
            ]);
          },
        ),
      ],
    );
  }
}
