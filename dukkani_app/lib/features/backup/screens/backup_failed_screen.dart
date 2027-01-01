import 'package:material_ui/material_ui.dart';

import '../../../core/widgets/kit.dart';

/// فشل النسخ الاحتياطي (09.56).
class BackupFailedScreen extends StatelessWidget {
  const BackupFailedScreen({super.key});

  @override
  Widget build(BuildContext context) => AppPage(
    title: 'فشل النسخ الاحتياطي',
    action: AppButton('إعادة المحاولة', to: '/backup/create'),
    children: [
      SummaryCard(
        const SummaryData(
          'حالة العملية',
          'فشل النسخ',
          'مساحة التخزين غير كافية',
        ),
        icon: AppIcons.backup,
        tone: Tone.critical,
      ),
      const Gap(12),
      InfoNote(
        'لم تتأثر بيانات المحل. حرر مساحة تخزين ثم أعد المحاولة.',
        minHeight: 64,
      ),
      const Gap(12),
      RowList([RowData('سجل النسخ السابقة', to: '/backup/log')]),
    ],
  );
}
