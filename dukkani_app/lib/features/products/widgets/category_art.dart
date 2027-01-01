import 'package:material_ui/material_ui.dart';

import '../../../core/widgets/kit.dart';

/// Ready-made categories with their illustration.
enum ShopCategory {
  food('الأغذية', AppArt.food, Color(0xFFFFF2D3)),
  drinks('المشروبات', AppArt.drinks, Color(0xFFF5EEDC)),
  dairy('الألبان', AppArt.dairy, Color(0xFFF5ECD6)),
  sweets('الحلويات', AppArt.sweets, Color(0xFFF6E8E2)),
  cleaning('المنظفات', AppArt.cleaning, Color(0xFFE9EEE5)),
  produce('الخضار والفواكه', AppArt.produce, Color(0xFFECF0DF)),
  frozen('المجمدات', AppArt.frozen, Color(0xFFE6EEEA)),
  personalCare('العناية الشخصية', AppArt.personalCare, Color(0xFFF2E8E0));

  const ShopCategory(this.label, this.art, this.surface);

  final String label;
  final AppArt art;

  /// Background made for the illustration. The same in both modes.
  final Color surface;
}

/// Illustration of a category. Everything scales with [width].
class CategoryArt extends StatelessWidget {
  const CategoryArt(this.category, {super.key, this.width = 88});

  final ShopCategory category;
  final double width;

  @override
  Widget build(BuildContext context) => Container(
    width: width,
    height: width * 65 / 88,
    alignment: Alignment.center,
    decoration: BoxDecoration(
      color: category.surface,
      borderRadius: BorderRadius.circular(width * 12 / 88),
    ),
    child: AppArtwork(
      category.art,
      width: width * 62 / 88,
      height: width * 58 / 88,
    ),
  );
}

/// White card with a picture, a name and a count.
class CategoryCard extends StatelessWidget {
  const CategoryCard({
    super.key,
    required this.picture,
    required this.name,
    required this.count,
    this.onTap,
  });

  final Widget picture;
  final String name;
  final String count;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    return TapSurface(
      color: colors.card,
      radius: 18,
      onTap: onTap,
      child: Container(
        constraints: const BoxConstraints(minHeight: 134),
        padding: const EdgeInsets.fromLTRB(4, 10, 4, 8),
        child: Column(
          children: [
            picture,
            const SizedBox(height: 5),
            FittedBox(
              fit: BoxFit.scaleDown,
              child: Text(
                name,
                style: AppText.bold(13, line: 23, color: colors.textPrimary),
              ),
            ),
            Text(
              count,
              style: AppText.medium(11, line: 18, color: colors.textMuted),
            ),
          ],
        ),
      ),
    );
  }
}
