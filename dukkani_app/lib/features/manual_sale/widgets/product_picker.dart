import 'package:material_ui/material_ui.dart';

import '../../../core/widgets/kit.dart';
import '../../products/data/category_store.dart';
import '../../../data/shop.dart';

/// Search and categories that stay in place over a scrolling product list.
class ProductPicker extends StatefulWidget {
  const ProductPicker({
    super.key,
    required this.countOf,
    required this.onCount,
    this.onEdit,
    this.trailing,
  });

  final num Function(Product product) countOf;
  final void Function(Product product, num count) onCount;

  /// Opens the price and quantity of an added product.
  final ValueChanged<Product>? onEdit;

  /// Sits beside the list title.
  final Widget? trailing;

  @override
  State<ProductPicker> createState() => _ProductPickerState();
}

class _ProductPickerState extends State<ProductPicker> {
  static const _margin = EdgeInsets.symmetric(horizontal: AppLayout.pageMargin);

  /// Below this height the search scrolls away with the products.
  static const _minFixedHeight = 290.0;

  /// Keeps the typed text when the search moves in or out of the list.
  final _filtersKey = GlobalKey();
  final _search = TextEditingController();
  final _scroll = ScrollController();
  String? _categoryId;

  @override
  void dispose() {
    _search.dispose();
    _scroll.dispose();
    super.dispose();
  }

  void _show({String? categoryId}) {
    setState(() => _categoryId = categoryId);
    if (_scroll.hasClients) _scroll.jumpTo(0);
  }

  Future<void> _scan() async {
    final found = await Navigator.of(context)
        .pushNamed<Object?>('/sale/find-barcode');
    if (found is! String || !mounted) return;
    _search.text = found;
    _show();
  }

  @override
  Widget build(BuildContext context) {
    final query = _search.text.trim();
    final visible = context.shop.findProducts(query, categoryId: _categoryId);
    final filters = KeyedSubtree(key: _filtersKey, child: _filters(context));
    return LayoutBuilder(
      builder: (context, constraints) {
        final fixed = constraints.maxHeight >= _minFixedHeight;
        return Column(
          children: [
            if (fixed) filters,
            Expanded(
              child: ListView(
                controller: _scroll,
                padding: const EdgeInsets.only(bottom: 12),
                keyboardDismissBehavior:
                    ScrollViewKeyboardDismissBehavior.onDrag,
                children: [
                  if (!fixed) filters,
                  if (visible.isEmpty)
                    const BodyText(
                      'لا توجد نتائج مطابقة',
                      center: true,
                      line: 48,
                    ),
                  for (final product in visible)
                    Padding(
                      padding: _margin.copyWith(bottom: 10),
                      child: _ProductTile(
                        product,
                        key: ValueKey(product.id),
                        count: widget.countOf(product),
                        onAdd: () => widget.onCount(
                          product,
                          widget.countOf(product) + 1,
                        ),
                        onRemove: () => widget.onCount(
                          product,
                          widget.countOf(product) - 1,
                        ),
                        onEdit: widget.onEdit == null
                            ? null
                            : () => widget.onEdit!(product),
                      ),
                    ),
                ],
              ),
            ),
          ],
        );
      },
    );
  }

  Widget _filters(BuildContext context) => Column(
    children: [
      Padding(
        padding: _margin.copyWith(top: 12),
        child: SearchField(
          'ابحث عن منتج أو باركود',
          controller: _search,
          onChanged: (_) => _show(categoryId: _categoryId),
          onScan: _scan,
          radius: 16,
          height: 52,
          accentScan: true,
        ),
      ),
      const Gap(16),
      ValueListenableBuilder(
        valueListenable: categoryStore,
        builder: (context, categories, _) => SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          padding: _margin,
          child: Row(
            spacing: 8,
            children: [
              _CategoryChip(
                'الكل',
                selected: _categoryId == null,
                onTap: _show,
              ),
              for (final category in categories)
                _CategoryChip(
                  category.name,
                  selected: category.id == _categoryId,
                  onTap: () => _show(categoryId: category.id),
                ),
            ],
          ),
        ),
      ),
      const Gap(12),
      Padding(
        padding: _margin,
        child: Row(
          children: [
            const Expanded(child: SectionTitle('المنتجات', size: 20, line: 34)),
            ?widget.trailing,
          ],
        ),
      ),
      const Gap(8),
    ],
  );
}

class _CategoryChip extends StatelessWidget {
  const _CategoryChip(this.label, {required this.selected, this.onTap});

  final String label;
  final bool selected;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    return Semantics(
      selected: selected,
      child: TapSurface(
        color: selected ? colors.selected : colors.card,
        radius: 12,
        onTap: onTap,
        child: Container(
          constraints: const BoxConstraints(minWidth: 79),
          padding: const EdgeInsets.symmetric(horizontal: 14),
          child: Text(
            label,
            textAlign: TextAlign.center,
            style: AppText.bold(
              13,
              line: 36,
              color: selected ? colors.onSelected : colors.textPrimary,
            ),
          ),
        ),
      ),
    );
  }
}

class _ProductTile extends StatelessWidget {
  const _ProductTile(
    this.product, {
    super.key,
    required this.count,
    required this.onAdd,
    required this.onRemove,
    this.onEdit,
  });

  final VoidCallback? onEdit;
  final Product product;
  final num count;
  final VoidCallback onAdd;
  final VoidCallback onRemove;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final added = count > 0;
    final name = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          product.name,
          style: AppText.bold(15, line: 26, color: colors.textPrimary),
        ),
        Text(
          '${pounds(product.price)} / ${product.unit}',
          style: AppText.regular(12, line: 24, color: colors.textMuted),
        ),
      ],
    );
    return Container(
      constraints: const BoxConstraints(minHeight: 65),
      padding: const EdgeInsetsDirectional.only(start: 14, end: 8),
      decoration: BoxDecoration(
        color: colors.card,
        borderRadius: BorderRadius.circular(15),
        border: Border.all(color: added ? colors.addedBorder : colors.card),
      ),
      child: Row(
        children: [
          Expanded(
            // An added product opens its price and quantity.
            child: added && onEdit != null
                ? InkWell(onTap: onEdit, child: name)
                : name,
          ),
          if (added) ...[
            AppIconButton(
              AppIcons.minus,
              label: 'إنقاص الكمية',
              kind: AppButtonKind.neutral,
              onTap: onRemove,
            ),
            SizedBox(
              width: 44,
              child: Text(
                money(count),
                textAlign: TextAlign.center,
                style: AppText.bold(19, line: 44, color: colors.textPrimary),
              ),
            ),
            AppIconButton(
              AppIcons.plus,
              label: 'زيادة الكمية',
              kind: AppButtonKind.soft,
              onTap: onAdd,
            ),
          ] else
            AppIconButton(
              AppIcons.plus,
              label: 'إضافة ${product.name}',
              kind: AppButtonKind.primary,
              onTap: onAdd,
            ),
        ],
      ),
    );
  }
}
