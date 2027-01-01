import 'package:material_ui/material_ui.dart';

import '../../../core/widgets/kit.dart';
import '../../../data/shop.dart';

/// أرشفة المنتج (04.28).
class ArchiveProductSheet extends StatelessWidget {
  const ArchiveProductSheet({super.key});

  @override
  Widget build(BuildContext context) {
    final product = context.shop.product;
    return AppSheet(
      minHeight: 430,
      title: 'أرشفة المنتج',
      action: AppButton.danger(
        'تأكيد الأرشفة',
        onTap: () {
          shop.updateProduct(
            product.copyWith(state: ProductState.archived, movedAt: now()),
          );
          context.finish('/products/archived', leaving: '/products/');
        },
      ),
      children: [
        RowList(
          [
            RowData(product.name, value: amountOf(product.stock, product.unit)),
            RowData(
              'العمليات المرتبطة',
              value: shop.movesOf(product).isEmpty ? 'لا يوجد' : 'موجودة',
            ),
          ],
          height: 54,
          gap: 10,
        ),
        const Gap(10),
        InfoNote(
          'سيختفي المنتج من البيع الجديد مع بقاء الفواتير والحركات السابقة محفوظة.',
          minHeight: 66,
        ),
      ],
    );
  }
}
