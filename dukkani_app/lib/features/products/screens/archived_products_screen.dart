import 'package:material_ui/material_ui.dart';

import '../../../core/widgets/kit.dart';
import '../../../data/shop.dart';
import '../widgets/restore_list.dart';

/// المنتجات المؤرشفة (04.30).
class ArchivedProductsScreen extends StatefulWidget {
  const ArchivedProductsScreen({super.key});

  @override
  State<ArchivedProductsScreen> createState() => _ArchivedProductsScreenState();
}

class _ArchivedProductsScreenState extends State<ArchivedProductsScreen> {
  String _query = '';

  @override
  Widget build(BuildContext context) => AppPage(
    title: 'المنتجات المؤرشفة',
    children: [
      SearchField(
        'ابحث في الأرشيف',
        onChanged: (text) => setState(() => _query = text),
      ),
      const Gap(12),
      RestoreList(
        [
          for (final product in context.shop.products.value)
            if (product.state == ProductState.archived &&
                found(_query, [product.name, product.barcode]))
              product,
        ],
        row: (product) => RowData(
          product.name,
          subtitle: 'تمت الأرشفة ${product.movedAt?.named ?? ''}',
          value: money(product.stock),
        ),
        empty: 'لا توجد منتجات مؤرشفة',
      ),
    ],
  );
}
