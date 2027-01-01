import 'package:material_ui/material_ui.dart';

import '../../../core/widgets/kit.dart';
import '../../../data/shop.dart';

/// خيارات المنتج (04.16).
class ProductOptionsSheet extends StatelessWidget {
  const ProductOptionsSheet({super.key});

  static const _archive = 'أرشفة المنتج';
  static const _delete = 'حذف المنتج';

  /// Only a product without stock can leave the shop.
  Future<void> _remove(BuildContext context) async {
    if (shop.product.stock != 0) return context.go('/products/archive-blocked');
    final choice = await showChoices(
      context,
      title: 'أرشفة أو حذف المنتج',
      options: const [_archive, _delete],
    );
    if (choice == null || !context.mounted) return;
    context.go(choice == _archive ? '/products/archive' : '/products/delete');
  }

  @override
  Widget build(BuildContext context) => AppSheet(
    minHeight: 470,
    title: 'خيارات المنتج',
    children: [
      AppButton.card('تعديل بيانات المنتج', to: '/products/edit'),
      const Gap(12),
      AppButton.card('تعديل سعر البيع', to: '/stock/price'),
      const Gap(12),
      AppButton.card('تسجيل تالف', to: '/stock/damaged'),
      const Gap(12),
      AppButton.card('تسوية المخزون', to: '/stock/adjust'),
      const Gap(12),
      AppButton.danger(
        'أرشفة أو حذف المنتج',
        height: 48,
        onTap: () => _remove(context),
      ),
    ],
  );
}
