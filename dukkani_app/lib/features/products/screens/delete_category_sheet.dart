import 'package:material_ui/material_ui.dart';

import '../../../core/widgets/kit.dart';
import '../data/category_store.dart';

/// Same layout as the delete confirmation (90.32).
class DeleteCategorySheet extends StatelessWidget {
  const DeleteCategorySheet({super.key});

  @override
  Widget build(BuildContext context) {
    final category = CategoryStore.of(context);
    return AppSheet(
      minHeight: 398,
      title: 'حذف التصنيف',
      icon: AppIcons.trash,
      message:
          'سيُحذف تصنيف «${category.name}» من القائمة. '
          'تبقى منتجاته وسجلاتها محفوظة.',
      tone: Tone.critical,
      children: [
        AppButton.danger(
          'تأكيد الحذف',
          height: 50,
          onTap: () {
            categoryStore.remove(category);
            context.back();
          },
        ),
        const Gap(10),
        AppButton.card('إلغاء', height: 50, onTap: context.back),
      ],
    );
  }
}
