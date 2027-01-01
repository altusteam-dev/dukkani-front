import 'package:material_ui/material_ui.dart';

import '../../../core/widgets/kit.dart';
import '../models/category_data.dart';
import 'category_art.dart';

/// Illustration or icon of a category, whichever it has.
class CategoryPicture extends StatelessWidget {
  const CategoryPicture(this.category, {super.key, this.width = 88});

  final CategoryData category;
  final double width;

  @override
  Widget build(BuildContext context) {
    final art = category.art;
    if (art != null) return CategoryArt(art, width: width);
    final colors = context.colors;
    return Container(
      width: width,
      height: width * 65 / 88,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: colors.neutral,
        borderRadius: BorderRadius.circular(width * 12 / 88),
      ),
      child: AppIcon(
        category.icon.icon,
        size: width * 40 / 88,
        color: colors.icon,
      ),
    );
  }
}

/// Icons and ready-made illustrations to choose from.
class CategoryPicturePicker extends StatelessWidget {
  const CategoryPicturePicker({
    super.key,
    required this.art,
    required this.icon,
    required this.onChanged,
  });

  final ShopCategory? art;
  final CategoryIcon icon;
  final void Function(ShopCategory? art, CategoryIcon icon) onChanged;

  /// Icons sit on light surfaces in both modes.
  static const _iconInk = Color(0xFF8B7951);

  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.stretch,
    children: [
      for (var row = 0; row < CategoryIcon.values.length; row += 4) ...[
        if (row > 0) const Gap(10),
        Row(
          spacing: 10,
          children: [
            for (var i = row; i < row + 4; i++)
              Expanded(
                child: _PictureOption(
                  selected: art == null && i == icon.index,
                  onTap: () => onChanged(null, CategoryIcon.values[i]),
                  child: IconTile(
                    CategoryIcon.values[i].icon,
                    size: 50,
                    iconSize: 30,
                    radius: 12,
                    color: CategoryIcon.values[i].surface,
                    iconColor: _iconInk,
                  ),
                ),
              ),
          ],
        ),
      ],
      const Gap(12),
      const SectionTitle('الرسومات الجاهزة', size: 15, line: 30, bold: true),
      const Gap(6),
      SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: Row(
          spacing: 10,
          children: [
            for (final category in ShopCategory.values)
              Semantics(
                label: category.label,
                child: SizedBox(
                  width: 78,
                  child: _PictureOption(
                    selected: category == art,
                    onTap: () => onChanged(category, icon),
                    child: CategoryArt(category, width: 66),
                  ),
                ),
              ),
          ],
        ),
      ),
    ],
  );
}

class _PictureOption extends StatelessWidget {
  const _PictureOption({
    required this.selected,
    required this.onTap,
    required this.child,
  });

  final bool selected;
  final VoidCallback onTap;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    return Semantics(
      selected: selected,
      child: TapSurface(
        color: colors.card,
        radius: 14,
        borderColor: selected ? colors.brand : null,
        onTap: onTap,
        child: SizedBox(
          height: 73,
          child: Stack(
            alignment: Alignment.center,
            children: [
              child,
              if (selected)
                Positioned(
                  left: 4,
                  top: 4,
                  child: IconTile(
                    AppIcons.check,
                    size: 18,
                    iconSize: 12,
                    radius: 9,
                    color: colors.brand,
                    iconColor: colors.onBrand,
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
