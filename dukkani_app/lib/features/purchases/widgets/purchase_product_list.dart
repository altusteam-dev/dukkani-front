import 'package:material_ui/material_ui.dart';

import '../../../core/widgets/kit.dart';
import '../../../data/shop.dart';
import '../../products/data/category_store.dart';
import '../../products/widgets/scan_product.dart';

/// Products to buy (05.13), narrowed as the owner types.
class PurchaseProductList extends StatefulWidget {
  const PurchaseProductList({super.key, required this.onPick, this.onScan});

  final ValueChanged<Product> onPick;

  /// Runs instead of picking the scanned product.
  final VoidCallback? onScan;

  @override
  State<PurchaseProductList> createState() => _PurchaseProductListState();
}

class _PurchaseProductListState extends State<PurchaseProductList> with Inputs {
  Future<void> _scan() async {
    final product = await scanProduct(context);
    if (product != null && mounted) widget.onPick(product);
  }

  @override
  Widget build(BuildContext context) {
    final search = input('search');
    final products = context.shop.findProducts(search.text);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        SearchField(
          bordered: true,
          'ابحث عن منتج أو باركود',
          controller: search,
          onScan: widget.onScan ?? _scan,
        ),
        const Gap(16),
        const SectionTitle('نتائج البحث'),
        const Gap(10),
        if (products.isEmpty)
          const BodyText('لا توجد نتائج مطابقة', center: true, line: 48),
        RowList(
          [
            for (final product in products)
              RowData(
                product.name,
                subtitle:
                    '${categoryStore.nameOf(product.categoryId)} · '
                    'آخر تكلفة شراء',
                value: pounds(product.cost),
                onTap: () => widget.onPick(product),
              ),
          ],
          height: 72,
          strong: true,
        ),
      ],
    );
  }
}
