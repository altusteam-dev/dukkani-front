import 'package:material_ui/material_ui.dart';

import '../../../core/widgets/kit.dart';
import '../../../data/shop.dart';
import '../widgets/count_lines.dart';

/// تم اعتماد الجرد (09.42).
class ProductCountDoneScreen extends StatelessWidget {
  const ProductCountDoneScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final done = context.shop.productCount.done.toList();
    String having(bool Function(num difference) test) =>
        countOf(done.where((line) => test(line.difference)).length);
    return AppPage(
      title: 'تم اعتماد الجرد',
      action: const AppButton('عرض سجل الجرد', to: '/inventory/products-log'),
      children: [
        SummaryCard(
          SummaryData(
            'جرد المنتجات',
            'تم الاعتماد',
            '${countOf(done.length)} ضمن الجرد',
          ),
          icon: AppIcons.inventory,
          tone: Tone.positive,
        ),
        const Gap(12),
        RowList([
          RowData('مطابق', value: having((n) => n == 0)),
          RowData('نقص', value: having((n) => n < 0)),
          RowData('زيادة', value: having((n) => n > 0)),
        ]),
        const Gap(8),
        const InfoNote(
          'تم تسجيل التسويات مرة واحدة، دون تغيير المنتجات غير المعدودة.',
          minHeight: 64,
        ),
      ],
    );
  }
}
