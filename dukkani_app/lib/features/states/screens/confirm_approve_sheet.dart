import 'package:material_ui/material_ui.dart';

import '../../../core/widgets/kit.dart';

/// تأكيد الاعتماد (90.34).
class ConfirmApproveSheet extends StatelessWidget {
  const ConfirmApproveSheet({super.key});

  @override
  Widget build(BuildContext context) => AppSheet(
    minHeight: 398,
    title: 'تأكيد الاعتماد',
    icon: AppIcons.check,
    message: 'راجع المبلغ والكميات. تسجل الآثار مرة واحدة.',
    children: [
      AppButton('تأكيد الاعتماد', height: 50, onTap: context.back),
      const Gap(10),
      AppButton.card('العودة للمراجعة', height: 50, onTap: context.back),
    ],
  );
}
