import 'package:material_ui/material_ui.dart';

import '../../../core/widgets/kit.dart';
import '../data/category_store.dart';
import '../models/product_filter.dart';
import '../widgets/product_filter_sheets.dart';
import '../widgets/product_row.dart';
import '../../../data/shop.dart';

/// منتجات تصنيف واحد (04.09).
class CategoryScreen extends StatefulWidget {
  const CategoryScreen({super.key});

  @override
  State<CategoryScreen> createState() => _CategoryScreenState();
}

class _CategoryScreenState extends State<CategoryScreen> {
  String _query = '';
  ProductSort _sort = ProductSort.newest;
  ProductFilter _filter = const ProductFilter();

  Future<void> _pickSort() async {
    final sort = await showProductSort(
      context,
      current: _sort,
      options: const [
        ProductSort.newest,
        ProductSort.lowest,
        ProductSort.highest,
        ProductSort.name,
      ],
    );
    if (sort != null && mounted) setState(() => _sort = sort);
  }

  Future<void> _pickFilter() async {
    final filter = await showProductFilter(
      context,
      current: _filter,
      levels: const [
        StockLevel.all,
        StockLevel.available,
        StockLevel.low,
        StockLevel.out,
      ],
    );
    if (filter != null && mounted) setState(() => _filter = filter);
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final category = CategoryStore.of(context);
    final shop = context.shop;
    final products = _sort.apply(
      shop.findProducts(_query, categoryId: category.id).where(_filter.matches),
    );
    return AppPage(
      title: category.name,
      titleSize: 28,
      trailing: const CompactButton(
        'إضافة منتج',
        icon: AppIcons.plus,
        iconSize: 17,
        height: 44,
        bold: true,
        to: '/products/add',
      ),
      children: [
        SearchField(
          'ابحث داخل التصنيف',
          bordered: true,
          scanTo: '/sale/lookup',
          radius: 16,
          height: 52,
          accentScan: true,
          onChanged: (text) => setState(() => _query = text),
        ),
        const Gap(14),
        Row(
          spacing: 8,
          children: [
            Expanded(
              child: SectionTitle(
                shop.countLabel(category.id),
                size: 20,
                line: 36,
              ),
            ),
            FilterButton(
              _sort.label,
              icon: AppIcons.down,
              iconSize: 14,
              width: 106,
              iconLast: true,
              height: 36,
              onTap: _pickSort,
            ),
            Tooltip(
              message: 'تصفية المنتجات',
              child: TapSurface(
                color: _filter.isOn ? colors.brandSoft : colors.card,
                radius: 11,
                onTap: _pickFilter,
                child: SizedBox(
                  width: 44,
                  height: 36,
                  child: Center(
                    child: AppIcon(
                      AppIcons.filter,
                      size: 20,
                      color: colors.icon,
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
        const Gap(14),
        if (shop.productsIn(category.id).isEmpty) ...[
          const Gap(40),
          const StateMessage(
            icon: AppIcons.box,
            title: 'لا توجد منتجات بعد',
            message: 'أضف أول منتج إلى هذا التصنيف.',
          ),
        ] else if (products.isEmpty)
          const BodyText('لا توجد نتائج مطابقة', center: true, line: 48),
        for (final product in products) ...[ProductRow(product), const Gap(8)],
      ],
    );
  }
}
