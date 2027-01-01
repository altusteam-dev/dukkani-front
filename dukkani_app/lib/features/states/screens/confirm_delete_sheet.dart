import 'package:material_ui/material_ui.dart';

import '../../../core/widgets/kit.dart';

/// تأكيد الحذف (90.32).
class ConfirmDeleteSheet extends StatelessWidget {
  const ConfirmDeleteSheet({super.key});

  @override
  Widget build(BuildContext context) => AppSheet(
    minHeight: 398,
    title: 'تأكيد الحذف',
    icon: AppIcons.trash,
    message:
        'يستخدم بعد التحقق من إمكانية الحذف. تبقى السجلات المرتبطة محفوظة.',
    tone: Tone.critical,
    children: [
      AppButton.danger('تأكيد الحذف', height: 50, onTap: context.back),
      const Gap(10),
      AppButton.card('إلغاء', height: 50, onTap: context.back),
    ],
  );
}
