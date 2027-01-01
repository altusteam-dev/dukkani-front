import 'package:material_ui/material_ui.dart';

import '../../../core/widgets/kit.dart';
import '../data/category_store.dart';
import '../models/category_data.dart';
import '../widgets/category_art.dart';
import '../widgets/category_picture.dart';
import '../../../data/shop.dart';

/// تعديل التصنيف (04.12).
class EditCategoryScreen extends StatefulWidget {
  const EditCategoryScreen({super.key});

  @override
  State<EditCategoryScreen> createState() => _EditCategoryScreenState();
}

class _EditCategoryScreenState extends State<EditCategoryScreen> {
  late final _category = CategoryStore.of(context);
  late String _name = _category.name;
  late ShopCategory? _art = _category.art;
  late CategoryIcon _icon = _category.icon;

  void _save() {
    categoryStore.update(
      _category.edited(name: _name.trim(), art: _art, icon: _icon),
    );
    context.go('/products/categories');
  }

  Future<void> _pickPicture() => showAppSheet<void>(
    context,
    'category-picture',
    (context) => _PictureSheet(
      art: _art,
      icon: _icon,
      onChanged: (art, icon) => setState(() {
        _art = art;
        _icon = icon;
      }),
    ),
  );

  @override
  Widget build(BuildContext context) => AppPage(
    title: 'تعديل التصنيف',
    action: AppButton(
      'حفظ التعديل',
      enabled: _name.trim().isNotEmpty,
      onTap: _save,
    ),
    children: [
      AppField(
        label: 'اسم التصنيف',
        value: _category.name,
        onChanged: (text) => setState(() => _name = text),
      ),
      const Gap(12),
      AppField.picker(
        label: 'الأيقونة',
        value: _art == null ? 'أيقونة تصنيف' : 'رسمة ${_art!.label}',
        onTap: _pickPicture,
      ),
      const Gap(12),
      ListRow(
        RowData(
          'عدد المنتجات',
          value: '${context.shop.productsIn(_category.id).length}',
        ),
        height: 54,
      ),
    ],
  );
}

class _PictureSheet extends StatelessWidget {
  const _PictureSheet({
    required this.art,
    required this.icon,
    required this.onChanged,
  });

  final ShopCategory? art;
  final CategoryIcon icon;
  final void Function(ShopCategory? art, CategoryIcon icon) onChanged;

  @override
  Widget build(BuildContext context) => AppSheet(
    title: 'أيقونة التصنيف',
    children: [
      CategoryPicturePicker(
        art: art,
        icon: icon,
        onChanged: (art, icon) {
          onChanged(art, icon);
          context.back();
        },
      ),
    ],
  );
}
