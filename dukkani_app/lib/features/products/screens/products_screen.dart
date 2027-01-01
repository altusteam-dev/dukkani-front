import 'package:material_ui/material_ui.dart';

import '../../../core/widgets/kit.dart';
import '../data/category_store.dart';
import '../widgets/category_art.dart';
import '../widgets/category_picture.dart';
import '../../../data/shop.dart';
import '../widgets/product_row.dart';

/// المنتجات (04.07).
class ProductsScreen extends StatefulWidget {
  const ProductsScreen({super.key});

  @override
  State<ProductsScreen> createState() => _ProductsScreenState();
}

class _ProductsScreenState extends State<ProductsScreen> {
  String _query = '';

  static const _columns = 3;

  @override
  Widget build(BuildContext context) {
    final shop = context.shop;
    final searching = _query.trim().isNotEmpty;
    final results = searching ? shop.findProducts(_query) : const <Product>[];
    final cards = [
      for (final category in categoryStore.value)
        CategoryCard(
          picture: CategoryPicture(category),
          name: category.name,
          count: shop.countLabel(category.id),
          onTap: () => context.go('/products/category', arguments: category),
        ),
      const _NewCategoryCard(),
    ];
    return AppScaffold(
      tab: AppTab.products,
      body: Column(
        children: [
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: AppLayout.pageMargin),
            child: TabHeader(
              'المنتجـات',
              size: 34,
              action: CompactButton(
                'إضافة منتج',
                icon: AppIcons.plus,
                iconSize: 17,
                height: 44,
                bold: true,
                to: '/products/add',
              ),
            ),
          ),
          Expanded(
            child: ListView(
              padding: EdgeInsets.fromLTRB(
                AppLayout.pageMargin,
                16,
                AppLayout.pageMargin,
                AppBottomNav.height + AppBottomNav.bottomGap(context) + 24,
              ),
              children: [
                SearchField(
                  bordered: true,
                  'ابحث عن منتج',
                  scanTo: '/sale/lookup',
                  radius: 16,
                  height: 52,
                  accentScan: true,
                  onChanged: (text) => setState(() => _query = text),
                ),
                const Gap(16),
                if (searching) ...[
                  SectionTitle(
                    'نتائج البحث',
                    size: 20,
                    line: 34,
                    trailing: counted(results.length, 'منتج', 'منتجات'),
                  ),
                  const Gap(8),
                  if (results.isEmpty)
                    const StateMessage(
                      icon: AppIcons.search,
                      title: 'لم نجد نتائج',
                      message: 'جرّب اسماً آخر أو امسح الباركود.',
                    ),
                  for (final product in results) ...[
                    ProductRow(product),
                    const Gap(8),
                  ],
                ] else ...[
                  Row(
                    spacing: 12,
                    children: [
                      Expanded(
                        child: _StockShortcut(
                          count: '${shop.lowProducts.length}',
                          label: 'نواقص المحل',
                          to: '/stock/low',
                          accent: true,
                        ),
                      ),
                      Expanded(
                        child: _StockShortcut(
                          count: '${shop.outProducts.length}',
                          label: 'منتجات نافدة',
                          to: '/stock/out',
                        ),
                      ),
                    ],
                  ),
                  const Gap(20),
                  const _CategoriesHeader(),
                  const Gap(10),
                  for (var i = 0; i < cards.length; i += _columns) ...[
                    if (i > 0) const Gap(10),
                    Row(
                      spacing: 9,
                      children: [
                        for (var j = i; j < i + _columns; j++)
                          Expanded(
                            child: j < cards.length
                                ? cards[j]
                                : const SizedBox(),
                          ),
                      ],
                    ),
                  ],
                  const Gap(22),
                  const SectionTitle('إدارة المنتجات', size: 20, line: 34),
                  const Gap(8),
                  const RowList([
                    RowData('استيراد المنتجات من Excel', to: '/import'),
                    RowData('المنتجات المؤرشفة', to: '/products/archived'),
                    RowData('سلة المحذوفات', to: '/products/trash'),
                  ]),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _CategoriesHeader extends StatelessWidget {
  const _CategoriesHeader();

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    return Row(
      children: [
        Expanded(
          child: Text(
            'التصنيفـات',
            style: AppText.black(25, line: 40, color: colors.textPrimary),
          ),
        ),
        InkWell(
          borderRadius: BorderRadius.circular(10),
          onTap: () => context.go('/products/categories'),
          child: SizedBox(
            height: 44,
            child: Row(
              spacing: 4,
              children: [
                Text(
                  'إدارة التصنيفات',
                  style: AppText.medium(12, line: 23, color: colors.textMuted),
                ),
                AppIcon(
                  AppIcons.chevronLeft,
                  size: 14,
                  color: colors.textMuted,
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

class _StockShortcut extends StatelessWidget {
  const _StockShortcut({
    required this.count,
    required this.label,
    required this.to,
    this.accent = false,
  });

  final String count;
  final String label;
  final String to;
  final bool accent;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    return TapSurface(
      color: colors.card,
      radius: 18,
      onTap: () => context.go(to),
      child: SizedBox(
        height: 90,
        child: Row(
          children: [
            Container(
              width: 34,
              height: double.infinity,
              alignment: Alignment.center,
              color: accent ? colors.brandSoft : colors.neutral,
              child: AppIcon(AppIcons.box, size: 20, color: colors.icon),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: FittedBox(
                fit: BoxFit.scaleDown,
                alignment: AlignmentDirectional.centerStart,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      count,
                      style: AppText.bold(
                        24,
                        line: 30,
                        color: colors.textPrimary,
                      ),
                    ),
                    Text(
                      label,
                      style: AppText.bold(
                        12,
                        line: 22,
                        color: colors.textSecondary,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            AppIcon(AppIcons.chevronLeft, size: 15, color: colors.icon),
            const SizedBox(width: 11),
          ],
        ),
      ),
    );
  }
}

class _NewCategoryCard extends StatelessWidget {
  const _NewCategoryCard();

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    return CustomPaint(
      painter: DashedBorderPainter(color: colors.sheetHandle, radius: 18),
      child: TapSurface(
        color: Colors.transparent,
        radius: 18,
        onTap: () => context.go('/products/categories/add'),
        child: SizedBox(
          height: 134,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const IconTile(AppIcons.plus, size: 38, radius: 12),
              const SizedBox(height: 8),
              Text(
                'تصنيف جديد',
                style: AppText.bold(13, line: 23, color: colors.textPrimary),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
