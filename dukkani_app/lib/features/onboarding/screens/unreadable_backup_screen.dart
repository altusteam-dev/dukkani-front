import 'package:material_ui/material_ui.dart';

import '../../../core/widgets/kit.dart';

/// تعذر قراءة النسخة (90.16).
class UnreadableBackupScreen extends StatelessWidget {
  const UnreadableBackupScreen({super.key});

  @override
  Widget build(BuildContext context) => AppPage(
    gap: 143,
    action: Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        AppButton('اختيار ملف آخر', to: '/setup/restore'),
        const Gap(6),
        AppButton.card('العودة إلى الترحيب', height: 52, to: '/setup'),
      ],
    ),
    children: [
      StateMessage(
        icon: AppIcons.warning,
        title: 'تعذر قراءة النسخة',
        message: 'الملف تالف أو غير متوافق. لم تستبدل البيانات الحالية.',
        tone: Tone.critical,
      ),
    ],
  );
}
