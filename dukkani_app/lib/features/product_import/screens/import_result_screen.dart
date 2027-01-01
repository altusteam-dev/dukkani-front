import 'package:material_ui/material_ui.dart';

import '../../../core/widgets/kit.dart';
import '../../../data/shop.dart';
import '../sample_sheet.dart';

/// نتيجة الاستيراد (90.106).
class ImportResultScreen extends StatelessWidget {
  const ImportResultScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final result =
        shop.opened<ImportResult>() ??
        ImportResult(rejected: rejectedRows.length);
    return AppPage(
      title: 'نتيجة الاستيراد',
      gap: 40,
      action: AppButton('عرض المنتجات', to: '/products'),
      children: [
        ResultIcon(AppIcons.check),
        const Gap(16),
        Text(
          'اكتمل الاستيراد',
          textAlign: TextAlign.center,
          style: AppText.black(23, line: 46, color: context.colors.textPrimary),
        ),
        SizedBox(
          height: 30,
          child: Center(
            child: BodyText('products.xlsx', size: 13, center: true),
          ),
        ),
        const Gap(14),
        RowList(
          [
            RowData('منتجات مضافة', value: '${result.added}'),
            RowData('منتجات محدثة', value: '${result.updated}'),
            RowData('صفوف مرفوضة', value: '${result.rejected}'),
          ],
          height: 54,
          gap: 10,
        ),
        const Gap(10),
        AppButton.card('عرض الأخطاء', to: '/import/errors'),
      ],
    );
  }
}
