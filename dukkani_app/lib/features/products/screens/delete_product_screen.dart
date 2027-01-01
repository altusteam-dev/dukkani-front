import 'package:material_ui/material_ui.dart';

import '../../../core/widgets/kit.dart';
import '../../../data/shop.dart';

/// حذف المنتج (04.32).
class DeleteProductScreen extends StatelessWidget {
  const DeleteProductScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final product = context.shop.product;
    return AppPage(
      title: 'حذف المنتج',
      action: AppButton.danger(
        'نقل إلى سلة المحذوفات',
        onTap: () {
          shop.updateProduct(
            product.copyWith(state: ProductState.trashed, movedAt: now()),
          );
          context.finish('/products/trash', leaving: '/products/');
        },
      ),
      children: [
        RowList(
          [
            RowData(product.name, value: amountOf(product.stock, product.unit)),
            RowData(
              'عمليات مرتبطة',
              value: shop.movesOf(product).isEmpty ? 'لا يوجد' : 'موجودة',
            ),
          ],
          height: 54,
          gap: 10,
        ),
        const Gap(10),
        InfoNote(
          'يمكن استعادة المنتج خلال 30 يوماً.',
          tone: Tone.caution,
          minHeight: 60,
        ),
      ],
    );
  }
}
