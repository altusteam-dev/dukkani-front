import 'package:material_ui/material_ui.dart';

import '../../../core/widgets/kit.dart';
import '../../../data/shop.dart';
import '../widgets/restore_list.dart';

/// سلة المحذوفات (04.31).
class ProductsTrashScreen extends StatelessWidget {
  const ProductsTrashScreen({super.key});

  @override
  Widget build(BuildContext context) => AppPage(
    title: 'سلة المحذوفات',
    children: [
      InfoNote(
        'المنتجات الصفرية غير المرتبطة بعمليات تحفظ لمدة 30 يوماً.',
        minHeight: 66,
      ),
      const Gap(12),
      RestoreList(
        [
          for (final product in context.shop.products.value)
            if (product.state == ProductState.trashed) product,
        ],
        row: (product) => RowData(
          product.name,
          subtitle: 'متبقية للاستعادة',
          value: '${30 - daysAgo(product.movedAt ?? now())} يوماً',
        ),
        empty: 'السلة فارغة',
      ),
      const Gap(2),
      InfoNote(
        'لا يسمح بالحذف النهائي لمنتج له تاريخ مالي أو مخزني.',
        minHeight: 66,
      ),
    ],
  );
}
