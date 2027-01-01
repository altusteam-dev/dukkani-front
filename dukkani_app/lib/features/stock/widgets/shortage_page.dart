import 'package:material_ui/material_ui.dart';

import '../../../core/widgets/kit.dart';
import '../../products/models/product_filter.dart';
import '../../products/widgets/product_filter_sheets.dart';
import '../../products/widgets/product_row.dart';
import '../../../data/shop.dart';
import '../../products/data/category_store.dart';

/// Layout shared by low stock and out of stock.
class ShortagePage extends StatefulWidget {
  const ShortagePage({
    super.key,
    required this.title,
    required this.summaryLabel,
    required this.listTitle,
    required this.products,
    required this.levels,
    this.accent = false,
  });

  final String title;
  final String summaryLabel;
  final String listTitle;
  final List<Product> products;

  /// Stock levels offered by the filter.
  final List<StockLevel> levels;

  /// Yellow summary instead of the neutral one.
  final bool accent;

  @override
  State<ShortagePage> createState() => _ShortagePageState();
}

class _ShortagePageState extends State<ShortagePage> {
  String _query = '';
  ProductSort _sort = ProductSort.priority;
  ProductFilter _filter = const ProductFilter();

  Future<void> _pickSort() async {
    final sort = await showProductSort(
      context,
      current: _sort,
      options: const [
        ProductSort.priority,
        ProductSort.category,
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
      levels: widget.levels,
      categories: {
        for (final p in widget.products) categoryStore.nameOf(p.categoryId),
      }.toList(),
    );
    if (filter != null && mounted) setState(() => _filter = filter);
  }

  @override
  Widget build(BuildContext context) {
    final products = _sort.apply(
      widget.products.where(
        (p) => found(_query, [p.name, p.barcode]) && _filter.matches(p),
      ),
    );
    final grouped = _sort == ProductSort.category;
    final colors = context.colors;
    return AppPage(
      title: widget.title,
      titleSize: 28,
      gap: 12,
      children: [
        SearchField(
          'ابحث عن منتج',
          radius: 16,
          onChanged: (text) => setState(() => _query = text),
          onFilter: _pickFilter,
          filtered: _filter.isOn,
        ),
        const Gap(16),
        FigureCard(
          icon: AppIcons.box,
          label: widget.summaryLabel,
          value: '${widget.products.length}',
          valueSize: 34,
          caption: 'صنف يحتاج للتزويد',
          color: widget.accent ? colors.brandSoft : colors.neutral,
        ),
        const Gap(16),
        Row(
          children: [
            Expanded(child: SectionTitle(widget.listTitle, size: 20, line: 30)),
            InkWell(
              borderRadius: BorderRadius.circular(8),
              onTap: _pickSort,
              child: Row(
                spacing: 4,
                children: [
                  Text(
                    _sort.label,
                    style: AppText.regular(
                      12,
                      line: 30,
                      color: colors.textMuted,
                    ),
                  ),
                  AppIcon(AppIcons.down, size: 15, color: colors.textMuted),
                ],
              ),
            ),
          ],
        ),
        const Gap(4),
        if (products.isEmpty)
          const BodyText('لا توجد نتائج مطابقة', center: true, line: 48),
        for (final (i, product) in products.indexed) ...[
          if (grouped &&
              (i == 0 || products[i - 1].categoryId != product.categoryId))
            SectionTitle(
              categoryStore.nameOf(product.categoryId),
              size: 15,
              line: 32,
            ),
          ProductRow(
            product,
            detail:
                '${categoryStore.nameOf(product.categoryId)} · '
                'الحد الأدنى: ${money(product.minimum)}',
            height: 67,
            tile: 42,
            detailSize: 11,
            arrow: false,
          ),
          const Gap(8),
        ],
      ],
    );
  }
}
