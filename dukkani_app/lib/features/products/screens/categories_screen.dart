import 'package:material_ui/material_ui.dart';

import '../../../core/widgets/kit.dart';
import '../data/category_store.dart';
import '../models/category_data.dart';
import '../widgets/category_picture.dart';
import '../../../data/shop.dart';

/// إدارة التصنيفات (04.08).
class CategoriesScreen extends StatefulWidget {
  const CategoriesScreen({super.key});

  @override
  State<CategoriesScreen> createState() => _CategoriesScreenState();
}

class _CategoriesScreenState extends State<CategoriesScreen> {
  String _query = '';

  @override
  Widget build(BuildContext context) => ValueListenableBuilder(
    valueListenable: categoryStore,
    builder: (context, all, _) {
      final matches = all.where((c) => found(_query, [c.name])).toList();
      final own = matches.where((c) => !c.readyMade);
      final ready = matches.where((c) => c.readyMade);
      return AppPage(
        title: 'إدارة التصنيفات',
        children: [
          SearchField(
            'ابحث عن تصنيف',
            bordered: true,
            onChanged: (text) => setState(() => _query = text),
          ),
          const Gap(12),
          const Row(
            children: [
              Expanded(child: SectionTitle('تصنيفاتك', size: 20, line: 36)),
              CompactButton(
                'تصنيف جديد',
                icon: AppIcons.plus,
                iconSize: 18,
                height: 36,
                bold: true,
                to: '/products/categories/add',
              ),
            ],
          ),
          const Gap(10),
          for (final category in own) ...[_CategoryRow(category), const Gap(8)],
          const Gap(6),
          if (ready.isNotEmpty)
            SectionTitle(
              'التصنيفات الجاهزة',
              size: 20,
              line: 36,
              trailing: '${ready.length} تصنيفات',
            ),
          const Gap(8),
          for (final category in ready) ...[
            _CategoryRow(category),
            const Gap(8),
          ],
        ],
      );
    },
  );
}

class _CategoryRow extends StatelessWidget {
  const _CategoryRow(this.category);

  final CategoryData category;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    return TapSurface(
      color: colors.card,
      radius: 14,
      onTap: () => context.go('/products/category', arguments: category),
      child: Container(
        constraints: const BoxConstraints(minHeight: 64),
        padding: const EdgeInsetsDirectional.only(start: 12, end: 8),
        child: Row(
          children: [
            SizedBox(width: 52, child: CategoryPicture(category, width: 52)),
            const SizedBox(width: 8),
            Expanded(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    category.name,
                    style: AppText.bold(
                      16,
                      line: 28,
                      color: colors.textPrimary,
                    ),
                  ),
                  Text(
                    context.shop.countLabel(category.id),
                    style: AppText.medium(
                      12,
                      line: 22,
                      color: colors.textMuted,
                    ),
                  ),
                ],
              ),
            ),
            AppIconButton(
              AppIcons.more,
              label: 'خيارات ${category.name}',
              onTap: () => context.go(
                '/products/categories/options',
                arguments: category,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
