import 'package:material_ui/material_ui.dart';

import '../../../core/widgets/kit.dart';

/// لم تكتمل الاستعادة (90.17).
class IncompleteRestoreScreen extends StatelessWidget {
  const IncompleteRestoreScreen({super.key});

  @override
  Widget build(BuildContext context) => AppPage(
    gap: 143,
    action: Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        AppButton('إعادة المحاولة', to: '/setup/restore-review'),
        const Gap(6),
        AppButton.card('العودة إلى الترحيب', height: 52, to: '/setup'),
      ],
    ),
    children: [
      StateMessage(
        icon: AppIcons.warning,
        title: 'لم تكتمل الاستعادة',
        message: 'تحقق من مساحة التخزين. بقيت الحالة السابقة محفوظة.',
        tone: Tone.caution,
      ),
    ],
  );
}
