import 'package:material_ui/material_ui.dart';

import '../../../core/widgets/kit.dart';
import '../data/category_store.dart';
import '../models/category_data.dart';
import '../../../data/shop.dart';

/// أرشفة التصنيف (04.10).
class ArchiveCategoryScreen extends StatelessWidget {
  const ArchiveCategoryScreen({super.key});

  @override
  Widget build(BuildContext context) =>
      _page(context, CategoryStore.of(context));

  Widget _page(BuildContext context, CategoryData category) => AppPage(
    title: 'أرشفة التصنيف',
    action: AppButton.danger(
      'تأكيد الأرشفة',
      onTap: () {
        categoryStore.remove(category);
        context.go('/products/categories');
      },
    ),
    children: [
      ListRow(
        RowData(category.name, value: context.shop.countLabel(category.id)),
        height: 54,
      ),
      const Gap(10),
      InfoNote(
        'تؤرشف مجموعة التصنيف دون حذف المنتجات أو سجلاتها.',
        tone: Tone.caution,
        minHeight: 66,
      ),
      const Gap(12),
      AppButton.card('إلغاء', onTap: context.back),
    ],
  );
}
