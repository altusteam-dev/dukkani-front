import 'package:material_ui/material_ui.dart';

import '../../../core/widgets/kit.dart';
import '../models/product_filter.dart';

/// Returns the chosen filter, or null when the sheet is closed.
/// Leave [categories] empty inside a single category.
Future<ProductFilter?> showProductFilter(
  BuildContext context, {
  required ProductFilter current,
  required List<StockLevel> levels,
  List<String> categories = const [],
}) => showAppSheet(
  context,
  'product-filter',
  (_) => _FilterSheet(current, levels, categories),
);

/// Returns the chosen order, or null when the sheet is closed.
Future<ProductSort?> showProductSort(
  BuildContext context, {
  required ProductSort current,
  required List<ProductSort> options,
}) => showAppSheet(
  context,
  'product-sort',
  (context) => AppSheet(
    title: 'ترتيب المنتجات',
    children: [
      for (final option in options) ...[
        ChoiceOption(
          option.label,
          selected: option == current,
          height: 48,
          onTap: () => Navigator.of(context).pop(option),
        ),
        const Gap(10),
      ],
    ],
  ),
);

class _FilterSheet extends StatefulWidget {
  const _FilterSheet(this.current, this.levels, this.categories);

  final ProductFilter current;
  final List<StockLevel> levels;
  final List<String> categories;

  @override
  State<_FilterSheet> createState() => _FilterSheetState();
}

class _FilterSheetState extends State<_FilterSheet> {
  late String? _category = widget.current.category;
  late StockLevel _level = widget.current.level;

  @override
  Widget build(BuildContext context) {
    final categories = [null, ...widget.categories];
    return AppSheet(
      title: 'تصفية المنتجات',
      action: AppButton(
        'عرض النتائج',
        onTap: () =>
            Navigator.of(context)
                .pop(ProductFilter(category: _category, level: _level)),
      ),
      children: [
        if (widget.categories.isNotEmpty) ...[
          const FieldLabel('التصنيف', line: 28),
          const Gap(6),
          _Options(
            labels: [for (final name in categories) name ?? 'الكل'],
            selected: categories.indexOf(_category),
            onSelected: (i) => setState(() => _category = categories[i]),
          ),
          const Gap(12),
        ],
        const FieldLabel('حالة المخزون', line: 28),
        const Gap(6),
        _Options(
          labels: [for (final level in widget.levels) level.label],
          selected: widget.levels.indexOf(_level),
          onSelected: (i) => setState(() => _level = widget.levels[i]),
        ),
        const Gap(12),
        AppButton.card(
          'إعادة ضبط الفلاتر',
          onTap: () => setState(() {
            _category = null;
            _level = StockLevel.all;
          }),
        ),
      ],
    );
  }
}

class _Options extends StatelessWidget {
  const _Options({
    required this.labels,
    required this.selected,
    required this.onSelected,
  });

  final List<String> labels;
  final int selected;
  final ValueChanged<int> onSelected;

  @override
  Widget build(BuildContext context) => LayoutBuilder(
    builder: (context, constraints) {
      const gap = 6.0;
      final width = (constraints.maxWidth - 2 * gap) / 3;
      return Wrap(
        spacing: gap,
        runSpacing: gap,
        children: [
          for (final (i, label) in labels.indexed)
            SizedBox(
              // Rounding must not push the third option to the next line.
              width: width - .01,
              child: ChoiceOption(
                label,
                selected: i == selected,
                onTap: () => onSelected(i),
              ),
            ),
        ],
      );
    },
  );
}
