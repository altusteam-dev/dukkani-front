import 'package:material_ui/material_ui.dart';

import '../../../core/widgets/kit.dart';
import '../../../data/shop.dart';
import '../widgets/count_lines.dart';

/// تفاصيل جرد المنتجات (09.46).
class ProductCountDetailsScreen extends StatelessWidget {
  const ProductCountDetailsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final count = context.shop.productCount;
    final done = count.done.toList();
    int having(bool Function(num difference) test) =>
        done.where((line) => test(line.difference)).length;
    void correct(CountLine line) =>
        context.go('/inventory/products-correct', arguments: line);
    return AppPage(
      title: 'تفاصيل جرد المنتجات',
      action: AppButton(
        'تصحيح الجرد',
        enabled: done.isNotEmpty,
        onTap: () => correct(
          done.firstWhere(
            (line) => line.difference != 0,
            orElse: () => done.first,
          ),
        ),
      ),
      children: [
        SummaryCard(
          SummaryData(
            count.title,
            counted(done.length, 'منتج', 'منتجات'),
            'جلسة ${count.id} · معتمدة',
          ),
          icon: AppIcons.inventory,
        ),
        const Gap(12),
        RowList([
          RowData('المنتجات المطابقة', value: '${having((n) => n == 0)}'),
          RowData('منتجات ناقصة', value: '${having((n) => n < 0)}'),
          RowData('منتجات زائدة', value: '${having((n) => n > 0)}'),
        ]),
        const Gap(8),
        const SectionTitle('فروق الجرد', line: 34, bold: true),
        const Gap(6),
        CountLines([
          for (final line in done)
            if (line.difference != 0) line,
        ], onPick: correct),
      ],
    );
  }
}
