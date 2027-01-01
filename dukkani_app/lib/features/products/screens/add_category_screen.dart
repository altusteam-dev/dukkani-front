import 'package:material_ui/material_ui.dart';

import '../../../core/widgets/kit.dart';
import '../data/category_store.dart';
import '../models/category_data.dart';
import '../widgets/category_art.dart';
import '../widgets/category_picture.dart';

/// تصنيف جديد (04.11).
class AddCategoryScreen extends StatefulWidget {
  const AddCategoryScreen({super.key});

  @override
  State<AddCategoryScreen> createState() => _AddCategoryScreenState();
}

class _AddCategoryScreenState extends State<AddCategoryScreen> {
  final _id = 'own-${DateTime.now().microsecondsSinceEpoch}';
  String _name = '';
  CategoryIcon _icon = CategoryIcon.tag;
  ShopCategory? _art;

  @override
  Widget build(BuildContext context) {
    final name = _name.trim();
    final hasName = name.isNotEmpty;
    final category = CategoryData(id: _id, name: name, art: _art, icon: _icon);
    return AppPage(
      title: 'تصنيف جديد',
      gap: 30,
      action: AppButton(
        'حفظ التصنيف',
        enabled: hasName,
        onTap: () {
          categoryStore.add(category);
          context.back();
        },
      ),
      children: [
        Center(
          child: SizedBox(
            width: 108,
            child: CategoryCard(
              picture: CategoryPicture(category),
              name: hasName ? _name : 'تصنيف جديد',
              count: '0 منتج',
            ),
          ),
        ),
        const Gap(8),
        const BodyText('معاينة التصنيف', size: 12, line: 28, center: true),
        const Gap(12),
        const SectionTitle('اسم التصنيف', size: 16, bold: true),
        const Gap(4),
        AppField(
          bordered: true,
          hint: 'مثال: مستلزمات المطبخ',
          height: 54,
          onChanged: (value) => setState(() => _name = value),
        ),
        const Gap(19),
        const SectionTitle(
          'أيقونة التصنيف',
          size: 16,
          bold: true,
          trailing: 'اختياري',
        ),
        const Gap(11),
        CategoryPicturePicker(
          art: _art,
          icon: _icon,
          onChanged: (art, icon) => setState(() {
            _art = art;
            _icon = icon;
          }),
        ),
      ],
    );
  }
}
