import 'package:material_ui/material_ui.dart';

import '../../../core/widgets/kit.dart';
import '../sample_sheet.dart';

/// أخطاء الاستيراد (90.104).
class ImportErrorsScreen extends StatelessWidget {
  const ImportErrorsScreen({super.key});

  @override
  Widget build(BuildContext context) => AppPage(
    title: 'أخطاء الاستيراد',
    children: [
      SummaryCard(
        SummaryData(
          'الصفوف المرفوضة',
          '${rejectedRows.length}',
          'لن تستورد الصفوف غير الصالحة',
        ),
        tone: Tone.caution,
      ),
      const Gap(12),
      RowList(
        [
          for (final row in rejectedRows)
            RowData('الصف ${row.row}', subtitle: row.problem),
        ],
        height: 72,
        gap: 10,
      ),
      const Gap(10),
      AppButton.card(
        'تصدير قائمة الأخطاء',
        onTap: () => showLater(context, 'التصدير'),
      ),
    ],
  );
}
