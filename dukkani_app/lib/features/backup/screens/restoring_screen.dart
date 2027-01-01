import 'package:material_ui/material_ui.dart';

import '../../../core/widgets/kit.dart';
import '../../../data/shop.dart';

/// استعادة البيانات (09.54). Opens with the [Backup] to put back, and really
/// puts it back.
class RestoringScreen extends StatelessWidget {
  const RestoringScreen({super.key});

  void _finish(BuildContext context) {
    final backup = ModalRoute.of(context)?.settings.arguments;
    if (backup is Backup) {
      shop
        ..makeBackup(automatic: true)
        ..restore(backup.memory);
    }
    context.finish('/backup/restored', leaving: '/backup');
  }

  @override
  Widget build(BuildContext context) => ProgressRun(
    onDone: () => _finish(context),
    builder: (context, value) => AppPage(
      title: 'استعادة البيانات',
      children: [
        SummaryCard(
          SummaryData(
            'جاري استعادة النسخة',
            '${(value * 100).round()}%',
            'يرجى عدم إغلاق التطبيق',
          ),
          icon: AppIcons.backup,
        ),
        const Gap(12),
        ProgressLine(value),
        const Gap(20),
        RowList(
          progressSteps(const [
            'التحقق من الملف',
            'نسخ البيانات الحالية',
            'استعادة قاعدة البيانات',
            'التحقق النهائي',
          ], value),
        ),
      ],
    ),
  );
}
