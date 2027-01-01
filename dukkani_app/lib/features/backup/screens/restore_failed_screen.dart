import 'package:material_ui/material_ui.dart';

import '../../../core/widgets/kit.dart';

/// تعذر استعادة النسخة (09.57).
class RestoreFailedScreen extends StatelessWidget {
  const RestoreFailedScreen({super.key});

  @override
  Widget build(BuildContext context) => AppPage(
    title: 'تعذر استعادة النسخة',
    action: AppButton('اختيار ملف آخر', to: '/backup/restore'),
    children: [
      SummaryCard(
        const SummaryData(
          'نتيجة التحقق',
          'ملف غير صالح',
          'الملف تالف أو غير متوافق',
        ),
        icon: AppIcons.backup,
        tone: Tone.critical,
      ),
      const Gap(12),
      InfoNote(
        'لم يتم استبدال البيانات الحالية. اختر نسخة سليمة ومتوافقة.',
        minHeight: 64,
      ),
    ],
  );
}
