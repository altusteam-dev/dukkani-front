import 'package:material_ui/material_ui.dart';

import '../../../core/widgets/kit.dart';
import '../../../data/shop.dart';

/// تفاصيل النسخة الاحتياطية (09.59).
class BackupDetailsScreen extends StatelessWidget {
  const BackupDetailsScreen({super.key});

  Future<void> _export(
    VoidCallback start,
    BuildContext context,
    Backup backup,
  ) async {
    start();
    await Future<void>.delayed(const Duration(milliseconds: 1000));
    if (context.mounted) {
      showNote(
        context,
        'تصدير ${backup.fileName}: تجربة للواجهة، والملف يُحفظ بعد الربط',
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final backup = context.shop.backup;
    if (backup == null) {
      return const AppPage(
        title: 'تفاصيل النسخة الاحتياطية',
        titleSize: 23,
        children: [BodyText('لا توجد نسخ محفوظة', center: true, line: 48)],
      );
    }
    return AppPage(
      title: 'تفاصيل النسخة الاحتياطية',
      titleSize: 23,
      action: BusyButton(
        'تصدير النسخة',
        busy: 'جارٍ التصدير…',
        enabled: !backup.failed,
        onTap: (start) => _export(start, context, backup),
      ),
      children: [
        SummaryCard(
          SummaryData(
            backup.failed ? 'فشل النسخ' : 'نسخة محفوظة',
            backup.size,
            '${backup.time.numeric} · ${backup.time.clock24}',
          ),
          tone: backup.failed ? Tone.critical : Tone.positive,
        ),
        const Gap(12),
        RowList(
          [
            RowData('اسم الملف', value: backup.fileName),
            RowData('نوع النسخ', value: backup.kind),
            RowData('حالة الملف', value: backup.failed ? 'غير مكتمل' : 'صالح'),
          ],
          height: 54,
          gap: 10,
        ),
        const Gap(10),
        const InfoNote(
          'احفظ نسخة خارج الهاتف لتجنب فقد البيانات عند تعطل الجهاز.',
          minHeight: 66,
        ),
      ],
    );
  }
}
