import 'package:material_ui/material_ui.dart';

import '../../../core/widgets/kit.dart';
import '../data/category_store.dart';

/// Opens from the button at the end of each category.
class CategoryOptionsSheet extends StatelessWidget {
  const CategoryOptionsSheet({super.key});

  @override
  Widget build(BuildContext context) {
    final category = CategoryStore.of(context);
    void open(String path) => context.go(path, arguments: category);
    return AppSheet(
      title: category.name,
      children: [
        AppButton.card(
          'تعديل التصنيف',
          onTap: () => open('/products/categories/edit'),
        ),
        const Gap(12),
        AppButton.card(
          'أرشفة التصنيف',
          onTap: () => open('/products/categories/archive'),
        ),
        const Gap(12),
        AppButton.danger(
          'حذف التصنيف',
          height: 48,
          onTap: () => open('/products/categories/delete'),
        ),
        const Gap(12),
      ],
    );
  }
}
