import 'package:material_ui/material_ui.dart';

import '../../../core/widgets/kit.dart';

/// تأكيد إلغاء العملية (90.33).
class ConfirmCancelSheet extends StatelessWidget {
  const ConfirmCancelSheet({super.key});

  @override
  Widget build(BuildContext context) => AppSheet(
    minHeight: 398,
    title: 'تأكيد إلغاء العملية',
    icon: AppIcons.warning,
    message: 'يعكس أثر العملية بعد التحقق من شروط الإلغاء والعمليات المرتبطة.',
    tone: Tone.critical,
    children: [
      AppButton.danger('تأكيد الإلغاء', height: 50, onTap: context.back),
      const Gap(10),
      AppButton.card('العودة', height: 50, onTap: context.back),
    ],
  );
}
