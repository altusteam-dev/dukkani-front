import 'package:material_ui/material_ui.dart';

import '../../../core/widgets/kit.dart';

/// أكمل إعداد محلك (90.09).
class ResumeSetupScreen extends StatelessWidget {
  const ResumeSetupScreen({super.key});

  @override
  Widget build(BuildContext context) => AppPage(
    gap: 143,
    action: Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        AppButton('متابعة الإعداد', to: '/setup/shop-filled'),
        const Gap(6),
        AppButton.card('العودة إلى الترحيب', height: 52, to: '/setup'),
      ],
    ),
    children: [
      StateMessage(
        icon: AppIcons.clock,
        title: 'أكمل إعداد محلك',
        message: 'لديك إعداد غير مكتمل. يمكنك متابعة البيانات المحفوظة.',
      ),
    ],
  );
}
