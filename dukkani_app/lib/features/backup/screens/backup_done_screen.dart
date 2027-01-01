import 'package:material_ui/material_ui.dart';

import '../../../core/widgets/kit.dart';
import '../../../data/shop.dart';

/// نجح النسخ الاحتياطي (09.49).
class BackupDoneScreen extends StatelessWidget {
  const BackupDoneScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final backup = context.shop.backup;
    return AppPage(
      title: 'نجح النسخ الاحتياطي',
      action: AppButton('تصدير النسخة', to: '/backup/details'),
      children: [
        SummaryCard(
          SummaryData(
            'حالة النسخ',
            'تم الحفظ',
            backup == null
                ? null
                : '${backup.time.numeric} · ${backup.time.clock24}',
          ),
          icon: AppIcons.backup,
          tone: Tone.positive,
        ),
        const Gap(12),
        RowList([
          RowData('اسم الملف', value: backup?.fileName ?? '—'),
          RowData('الحجم', value: backup?.size ?? '—'),
          const RowData('الموقع', value: 'محلي'),
        ]),
        const Gap(8),
        AppButton.card('عرض سجل النسخ', to: '/backup/log'),
      ],
    );
  }
}
